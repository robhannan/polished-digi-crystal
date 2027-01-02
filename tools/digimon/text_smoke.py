#!/usr/bin/env python3
"""Play through the game's message boxes in an emulator and check every frame.

Usage: python3 tools/digimon/text_smoke.py ROM.gbc OUTDIR [--part N/M] [--only wild,bag]

Starts a new game, then runs scenarios: scripts on the map, shops, menus and
battles. It reads the text back from the pixels, in the regular or the narrow
font, and fails if a line is not made of whole letters, old text flashes up,
the screen does not catch up with wTilemap and wAttrmap, letters share tiles
with the map or sprites, the box isn't white, expected text is missing, the map
looks different afterwards, or the game hangs or crashes. It works on ROMs with either font.

Strings that the narrow font puts in a menu are checked too, wherever they are on
screen: each has to read as what the game printed, without garbled or missing
letters, letters left over from another string, or several palettes.

For each scenario OUTDIR gets a contact sheet, with bad frames labelled in red,
and the text that was read, so two ROMs can be compared with diff. --part 1/2
runs half of the scenarios, so parts can run side by side.

Needs Pillow and PyBoy, and the .sym file next to the ROM.
"""

import argparse
import copy
import functools
import io
import os
import re
from pathlib import Path

import numpy
from PIL import Image, ImageDraw

from smoke import Game, HEIGHT, WIDTH

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..')
PER_ROW = 8
SCREEN_COLS, BOX_TOP, LINES = 20, 12, (14, 16)
SPACE = 0x7f
BLANKS = SPACE, 0xf7  # empty cells in a box, and on a black screen
SETTLE = 12  # frames the visible map may lag behind wTilemap
PAGE = 10  # frames a box must stay the same to be put on the contact sheet
SHOWN = 12  # errors printed for each scenario
FLASH = 4  # text that jumps into view for this long or less is a glitch
STEADY = 4  # frames a box must stay the same for its background to be checked, since screens fade
WHITE = 248  # the brightest that a color gets
LCD = re.search(r'RGB (\d+), (\d+), (\d+)', Path('gfx/pokegear/pokegear.pal').read_text()).groups()  # the background in the D-Terminal
# Tiles in the corner and on the side of the message box there, and the palette of a selected row
LCD_CORNER, LCD_SIDE, LCD_INVERTED = 0x4a, 0x46, 6
LCD_LOGO = {14: [0xa6, 0xa7, 0xa8], 15: [0xa9, 0xaa, 0xab]}  # in bank 1, on columns 16 to 18 of the message box
# The regular font has these words where it would have letters for Spanish dialogue.
YES_NO = {'íó': 'Yes', '¿¡': 'No'}
# The left border of the command menu of a battle, its first and second column, and its words
COMMANDS_NORMAL = 8, 10, 15, ('Fight', 'Digimon', 'Bag', 'Run')
COMMANDS_CONTEST = 5, 7, 15, ('Fight', 'Digimon', 'Ball', 'Run')
COMMANDS_SAFARI = 4, 6, 14, ('Ball', 'Bait', 'Rock', 'Run')
UNKNOWN, GARBLED = '\u25a1', '\u2588'


def read_charmap():
	chars = {}
	with open(os.path.join(ROOT, 'constants', 'charmap.asm'), encoding='utf-8') as f:
		for char, value in re.findall(r'^\s*charmap "(.+?)",\s*\$(\w\w)', f.read(), re.M):
			chars.setdefault(int(value, 16), char)
	return chars


def read_constants(name):
	"""Values of the const lists in a constants file."""
	values, value, step, group = {}, 0, 1, 0
	with open(os.path.join(ROOT, name), encoding='utf-8') as f:
		for line in f:
			words = line.split(';')[0].replace(',', ' ').split()
			number = [int(word.replace('$', '0x'), 0) for word in words[1:] if re.fullmatch(r'-?(\d+|\$[0-9a-f]+)', word)]
			if not words:
				continue
			if words[0] == 'const_def':
				value, step = (number + [0])[0], (number + [0, 1])[1] if len(number) > 1 else 1
			elif words[0] in ('const', 'shift_const'):
				values[words[1]] = value
				value += step
			elif words[0] == 'newgroup':
				group, value = group + 1, 1
			elif words[0] == 'trainerclass':
				values[words[1]] = group
				group, value = group + 1, 1
			elif words[0] == 'map_const':
				values[words[1]] = group, value
				value += 1
			elif words[0] == 'const_skip':
				value += step * (number + [1])[0]
			elif words[0] == 'const_next' and number:
				value = number[0]
	return values


CHARS = read_charmap()
CODES = {char: code for code, char in reversed(CHARS.items())}
COMMANDS = {name[:-len('_command')]: value for name, value in read_constants('macros/scripts/events.asm').items()}
TEXT = {'text': '<START>', 'line': '<LINE>', 'cont': '<CONT>', 'para': '<PARA>', 'next': '<NEXT>'}


# The bank 0 tiles with the names beside the HP bars, of the foe (True) and the player
HUD_TILES = {True: [*range(0xbd, 0xc8)], False: [*range(0xd0, 0xd6), *range(0xf2, 0xf7)]}
MENU_LEFT = [CODES[char] for char in '┌│└']
NAME_LAG = 2  # frames until another name has to be there


def encode(string):
	"""Turn 'Rare <PK>' into the game's bytes."""
	codes = []
	for char in re.findall(r"<\w+>|'[dlmrstv]|.", string):
		codes.append(CODES[char])
	return codes


class Fonts:
	"""Reads text back from pixels, in either font, using the ROM's glyphs."""

	def __init__(self, game, style='Normal', frame=0):
		read = lambda name, size, skip=0: bytes(game.boy.memory[game.sym[name][0],
			game.sym[name][1] + skip:game.sym[name][1] + skip + size])
		count = 0x100 - SPACE
		tiles = read('Font' + style, 114 * 8) + read('FontCommon', 6 * 8) + read('Frames', 8 * 8, frame * 8 * 8)
		self.glyphs = [self.columns(tiles[i * 8:i * 8 + 8]) for i in range(128)]
		self.fixed = {self.columns(tiles[i * 8:i * 8 + 8]): 0x80 + i for i in reversed(range(128))}
		self.fixed[bytes(8)] = SPACE
		widths, glyphs = read('VWFWidths', count), read('VWFCharacterGFX', count * 8)
		self.advance = {SPACE + i: width for i, width in enumerate(widths)}
		self.narrow = {}
		for i in reversed(range(count)):
			self.narrow[self.columns(glyphs[i * 8:i * 8 + 8])[:widths[i]]] = SPACE + i
		self.widths = sorted(set(widths), reverse=True)
		# These words are only read if they look as they do in the narrow font.
		drawn = {code: columns for columns, code in self.narrow.items()}
		for chars, word in YES_NO.items():
			if style != 'Normal' or CODES[chars[0]] not in self.fixed.values() or 'PlaceNarrowMenuItem' not in game.sym:
				continue
			line = b''.join(drawn[CODES[char]] for char in word).ljust(len(chars) * 8, b'\0')
			for i, char in enumerate(chars):
				self.fixed = {columns: code for columns, code in self.fixed.items() if code != CODES[char]}
				self.fixed[line[i * 8:i * 8 + 8]] = CODES[char]

	@staticmethod
	def columns(rows):
		return bytes(sum((rows[y] >> 7 - x & 1) << y for y in range(8)) for x in range(8))

	def read_fixed(self, line):
		return [self.fixed.get(line[x:x + 8]) for x in range(0, len(line), 8)]

	def read_narrow(self, line):
		"""Split a line into glyphs, letting whole blank columns pass."""
		end = len(line.rstrip(b'\0'))
		line += bytes(8)
		best = {x: (0, None, None) for x in range(end, end + 9)}
		for x in reversed(range(end)):
			found = [(best[x + 1][0] + 1, x + 1, None)] if not line[x] and best[x + 1] else []
			for width in self.widths:
				code = self.narrow.get(line[x:x + width])
				if code is not None and best[x + width]:
					found.append((best[x + width][0], x + width, code))
			best[x] = min(found, key=lambda way: way[0]) if found else None
		if not best[0]:
			return None
		return self.follow(best, end)

	def read_partial(self, line):
		"""Read a line whose last letter has only been drawn in part."""
		end = len(line.rstrip(b'\0'))
		for x in range(end - 1, max(end - 9, 0), -1):
			codes = self.read_narrow(line[:x])
			if codes is not None:
				return codes
		return None

	@staticmethod
	def follow(best, end):
		codes, x, gap = [], 0, 0
		while x < end:
			_, after, code = best[x]
			gap = gap + 1 if code is None else 0
			if gap == 3:
				codes.append(SPACE)
			if code is not None:
				codes.append(code)
			x = after
		return codes

	@functools.lru_cache(200000)
	def read(self, line, banks):
		"""Return the text of a line of pixel columns and the font it is in.

		banks says which cells use bank 1 tiles, for lines in both fonts.
		"""
		if not any(line):
			return '', ''
		fixed = self.read_fixed(line)
		if None not in fixed:
			return self.string(fixed), 'fixed'
		narrow = self.read_narrow(line)
		if narrow is not None:
			return self.string(narrow), 'narrow'
		if all(banks):
			partial = self.read_partial(line)
			if partial is not None:
				return self.string(partial), 'partial'
		text, start, font = '', 0, 'fixed'
		for x in range(1, len(banks) + 1):
			if x == len(banks) or banks[x] != banks[start]:
				if banks[start]:
					cells = line[start * 8:x * 8]
					part = self.read_narrow(cells)
					# A menu on top of the line can hide half of a letter.
					font = 'mixed' if (part is not None or x < len(banks)) and font != 'partial' else 'partial'
					if part is None:
						part = self.read_partial(cells)
					text += GARBLED if part is None else self.string(part, False)
				else:
					text += self.string(fixed[start:x], False)
				start = x
		return text.rstrip(), 'garbled' if GARBLED in text else font

	@staticmethod
	def string(codes, strip=True):
		text = ''.join(UNKNOWN if code is None else CHARS[code] for code in codes)
		for tiles, word in YES_NO.items():
			text = text.replace(tiles, word)
		return text.rstrip() if strip else text


def leaks(text):
	"""Whether text is tiles in order or one tile repeated, so not words at all."""
	codes = [CODES.get(char, 0) for char in re.findall(r"<\w+>|'[dlmrstv]|.", text)]
	for i, code in enumerate(codes):
		if CODES['A'] <= code < CODES['0'] and codes[i:i + 5] == list(range(code, code + 5)):
			return True
		if CODES['A'] <= code <= CODES['9'] and codes[i:i + 6] == [code] * 6:
			return True
	return False


class Failure(Exception):
	pass


class Record:
	"""What was seen during one scenario."""

	def __init__(self):
		self.shots, self.errors = [], []
		self.lines, self.moving = [], []
		self.fonts, self.counts, self.half = {}, {}, {}
		self.frames = self.shaken = 0
		self.last, self.runs = {}, {}
		self.timing, self.covered, self.pressed = {}, set(), -99
		self.lag = numpy.zeros((SCREEN_COLS * 6), int)
		self.now = {row: ['', 0, False] for row in LINES}
		self.box, self.still, self.paged = None, 0, None  # the box's pixels, for telling when it stops changing

	def shoot(self, image, label, bad=False):
		self.shots.append((image.convert('RGB').copy(), label, bad))

	def count(self, kind):
		self.counts[kind] = self.counts.get(kind, 0) + 1

	def error(self, kind, text, image=None):
		"""Count every case, but report a run of bad frames once, with a picture."""
		self.count(kind)
		again = self.frames - self.last.get(kind, -99) <= 1
		self.last[kind] = self.frames
		if again and kind != 'missing text':
			self.runs[kind][1] += 1
			return
		run = self.runs[kind] = [f'frame {self.frames}: {kind}: {text}', 1]
		self.errors.append(run)
		if image and sum(kind in label for _, label, _ in self.shots) < 12:
			self.shoot(image, f'{self.frames} {kind}', True)

	def text(self):
		return ' '.join(self.lines + [now[0] for now in self.now.values() if now[0]])

	def follow(self, row, text, image):
		"""Track a line as it is typed, and keep it once it is replaced."""
		old, frames, jumped = self.now[row]
		if text == old:
			self.now[row][1] += 1
			return
		if old and not text.startswith(old):
			if jumped and frames <= FLASH and self.frames - self.pressed > 12 and not old.startswith(text or ' '):
				self.error('flash', f'line {row} showed {old!r} for {frames} frames', image)
			# Half a letter can look like another one, such as c for o.
			if frames > 2 or not text.startswith(old[:-2] or ' '):
				self.moving.append([row, old, self.frames + SETTLE])
		self.now[row] = [text, 1, len(text) > len(old) + 3]

	def settle_lines(self, rows):
		"""A line that scrolls up is still the same line, so only log it once."""
		for item in self.moving[:]:
			row, text, until = item
			if row == LINES[1] and any(rows.get(other) == text for other in (13, 14, 15)):
				self.moving.remove(item)
			elif row == LINES[0] or self.frames > until:
				# Anything replaced before this was read before it too.
				for older in [other for other in self.moving if other[2] < until] + [item]:
					self.moving.remove(older)
					self.lines.append(older[1])
				return self.settle_lines(rows)

	def finish(self):
		self.lines += [text for _, text, _ in self.moving] + [now[0] for now in self.now.values() if now[0]]


class Smoke(Game):
	"""A game that looks at the message box after every frame."""

	def start_new_game(self):
		self.fonts, self.record = Fonts(self), Record()
		self.cells, self.drawing, self.cell_position, self.names = {}, None, None, {}
		self.wrong_cells, self.rows, self.blanks, self.old_sprites = {}, [], [], []
		self.on_card = False  # the trainer card has another border in the same tiles
		self.on_pc = False  # Bill's PC has pictures in the tiles of blanks
		for name, called in (('EnableNarrowCells', self.start_cells), ('PlaceNarrowCellChar', self.draw_cell_char),
				('UploadNarrowCells', self.upload_cells), ('PlaceNarrowListName.got_name', self.rename),
				('PlaceNarrowMoveList.got_name', self.rename), ('StartMenuString', self.rename),
				('BillsPC_DrawMonNames.got_species', self.rename), ('PlaceFameSpecies', self.rename),
				('UploadNarrowTiles', self.upload_line), ('BlankNarrowTiles', self.upload_line), ('DisableLCD', self.forget_cells),
				('InitBattleDisplay', self.forget_cells), ('DrawPlayerHUDName.got_name', self.start_name),
				('DrawEnemyHUDName.got_name', self.start_name), ('UploadHUDNameTiles', self.upload_name)):
			if name in self.sym:
				self.boy.hook_register(*self.sym[name], called, None)
		self.crashed, self.marks = [], []
		self.tiles, self.attrs, self.box = [[]] * 18, [[]] * 18, False
		self.commands_shown = -9  # the last frame with the command menu of a battle
		self.breaks_free = self.only_damage = False
		self.boy.hook_register(*self.sym['_CheckEffectChance'], self.side_effect, None)
		bank, start = self.sym['GetPokeBallWobble.checkwobble']
		compare = start + 4  # after ld b, [hl] and call Random
		if self.boy.memory[bank, compare] != 0xb8:
			raise RuntimeError('GetPokeBallWobble has changed')
		self.boy.hook_register(bank, compare, self.wobble, None)
		self.shown = []  # the cells on screen a frame ago
		self.hud_names, self.hud_rows, self.hud_lag, self.old_hud_sprites = {}, {}, {}, []
		self.hud_moved, self.hud_seen = False, {}
		self.boy.hook_register(*self.sym['Crash'], self.crashed.append, 1)
		self.boy.hook_register(*self.sym['_LoadStandardFont'], lambda _: self.forget_cells(0, CODES['A'], 0x80), None)
		frames = []
		self.boy.hook_register(*self.sym['HandleMap'], frames.append, None)
		shown = 0  # presses since the first message box, which leads to the options
		for i in range(2500):
			shown += bool(shown or self.box)
			# Start leaves the options, so let A go through the first description before that.
			self.boy.button('start' if i % 5 == 4 and not 0 < shown < 24 else 'a', 4)
			self.tick(12)
			if len(frames) > 3:
				break
		else:
			raise RuntimeError('never reached the overworld')
		self.boy.hook_deregister(*self.sym['HandleMap'])
		self.tick(200)
		self.intro = self.record
		self.state = io.BytesIO()
		self.boy.save_state(self.state)
		self.write_mark()

	def load(self, state=None):
		state = state or self.state
		state.seek(0)
		self.boy.load_state(state)
		self.cells, self.wrong_cells, self.rows = {}, {}, []
		self.breaks_free = self.only_damage = False
		self.hud_names, self.hud_rows, self.hud_seen, self.commands_shown = {}, {}, {}, -9

	def tick(self, frames=1):
		for _ in range(frames):
			self.boy.tick(1, True)
			self.look()

	def visible(self, row):
		"""Tile ids and attributes of a screen row, as the LCD fetches them."""
		memory = self.boy.memory
		lcdc, y = memory[0xff40], row * 8
		if lcdc & 0x20 and memory[0xff4a] <= y and memory[0xff4b] <= 7:
			start, x = 0x9c00 if lcdc & 0x40 else 0x9800, 0
			start += (y - memory[0xff4a]) // 8 * 32
		else:
			start = 0x9c00 if lcdc & 8 else 0x9800
			start += (y + memory[0xff42] & 0xff) // 8 * 32
			x = memory[0xff43] // 8
		both = []
		for bank in 0, 1:
			cells = memory[bank, start:start + 32]
			both.append((cells + cells)[x:x + SCREEN_COLS])
		return both

	@staticmethod
	def has_logo(row, tiles, attrs):
		return attrs is not None and list(tiles[16:19]) == LCD_LOGO.get(row) and all(attr == 8 | LCD_INVERTED for attr in attrs[16:19])

	def look(self):
		record, memory, screen = self.record, self.boy.memory, self.boy.screen
		record.frames += 1
		if self.crashed:
			raise Failure('the game crashed')
		rows = {}
		before, last = self.attrs, [row or [None] for row in self.tiles]
		self.tiles, self.attrs = [None] * 18, [None] * 18
		for row in range(BOX_TOP, 18):
			self.tiles[row], self.attrs[row] = self.visible(row)
		tiles = self.tiles
		self.check_blanks(record, screen)
		self.blanks = [self.visible(row) for row in range(18)]
		self.check_cells(record, screen)
		self.check_commands(record, screen)
		self.check_hud_names(record, screen)
		self.box = (tiles[16][0], tiles[17][0], tiles[17][19]) == tuple(map(CODES.get, '│└┘')) and not self.on_card
		self.box &= tiles[13][1] != CODES['№']  # pages of the Hall of Fame have a box in the same place
		on_lcd = self.get('wInPokegear')
		self.box |= bool(on_lcd) and tiles[BOX_TOP][0] == LCD_CORNER == last[BOX_TOP][0]  # pages appear a frame after their tiles
		pixels = screen.ndarray[BOX_TOP * 8:, :, 1]
		content = pixels.copy()
		content[40:, 144:152] = 0  # the blinking arrow
		content = content.tobytes()
		record.still = record.still + 1 if content == record.box else 0
		record.box = content
		paper = pixels[32:40, 8:152].max()
		# While the screen shakes the lines cannot be read, so wait for it to stop.
		edge = numpy.packbits(pixels[40:48, :8] < 80, axis=0, bitorder='little').tobytes()
		shaken = self.box and not on_lcd and paper > 200 and self.fonts.fixed.get(edge) != CODES['└']
		record.shaken = record.shaken + 1 if shaken else 0
		if shaken:
			record.count('frames with the box moved')
			if record.shaken == 60:
				record.error('border', 'the corner was wrong for 60 frames', screen.image)
			return
		if self.box and paper > 200 and pixels.min() < 80:
			covered = self.covered_rows()
			for row in range(16, 12, -1):
				if tiles[row][0] != (LCD_SIDE if on_lcd else CODES['│']):
					break
				if row in covered | record.covered:
					record.count('lines hidden by a sprite')
					rows[row] = record.now[row][0] if row in LINES else ''
					continue
				line = pixels[(row - BOX_TOP) * 8:(row - BOX_TOP) * 8 + 8, 8:152]
				if on_lcd and any(maps[row] and self.has_logo(row, maps[row], attrs[row]) for maps, attrs in ((tiles, self.attrs), (last, before))):
					line = line.copy()
					line[:, 15 * 8:] = paper
				ink = numpy.packbits(line != paper, axis=0, bitorder='little')
				banks = tuple(attr >> 3 & 1 for attr in self.attrs[row][1:19])
				text, font = self.fonts.read(ink.tobytes(), banks)
				if font == 'garbled' and before[row]:
					# The map may have changed since these pixels were drawn.
					text, font = self.fonts.read(ink.tobytes(), tuple(attr >> 3 & 1 for attr in before[row][1:19]))
				if font:
					record.fonts[font] = record.fonts.get(font, 0) + 1
				if font == 'partial':
					record.half[row] = record.half.get(row, 0) + 1
					record.count('half a letter shown')
				else:
					record.half[row] = 0
				if font in ('fixed', 'narrow') and UNKNOWN not in text and line[line != paper].max() > (100 if on_lcd else 80):
					record.error('text colour', f'row {row} reads {text!r}', screen.image)
				if font == 'garbled' or leaks(text) or record.half[row] > 3:
					record.error('garbled', f'row {row} reads {text!r}', screen.image)
				# A menu drawn over the box starts at its left border.
				rows[row] = text.split('│')[0].split('─')[0].rstrip()
			record.covered = covered
			self.compare_maps(record, screen)
			self.compare_tiles(record, screen)
			self.check_mirrored(record, screen)
			if record.still >= STEADY:
				self.check_paper(record, screen)
			if record.still == PAGE and content != record.paged:
				record.paged = content
				record.shoot(screen.image, f'{record.frames}')
		else:
			record.lag[:] = 0
		for row in LINES:
			record.follow(row, rows.get(row, ''), screen.image)
		record.settle_lines(rows)

	# Strings in narrow cells. The game's own calls tell what they should say.

	def start_cells(self, _):
		self.drawing, self.cell_position = [self.boy.register_file.C, []], None

	def draw_cell_char(self, _):
		registers = self.boy.register_file
		# An interrupt on this very instruction calls the hook twice for one letter. Otherwise
		# the position moves on, unless the text is being cut off.
		where = self.sym['wNarrowCellPos'][1]
		position = self.boy.memory[where:where + 3]
		if position == self.cell_position and position[2] < 0xf0:
			return
		self.cell_position = position
		line = self.drawing[1]
		if not line or line[-1][0] != registers.HL:
			line.append([registers.HL, []])
		line[-1][1].append(registers.E)

	def upload_cells(self, _):
		"""Remember which tiles have which letters, and forget older ones in the same place."""
		where, count = self.boy.register_file.HL, self.boy.register_file.C
		width, lines = self.drawing
		first = self.boy.memory[where]
		bank = self.boy.memory[where + self.sym['wAttrmap'][1] - self.sym['wTilemap'][1]] >> 3 & 1
		self.forget_cells(bank, first, count)
		for start in range(0, count, width):
			codes = lines.pop(0)[1] if lines else []
			text = ''.join(self.fonts.string(codes).split())
			self.cells[bank, first + start] = min(width, count - start), text, self.record.frames

	def forget_cells(self, bank=None, first=0, count=0):
		for key in [key for key in self.cells if bank is None
				or key[0] == bank and key[1] < first + count and first < key[1] + self.cells[key][0]]:
			del self.cells[key]

	def upload_line(self, _):
		"""A message is going to use these tiles."""
		self.forget_cells(1, self.boy.register_file.A, self.boy.register_file.C)

	def rename(self, _):
		"""Put another name in a list, such as one that is longer than any the game has."""
		buffer = self.sym['wStringBuffer1'][1]
		codes = self.boy.memory[buffer:buffer + 20]
		text = ''.join(CHARS.get(code, UNKNOWN) for code in codes).split('@')[0]
		if text in self.names:
			self.poke('wStringBuffer1', *encode(self.names[text] + '@'))

	def check_blanks(self, record, screen):
		"""The tiles for empty cells are only blank in bank 0, so labels can't leave the other bank behind."""
		if self.boy.memory[0xff42] or self.boy.memory[0xff43] or self.on_pc:
			return
		for row, (tiles, attrs) in enumerate(self.blanks):
			if [tiles, attrs] != self.visible(row):
				continue  # this may have changed since the pixels were drawn
			for col, (tile, attr) in enumerate(zip(tiles, attrs)):
				if tile in BLANKS and attr & 8 and tiles[col:col + 3] == [tile] * 3 and (1, tile) not in self.cells:
					if numpy.ptp(screen.ndarray[row * 8:row * 8 + 8, col * 8:col * 8 + 8, 1]) > 60:
						record.error('wrong bank', f'an empty cell at row {row} column {col}', screen.image)

	def check_cells(self, record, screen):
		memory = self.boy.memory
		if not self.cells or memory[0xff42] % 8 or memory[0xff43] % 8:
			return
		pixels, oam = screen.ndarray[:, :, :3], memory[0xfe00:0xfea0]
		self.old_sprites, oam = oam, oam + self.old_sprites  # the picture can be older than these
		size = 16 if memory[0xff40] & 4 else 8
		found, before, self.rows = {}, self.rows, [self.visible(row) for row in range(18)]
		# The summary screen scrolls its last lines up in the middle of the frame.
		target = memory[self.sym['hLCDInterruptFunctionTarget'][1]] | memory[self.sym['hLCDInterruptFunctionTarget'][1] + 1] << 8
		scrolled = self.sym['LCDSummaryScreenHideWindow'][1] <= target <= self.sym['LCDSummaryScreenScrollBackground'][1]
		for row, (tiles, attrs) in enumerate(self.rows):
			if before[row:row + 1] != [[tiles, attrs]]:
				continue  # this may have changed since the pixels were drawn
			for col, (tile, attr) in enumerate(zip(tiles, attrs)):
				width, text, since = self.cells.get((attr >> 3 & 1, tile), (99, '', 0))
				if not text or col + width > SCREEN_COLS or tiles[col:col + width] != list(range(tile, tile + width)):
					continue
				if any(row * 8 - size < y - 16 < row * 8 + 8 and col * 8 - 8 < x - 8 < (col + width) * 8
						for y, x in zip(oam[::4], oam[1::4])):
					continue
				top = row * 8 - (4 if scrolled and row == 17 else 0)
				box = pixels[top:top + 8, col * 8:(col + width) * 8]
				light = box[:, :, 1]
				if attr & 7 == LCD_INVERTED and self.get('wInPokegear'):
					light = 255 - light
				if self.on_pc:
					# Names are on the background of the theme, which can be darker than they are.
					found_colors, counts = numpy.unique(box.reshape(-1, 3), axis=0, return_counts=True)
					if len(found_colors) > 2:
						record.error('palettes', f'{text!r} at row {row} column {col}', screen.image)
					light = numpy.where((box == found_colors[counts.argmax()]).all(axis=2), 255, 0)
				paper = light.max()
				if paper < 150 or paper - light.min() < 120:
					continue  # the screen is fading
				ink = light == light.min()
				if numpy.ptp(box[ink], axis=0).max() > 8 or numpy.ptp(box[light > paper - 8], axis=0).max() > 8:
					record.error('palettes', f'{text!r} at row {row} column {col}', screen.image)
				ink = numpy.packbits(light < paper - 60, axis=0, bitorder='little').tobytes()
				codes = self.fonts.read_narrow(ink) if any(ink) else []
				if codes is None:
					record.error('garbled cells', f'row {row} column {col} should read {text!r}', screen.image)
					continue
				shown = ''.join(self.fonts.string(codes).split())
				record.count('strings in menus')
				if shown != text:
					# HP that go up or down can change on every frame.
					found[row, col, text] = self.wrong_cells.get((row, col, text), 0) + 1
					if found[row, col, text] > FLASH:
						record.error('wrong cells', f'row {row} column {col} reads {shown!r} instead of {text!r}', screen.image)
		self.wrong_cells = found

	# The names beside the HP bars in battle.

	def start_name(self, _):
		"""A name is about to be drawn. Names that are longer than any the game can store are put in free WRAM0."""
		registers, memory = self.boy.register_file, self.boy.memory
		where = registers.D << 8 | registers.E
		enemy = registers.PC - self.sym['DrawEnemyHUDName.got_name'][1] in range(4)

		def codes(where):
			text = memory[where:where + 24]
			if CODES['@'] not in text:
				self.record.error('wrong name', 'there is no end', self.boy.screen.image)
				return [SPACE]
			return text[:text.index(CODES['@'])]

		name = self.fonts.string(codes(where), False)
		if name in self.names:
			where = self.sym['wInPokegear'][1] + (1 if enemy else 25)
			if any(where <= at < where + 24 for bank, at in self.sym.values() if not bank):
				raise RuntimeError('WRAM0 has no room for names')
			for i, code in enumerate(encode(self.names[name] + '@')):
				memory[where + i] = code
			registers.D, registers.E = where >> 8, where & 0xff
		# The tiles change a moment later.
		_, now = self.hud_names.get(enemy, (None, None))
		self.hud_names[enemy] = now, (name, self.draw_name(codes(where), enemy))

	def upload_name(self, _):
		"""The tiles change below both names and before the end of the frame, so never while one is drawn."""
		line = self.boy.memory[0xff44]
		if self.boy.memory[0xff40] & 0x80 and not 64 <= line < 128:
			self.record.error('torn name', f'its tiles change from line {line} on', self.boy.screen.image)

	def draw_name(self, codes, enemy):
		"""How a name should look, as columns of 11 cells: one of ours is two cells to the right if there's room."""
		glyphs = {code: columns for columns, code in self.fonts.narrow.items()}
		line = b''.join(glyphs[code] for code in codes)
		return (bytes(0 if enemy else max(0, min(16, 89 - len(line)))) + line).ljust(88, b'\0')[:88]

	def check_hud_names(self, record, screen):
		"""Whenever a name is beside its HP bar, all of it is, and its tiles are nowhere else."""
		if 'DrawEnemyHUDName' not in self.sym or not self.hud_names or not self.boy.memory[0xff40] & 0x80:
			self.hud_rows = {}
			return
		memory, kind, fighting = self.boy.memory, self.get('wBattleType'), self.get('wBattleMode')
		before, self.hud_rows = self.hud_rows, {row: self.visible(row) for row in range(18)}
		sprites, self.old_hud_sprites = self.old_hud_sprites, memory[0xfe00:0xfea0]
		oam = self.old_hud_sprites + sprites  # the picture can be older than these
		# Lines move on their own in some animations, and the whole screen can shake.
		was_moved, self.hud_moved = self.hud_moved, memory[0xff42] or memory[0xff43] or memory[self.sym['hLCDCPointer'][1]]
		if self.hud_moved or was_moved:
			return
		for enemy, (row, col, name) in {True: (0, 1, 'wEnemyMonNickname'), False: (7, 9, 'wBattleMonNickname')}.items():
			who, wanted = 'foe' if enemy else 'player', HUD_TILES[enemy]
			if enemy not in self.hud_names:
				continue
			looks = self.hud_names[enemy][1][1]
			look = b''.join(self.fonts.columns(memory[0, at:at + 16:2]) for at in (0x8000 + tile * 16 for tile in wanted))
			for other, (tiles, attrs) in self.hud_rows.items():
				if before.get(other) != self.hud_rows[other]:
					continue  # this may have changed since the pixels were drawn
				# A menu can cover the right side of a name.
				shown = sum(tile in wanted for tile in tiles)
				if other == row and tiles[col:col + shown] == wanted[:shown] and (shown == 11 or tiles[col + shown] in MENU_LEFT):
					continue
				for x in range(SCREEN_COLS):
					if tiles[x] not in wanted or attrs[x] & 8:
						continue
					# Once the font is back, other screens can have these tiles.
					part = slice(wanted.index(tiles[x]) * 8, wanted.index(tiles[x]) * 8 + 8)
					if look[part] == looks[part] and numpy.ptp(screen.ndarray[other * 8:other * 8 + 8, x * 8:x * 8 + 8, 1]) > 60:
						record.error('name tiles', f'tile {tiles[x]:02x} at row {other} column {x}', screen.image)
			tiles, attrs = self.hud_rows[row]
			box = screen.ndarray[row * 8:row * 8 + 8, col * 8:col * 8 + 88, :3].astype(int)
			seen = tiles[col:col + 11] == wanted and before.get(row) == self.hud_rows[row] and numpy.ptp(box[:, :, 1]) > 60
			if self.commands_shown == record.frames and not seen and before.get(row) == self.hud_rows[row] and (enemy or kind not in (FLAGS['BATTLETYPE_SAFARI'], FLAGS['BATTLETYPE_TUTORIAL'])):
				record.error('missing name', f'of the {who}, above the command menu', screen.image)
			if not seen or not fighting:
				continue
			record.count(f'frames with the name of the {who}')
			old, new = self.hud_names.get(enemy, (None, None))
			if not new or look not in [name[1] for name in (old, new) if name]:
				record.error('wrong name', f'the tiles of the {who} are not {new and new[0]!r}', screen.image)
				continue
			if old and look == new[1]:
				self.hud_names[enemy] = None, new
			if look == new[1]:
				self.hud_seen[enemy] = record.frames
			where = self.sym[name][1]
			nickname = 'Ghost' if enemy and kind == FLAGS['BATTLETYPE_GHOST'] else self.fonts.string(memory[where:where + 11], False).split('@')[0]
			shown = new if look == new[1] else old
			self.hud_lag[enemy] = self.hud_lag.get(enemy, 0) + 1 if nickname != shown[0] else 0
			if self.hud_lag[enemy] == NAME_LAG:
				record.error('wrong name', f'{shown[0]!r} is shown for {nickname!r}', screen.image)
			if any(attr != attrs[col] for attr in attrs[col:col + 11]):
				record.error('name colours', f'attributes {attrs[col:col + 11]}', screen.image)
			if any(row * 8 - 16 < y - 16 < row * 8 + 8 and col * 8 - 8 < x - 8 < (col + 11) * 8 for y, x in zip(oam[::4], oam[1::4])):
				record.count('names behind a sprite')
				continue
			for _, look in (name for name in (new, old) if name):
				ink = numpy.array([[column >> y & 1 for column in look] for y in range(8)], bool)
				if numpy.ptp(box[ink], axis=0).max() <= 8 and numpy.ptp(box[~ink], axis=0).max() <= 8:
					break
			else:
				record.error('torn name', f'the pixels are not {new[0]!r}', screen.image)

	def check_commands(self, record, screen):
		"""Every frame with the command menu of a battle has all of its words, and nothing else in the box."""
		if not self.get('wBattleMode'):
			return
		kind = self.get('wBattleType')
		safari, contest = kind == FLAGS['BATTLETYPE_SAFARI'], kind == FLAGS['BATTLETYPE_CONTEST']
		left, *columns, words = COMMANDS_SAFARI if safari else COMMANDS_CONTEST if contest else COMMANDS_NORMAL
		ink = screen.ndarray[:, :, 1] < 100
		glyph = lambda row, col: self.fonts.fixed.get(numpy.packbits(ink[row * 8:row * 8 + 8, col * 8:col * 8 + 8],
			axis=0, bitorder='little').tobytes())
		if [glyph(row, col) for row in (12, 17) for col in (left, 19)] != [CODES[char] for char in '┌┐└┘']:
			return
		record.count('frames with the command menu')
		rest, found = ink.copy(), []
		for i, word in enumerate(words):
			row, col = 14 + i // 2 * 2, columns[i % 2]
			width = -(-(sum(self.fonts.advance[CODES[char]] for char in word) - 1) // 8)
			cells = slice(row * 8, row * 8 + 8), slice(col * 8, (col + width) * 8)
			codes = self.fonts.read_narrow(numpy.packbits(ink[cells], axis=0, bitorder='little').tobytes()) if ink[cells].any() else []
			found.append(None if codes is None else self.fonts.string(codes, False))
			rest[cells] = False
			if glyph(row, col - 1) in (CODES['▶'], CODES['▷']):
				rest[row * 8:row * 8 + 8, col * 8 - 8:col * 8] = False
			if word == 'Ball':
				count = '×%02d' % self.get('wSafariBallsRemaining' if safari else 'wParkBallsRemaining')
				shown = [glyph(row, col + width + j) for j in range(3)]
				if shown != encode(count):
					record.error('command menu', f'{self.fonts.string([code or SPACE for code in shown])!r} instead of {count!r}', screen.image)
				rest[row * 8:row * 8 + 8, (col + width) * 8:(col + width + 3) * 8] = False
		if found != [*words]:
			record.error('command menu', f'{found} instead of {words}', screen.image)
		if rest[13 * 8:17 * 8, left * 8 + 8:19 * 8].any():
			record.error('command menu', 'there is something between the words', screen.image)
		box = screen.ndarray[13 * 8:17 * 8, left * 8 + 8:19 * 8, :3].reshape(-1, 3)
		if len(numpy.unique(box, axis=0)) > 2 or box.max(axis=0).min() < WHITE:
			record.error('command menu', 'the box has other colours', screen.image)
		self.commands_shown = record.frames

	def commands(self, label, cursor='Fight'):
		"""Go on to the command menu, which has to come up with the cursor on an entry."""
		self.mash(lambda: self.record.frames - self.commands_shown < 2 and self.cursor_at(cursor), what=f'the command menu {label}')
		self.tick(30)
		self.snap(label)
		if self.record.frames != self.commands_shown:
			self.record.error('command menu', f'it went away {label}', self.boy.screen.image)

	def turn(self, label, foe, player, cursor='Fight'):
		"""Go on to the command menu, below the given names."""
		self.commands(label, cursor)
		for enemy, name in (True, foe), (False, player):
			if name and (self.hud_seen.get(enemy) != self.record.frames or self.hud_names[enemy][1][1] != self.draw_name(encode(name), enemy)):
				self.record.error('wrong name', f'{name!r} is not shown {label}', self.boy.screen.image)

	def covered_rows(self):
		"""Text rows with a sprite in front, which would spoil the reading."""
		memory, rows = self.boy.memory, set()
		size = 16 if memory[0xff40] & 4 else 8
		oam = memory[0xfe00:0xfea0]
		for y, x in zip(oam[::4], oam[1::4]):
			if 0 < x < 168:
				rows |= {row for row in range(13, 17) if row * 8 < y - 16 + size and y - 16 < row * 8 + 8}
		return rows

	def compare_maps(self, record, screen):
		"""The box on screen should catch up with wTilemap and wAttrmap."""
		wanted = []
		for name in 'wTilemap', 'wAttrmap':
			where = self.address(name)
			bank, where = where if isinstance(where, tuple) else (0, where)
			where += BOX_TOP * SCREEN_COLS
			wanted.append(numpy.array(self.boy.memory[bank, where:where + SCREEN_COLS * 6]))
		shown = [numpy.array(sum(rows[BOX_TOP:], [])) for rows in (self.tiles, self.attrs)]
		wrong_tile, wrong_bank = wanted[0] != shown[0], (wanted[1] ^ shown[1]) & 8 != 0
		torn = (wrong_bank & ~wrong_tile)[SCREEN_COLS:-SCREEN_COLS]
		if torn.any():
			record.count('bank bit out of step')
		record.lag = numpy.where(wrong_tile | wrong_bank, record.lag + 1, 0)
		late = numpy.flatnonzero(record.lag == SETTLE)
		if len(late):
			row, col = divmod(int(late[0]), SCREEN_COLS)
			record.error('stale map', f'{len(late)} cells, first at row {row + BOX_TOP} column {col}, differ from wTilemap '
				f'or wAttrmap after {SETTLE} frames', screen.image)

	def check_paper(self, record, screen):
		"""Text and borders are on white, so any other background comes from a wrong palette."""
		colors = screen.ndarray[BOX_TOP * 8:, :, :3].reshape(6, 8, SCREEN_COLS, 8, 3).max(axis=(1, 3))
		# Sprites and icons can fill some cells, but not most of a row.
		tinted = (colors < WHITE).any(axis=2)
		if self.get('wInPokegear'):
			tinted &= (colors >> 3 != numpy.array(LCD, int)).any(axis=2)
		# The box with the time on the main menu is lower, on a black screen.
		top = 2 if self.tiles[BOX_TOP][0] == CODES['<BLACK>'] and self.tiles[BOX_TOP + 2][0] == CODES['┌'] else 0
		rows = [row + BOX_TOP for row in range(top, 6) if tinted[row].sum() > SCREEN_COLS // 2]
		if rows:
			record.error('box colour', f'rows {rows[0]} to {rows[-1]} have {tuple(map(int, colors[rows[0] - BOX_TOP, 10]))} '
				'for a background', screen.image)

	def check_mirrored(self, record, screen):
		"""Attributes left over from another screen show as flipped letters."""
		def drawn(row, col, tile, attr):
			# The picture may be older than an unfinished copy, or newer, so look at that too.
			lines = numpy.array(self.boy.memory[0, 0x8000 + tile * 16:0x8010 + tile * 16], numpy.uint8).reshape(8, 2)
			letter = numpy.unpackbits(lines[:, 0] & lines[:, 1]).reshape(8, 8)
			flipped = letter[::-1 if attr & 0x40 else 1, ::-1 if attr & 0x20 else 1]
			ink = screen.ndarray[row * 8:row * 8 + 8, col * 8:col * 8 + 8, 1] < 100
			return (flipped != letter).any() and (flipped == ink).all()
		before, self.shown = self.shown, [self.visible(row) for row in range(BOX_TOP)]
		cells = {(row, col) for shown in (before, self.shown) for row, cells in enumerate(shown) for col, (tile, attr) in enumerate(zip(*cells))
			if attr & 0x68 in (0x20, 0x40, 0x60) and CODES['A'] <= tile <= CODES['9'] and drawn(row, col, tile, attr)}
		if cells:
			record.error('mirrored letters', f'{len(cells)} cells, first on row {min(cells)[0]}', screen.image)

	def compare_tiles(self, record, screen):
		"""Nothing else on screen may use the tiles that letters are drawn into."""
		letters = {tile for row in range(13, 17) for tile, attr in zip(self.tiles[row][1:19], self.attrs[row][1:19])
			if attr & 8 and tile >= 0x80}
		if not letters:
			return
		memory = self.boy.memory
		maps = [numpy.array(memory[bank, where:where + SCREEN_COLS * BOX_TOP]).reshape(BOX_TOP, SCREEN_COLS)
			for bank, where in (self.sym['wTilemap'], self.sym['wAttrmap'])]
		others = set()
		for row in range(BOX_TOP):
			# An unfinished copy has cells with an old tile and a new attribute, which are never shown.
			before = list(zip(*self.shown[row])) if self.shown else None
			for col, cell in enumerate(zip(*self.visible(row))):
				if cell[1] & 8 and (not before or cell == before[col] or cell == (maps[0][row, col], maps[1][row, col])):
					others.add(cell[0])
		tall = memory[0xff40] & 4
		sprites = set()
		oam = memory[0xfe00:0xfea0]
		for y, x, tile, attr in zip(oam[::4], oam[1::4], oam[2::4], oam[3::4]):
			if 0 < y < 160 and 0 < x < 168 and attr & 8:
				sprites |= {tile & 0xfe, tile | 1} if tall else {tile}
		for kind, used in ('map', others), ('sprite', sprites):
			if used & letters:
				record.error(f'{kind} shares text tiles', ' '.join(f'{tile:02x}' for tile in sorted(used & letters)), screen.image)

	def screen_text(self):
		"""The whole screen as 18 strings, for finding a menu cursor."""
		pixels, text = self.boy.screen.ndarray[:, :, 1], []
		# Some screens put it in place of letters.
		drawn = {tile for (bank, first), (width, *_) in self.cells.items() if not bank for tile in range(first, first + width)}
		for row in range(18):
			line = numpy.packbits(pixels[row * 8:row * 8 + 8] < 100, axis=0, bitorder='little').tobytes()
			tiles, attrs = self.visible(row)
			# The narrow font is in tiles that follow each other, and the regular one has its own.
			runs = [None if tile >= SPACE and not attr & 8 and tile not in drawn else (tile - col, attr & 8)
				for col, (tile, attr) in enumerate(zip(tiles, attrs))]
			words, start = '', 0
			for col in range(1, SCREEN_COLS + 1):
				if col < SCREEN_COLS and runs[col] == runs[start]:
					continue
				cells = line[start * 8:col * 8]
				codes = self.fonts.read_fixed(cells) if runs[start] is None else self.fonts.read_narrow(cells) if any(cells) else []
				if codes is None:
					codes = self.fonts.read_partial(cells) or [None]
				words += self.fonts.string(codes, False)
				start = col
			text.append(words.rstrip())
		return text

	def narrow_line(self, top):
		"""Narrow text at a height that doesn't have to match a row of tiles."""
		pixels = self.boy.screen.ndarray[top:top + 8, 8:WIDTH - 8, 1] < 100
		codes = self.fonts.read_narrow(numpy.packbits(pixels, axis=0, bitorder='little').tobytes())
		return self.fonts.string(codes, False).strip() if codes else ''

	# Driving the game

	def snap(self, label):
		self.record.shoot(self.boy.screen.image, label)

	def wait(self, done, limit=600, what='it'):
		"""done is a condition, or text that should turn up."""
		check = done if callable(done) else lambda: done in self.record.text()
		for _ in range(limit):
			if check():
				return
			self.tick()
		raise Failure(f'still waiting for {what if callable(done) else repr(done)} after {limit} frames')

	def hit(self, button, frames=3):
		self.record.pressed = self.record.frames
		self.boy.button(button, frames)

	def press(self, *buttons, after=20):
		for button in buttons:
			self.hit(button)
			self.tick(after)

	def mash(self, done, limit=3000, what='it', button='a'):
		"""Go through text like a player, pressing once each box is finished."""
		check = done if callable(done) else lambda: done in self.record.text()
		quiet = 0
		for _ in range(limit):
			if check():
				return
			prompt = self.box and self.tiles[17][18] == CODES['▼']
			quiet += 1
			if self.record.still >= (12 if prompt else 45) and quiet > 12:
				self.hit(button)
				quiet = 0
			self.tick()
		raise Failure(f'still waiting for {what if callable(done) else repr(done)} after {limit} frames')

	# Scripts of our own, put in a ROM bank the game leaves empty

	def write_mark(self):
		used = {bank for bank, _ in self.sym.values()}
		self.bank = max(set(range(self.boy.memory[0x148] and 2 << self.boy.memory[0x148])) - used)
		self.free = 0x4000
		self.mark = self.write([0xc9])
		self.boy.hook_register(self.bank, self.mark, self.marks.append, 1)

	def write(self, data):
		start = self.free
		self.boy.memory[self.bank, start:start + len(data)] = data
		self.free += len(data)
		return start

	def text(self, *lines):
		"""Write text given as ('text', 'Hello'), ('line', 'there'), 'done'."""
		data = []
		for line in lines:
			data += encode('<' + line.upper() + '>') if isinstance(line, str) else encode(TEXT[line[0]]) + encode(line[1])
		return self.write(data)

	def script(self, *commands):
		"""Run commands like ('writetext', address) on the map, then mark the end."""
		data = []
		for command in commands + (('callasm', (self.bank, self.mark)), 'end'):
			name, *values = (command,) if isinstance(command, str) else command
			data.append(COMMANDS[name])
			for value in values:
				if isinstance(value, tuple):
					data += value[0], value[1] & 0xff, value[1] >> 8
				else:
					data += [value] if value < 0x100 else [value & 0xff, value >> 8]
		self.marks.clear()
		self.sym['TextSmokeScript'] = self.bank, self.write(data)
		self.run_script('TextSmokeScript')

	def special(self, name):
		return 'special', (self.sym[name + 'Special'][1] - self.sym['SpecialsPointers'][1]) // 3

	def ended(self):
		return bool(self.marks)

	def cursor_at(self, item):
		# A party icon may sit between the cursor and the name.
		return any(re.search('▶' + UNKNOWN + '?[ ' + UNKNOWN + ']{0,3}' + re.escape(item), row) for row in self.screen_text())

	def on_map(self):
		return not self.box and self.record.still > 60 and not self.cursor_at('')

	def choose(self, item, button='down', tries=12):
		"""Move a menu cursor to an item, however the menu is ordered."""
		self.point_at(item, button, tries)
		self.tick(12)
		self.press('a')

	def point_at(self, item, button='down', tries=12):
		for _ in range(tries):
			if self.cursor_at(item):
				return
			self.press(button, after=10)
		self.snap(f'no {item}')
		raise Failure(f'no {item!r} in the menu')

	def still_map(self):
		"""The screen without sprites, taken on the side so the game never notices."""
		state = io.BytesIO()
		self.boy.save_state(state)
		# A string can be half drawn at this point, so what is known about it has to be the same too.
		known = dict(self.cells), copy.deepcopy(self.drawing), self.cell_position
		self.boy.memory[0xff40] &= ~2
		self.boy.tick(1, True)
		pixels = self.boy.screen.ndarray[:, :, :3].copy()
		self.load(state)
		self.cells, self.drawing, self.cell_position = known
		return pixels

	def map_looks(self):
		"""Every look of each map tile over a while, since some are animated."""
		looks = [set() for _ in range(18 * SCREEN_COLS)]
		for _ in range(24):
			pixels = self.still_map()
			for i, look in enumerate(looks):
				y, x = i // SCREEN_COLS * 8, i % SCREEN_COLS * 8
				look.add(pixels[y:y + 8, x:x + 8].tobytes())
			self.tick(8)
		return looks

	def same_map(self, before, what):
		changed = [i for i, (old, new) in enumerate(zip(before, self.map_looks())) if not new <= old]
		if changed:
			row, col = divmod(changed[0], SCREEN_COLS)
			self.record.error('map changed', f'{len(changed)} tiles after {what}, first at row {row} column {col}',
				self.boy.screen.image)

	def walk_looks(self):
		"""The player's walking pictures, taken from a copy of the game."""
		state, looks = io.BytesIO(), set()
		self.boy.save_state(state)
		for button in 'left', 'right', 'up', 'down':
			self.boy.button(button, 4)
			for _ in range(24):
				self.boy.tick(1, True)
				looks.add(self.boy.screen.ndarray[60:80, 64:80, :3].tobytes())
		self.load(state)
		return looks

	# Setting up

	def poke(self, name, *values):
		where = self.address(name)
		for i, value in enumerate(values):
			if isinstance(where, tuple):
				self.boy.memory[where[0], where[1] + i] = value
			else:
				self.boy.memory[where + i] = value

	def add(self, species, level=40, moves=(), **fields):
		"""Add a Digimon to the party. Fields are names from party_struct."""
		species = MONS[species]
		slot = self.get('wPartyCount') + 1
		self.script(*(('loadmem', self.sym[name][1], value) for name, value in (('wMonType', 0),
			('wCurPartySpecies', species & 0xff), ('wCurPartyLevel', level), ('wCurForm', species >> 8 << 5 | 1))),
			('callasm', self.sym['TryAddMonToParty']))
		self.wait(self.ended)
		self.tick(30)
		if self.get('wPartyCount') != slot:
			raise Failure('the party did not grow')
		if moves:
			self.poke(f'wPartyMon{slot}Moves', *([MOVES[move] for move in moves] + [0] * 4)[:4])
			self.poke(f'wPartyMon{slot}PP', *([20] * len(moves) + [0] * 4)[:4])
		for name, value in fields.items():
			self.poke(f'wPartyMon{slot}{name}', *(value if isinstance(value, tuple) else (value,)))

	def fill(self, pocket, *items):
		"""Put (item, quantity) pairs in a pocket of the bag."""
		self.poke(f'wNum{pocket}', len(items), *sum(((ITEMS[item], count) for item, count in items), ()), 0xff)

	def break_free(self):
		"""Let the next balls shake three times before the Digimon gets out. Even the lowest rate catches some."""
		self.poke('wEnemyMonCatchRate', 1)
		self.breaks_free = True

	def no_side_effects(self):
		"""Keep the moves of the foe from freezing and the like, which could end a battle before our turn."""
		self.only_damage = True

	def side_effect(self, _):
		if self.only_damage:
			self.poke('wEnemyMoveStructEffectChance', 0)

	def wobble(self, _):
		if self.breaks_free:
			self.boy.register_file.A = 0 if self.boy.memory[self.sym['wThrownBallWobbleCount'][1]] < 3 else 255

	def fight(self, species, level, moves, kind='BATTLETYPE_NORMAL'):
		"""Start a wild battle against a Digimon with the given moves."""
		species = MONS[species]
		for name, value in (('wOtherTrainerClass', 0), ('wTempWildMonSpecies', species & 0xff),
				('wWildMonForm', species >> 8 << 5 | 1), ('wCurPartyLevel', level), ('wBattleType', FLAGS[kind])):
			self.set(name, value)
		self.script('randomwildmon', ('loadmem', self.sym['wBattleType'][1], FLAGS[kind]), 'startbattle', 'reloadmapafterbattle')
		self.wait(lambda: self.get('wEnemyMonLevel') == level, 900, 'the battle')
		self.teach_enemy(moves)

	def teach_enemy(self, moves):
		self.poke('wEnemyMonMoves', *([MOVES[move] for move in moves] + [0] * 4)[:4])
		self.poke('wEnemyMonPP', *([20] * len(moves) + [0] * 4)[:4])

	def go(self, place, x, y):
		self.script(('warp', *MAPS[place], x, y))
		self.wait(self.ended, 900, 'the warp')
		self.tick(30)
		self.wait(lambda: self.boy.memory[0xff4a] >= HEIGHT, 900, 'the name of the place to go away')
		self.tick(30)

	def check_list(self, *wanted, numbers=()):
		"""Each name takes one row, and its count or price is at the end of the row below."""
		rows = self.screen_text()
		self.snap(wanted[0])
		for name in wanted:
			shown = self.names.get(name, name)
			row = next((row for row, text in enumerate(rows[:BOX_TOP]) if shown in text), None)
			if row is None:
				self.record.error('missing name', f'{shown!r} in {rows[:BOX_TOP]}', self.boy.screen.image)
			elif name in numbers and not re.search(rf'\b{numbers[name]}$', rows[row + 1].rstrip(' ▼│┃')):
				self.record.error('wrong number', f'{rows[row + 1]!r} below {shown!r}', self.boy.screen.image)

	def reset(self):
		"""Hold the four buttons for a soft reset, and go on to the main menu."""
		seen, buttons = [], ('a', 'b', 'start', 'select')
		self.boy.hook_register(*self.sym['MainMenu'], seen.append, 1)
		for button in buttons:
			self.boy.button_press(button)
		self.tick(20)
		for button in buttons:
			self.boy.button_release(button)
		self.wait(lambda: seen or self.press('start', after=40), what='the main menu')
		self.boy.hook_deregister(*self.sym['MainMenu'])
		self.tick(60)

	def check_rows(self, wanted):
		"""Each of these patterns should be on some row of the screen."""
		rows = self.screen_text()
		self.snap(wanted[0][:20])
		for pattern in wanted:
			if not any(re.search(pattern, row) for row in rows):
				self.record.error('missing', f'{pattern!r} in {rows}', self.boy.screen.image)

	def battle_menu(self, item):
		self.mash(lambda: self.cursor_at('Fight') or self.cursor_at('Bag') or self.cursor_at('Run')
			or self.cursor_at('Digimon'), what='the battle menu')
		self.press('up', 'left', *{'Fight': (), 'Digimon': ('right',), 'Bag': ('down',), 'Run': ('down', 'right')}[item], after=6)
		self.press('a')

	def attack(self, move):
		self.battle_menu('Fight')
		self.tick(20)
		icon = self.boy.screen.ndarray[72:80, 8:56, :3].astype(int)
		if (icon.max(axis=2) - icon.min(axis=2)).max() < 40:
			self.record.error('no colour', 'the move type icon is black and white', self.boy.screen.image)
		self.choose(move)

	def use(self, item, target=None):
		"""Use something from the bag pocket that is open."""
		self.choose(item)
		self.choose('Use')
		if target:
			self.tick(60)
			self.choose(target)

	def forget(self, move):
		"""Say yes to forgetting a move, then pick it."""
		self.mash(lambda: self.cursor_at('Yes'), what='the question')
		self.press('a')
		self.mash(lambda: self.cursor_at('') and not self.cursor_at('Yes'), what='the move list')
		self.tick(30)
		self.snap('move list')
		self.choose(move)

	def back(self, item):
		self.mash(lambda: self.cursor_at(item), what=f'the menu with {item}', button='b')

	def switch(self, button, done, what, limit=240):
		"""Press a button that changes one screen into another, which may not show parts of both at a time."""
		def cells():
			pixels = self.boy.screen.ndarray[:, :, :3].reshape(18, 8, SCREEN_COLS, 8, 3).transpose(0, 2, 1, 3, 4)
			return pixels.reshape(18, SCREEN_COLS, -1).copy()
		def sprites():
			covered, oam = numpy.zeros((18, SCREEN_COLS), bool), self.boy.memory[0xfe00:0xfea0]
			for y, x in zip(oam[::4], oam[1::4]):
				if 0 < y < 160 and 0 < x < 168:
					covered[max(0, (y - 16) // 8):(y + 7) // 8, max(0, (x - 8) // 8):(x + 7) // 8] = True
			return covered
		old, seen = cells(), []
		covered = sprites()
		self.hit(button)
		for _ in range(limit):
			self.tick()
			if not seen or (seen[-1][0] != (now := cells())).any():
				seen.append((cells(), sprites(), self.boy.screen.image.convert('RGB').copy()))
			if done():
				break
		else:
			raise Failure(f'still waiting for {what} after {limit} frames')
		self.tick(20)
		new = cells()
		differ = (old != new).any(axis=2) & ~covered & ~sprites()
		for frame, hidden, image in seen:
			usable = differ & ~hidden
			left, right = ((frame == other).all(axis=2) & usable for other in (old, new))
			if min(left.sum(), right.sum()) > 30:
				self.record.error('half-drawn screen', f'{left.sum()} cells of the old and {right.sum()} of the new one '
					f'while {what}', image)

	def menu_looks(self):
		"""The menu without its cursor, above the message box."""
		return [re.sub('[▶▷]', ' ', row) for row in self.screen_text()[:BOX_TOP]]

	def visit(self, entry, label=None):
		"""Open the screen behind an entry and go back, which has to show the same menu as before."""
		self.point_at(entry)
		before = self.menu_looks()
		self.press('a', after=30)
		self.mash(lambda: self.menu_looks() != before, what=f'{entry} to open')
		self.tick(150)
		self.snap(label or entry)
		for _ in range(12):
			if self.menu_looks() == before:
				return
			self.press('b', after=150)
		self.record.error('missing', f'the menu is not the same after {entry}: {before} then {self.menu_looks()}', self.boy.screen.image)
		raise Failure(f'no way back from {entry}')

	def leave(self):
		"""Back out of every menu to the map."""
		for _ in range(8):
			if self.on_map():
				return
			self.press('b', after=80)
		raise Failure('the menus did not close')


MAPS = read_constants('constants/map_constants.asm')
MONS = read_constants('constants/pokemon_constants.asm')
MOVES = read_constants('constants/move_constants.asm')
ITEMS = read_constants('constants/item_constants.asm')
TRAINERS = read_constants('constants/trainer_constants.asm')
EVENTS = read_constants('constants/event_flags.asm')
MARTS = read_constants('constants/mart_constants.asm')
PHONE = read_constants('constants/phone_constants.asm')
FLAGS = {**read_constants('constants/ram_constants.asm'), **read_constants('constants/battle_constants.asm'),
	**read_constants('constants/serial_constants.asm')}


# Scenarios. Each starts in the player's room, ends back on the map, and
# returns text that must have been shown.

# Maps with each kind of tiles: towns, a beach, caves, woods, halls, shops and houses, some of them crowded
START_PLACES = (('NEW_BARK_TOWN', 8, 9), ('OLIVINE_CITY', 20, 20), ('GOLDENROD_CITY', 15, 20), ('VIOLET_CITY', 20, 20),
	('CELADON_CITY', 15, 15), ('UNION_CAVE_1F', 10, 10), ('ILEX_FOREST', 10, 20), ('GOLDENROD_GAME_CORNER', 10, 8),
	('CHERRYGROVE_POKECENTER_1F', 5, 6), ('GOLDENROD_DEPT_STORE_1F', 8, 5), ('SAFFRON_CITY', 18, 20), ('SPROUT_TOWER_1F', 7, 12))
SPEED_TEXT = 'Growlmon fired off', 'a great big ember.'


def paragraphs(game):
	"""Scrolling, a new paragraph, numbers and symbols, all in one message."""
	text = game.text(('text', 'The first line and'), ('line', 'the second line,'), ('cont', 'then a third one.'),
		('cont', 'A fourth scrolls.'), ('para', 'New paragraph!'), ('line', '×99 is 1234567890.'),
		('para', "It's Prof.Gennai's"), ('line', "and we'll say 50%…"), 'done')
	game.script('opentext', ('writetext', text), 'waitbutton', 'closetext')
	game.mash(game.ended)
	return ('The first line and the second line, then a third one. A fourth scrolls. New paragraph! '
		"×99 is 1234567890. It's Prof.Gennai's and we'll say 50%…"),


def sign(game):
	"""A real sign and a person outside, with moving people and water near."""
	game.go('NEW_BARK_TOWN', 8, 9)
	game.press('up', after=30)
	before = game.map_looks()
	game.press('a')
	game.mash(lambda: not game.box, what='the sign to close')
	game.tick(30)
	game.same_map(before, 'the sign')
	game.press('left', after=10)
	game.press('left', after=30)
	game.press('left', after=30)
	game.press('up', after=30)
	game.snap('by the teacher')
	before = game.map_looks()
	game.press('a')
	game.mash(lambda: not game.box, what='the talk to end')
	game.tick(30)
	game.same_map(before, 'talking')
	game.go('PLAYERS_HOUSE_2F', *game.home)
	return 'New Bark Town',


def yes_no(game):
	ask = game.text(('text', 'Do you want to'), ('line', 'answer this?'), 'done')
	yes = game.text(('text', 'You said yes.'), 'done')
	no = game.text(('text', 'You said no.'), 'done')
	game.script('opentext', ('writetext', ask), 'yesorno', ('writetext', yes), 'waitbutton',
		('writetext', ask), 'yesorno', ('writetext', no), 'waitbutton', 'closetext')
	for answer in 'a', 'b':
		game.mash(lambda: game.cursor_at('Yes'), what='the menu')
		game.tick(20)
		game.snap('menu')
		game.press(answer)
		game.mash('You said yes.' if answer == 'a' else 'You said no.')
	game.mash(game.ended)
	return 'Do you want to answer this? You said yes. Do you want to answer this? You said no.',


def mart(game):
	game.poke('wMoney', 0x05, 0, 0)
	game.script('opentext', ('pokemart', 0, MARTS['MART_CHERRYGROVE_DEX']), 'closetext')
	game.wait('help you?')
	game.tick(60)
	game.choose('Buy')
	game.tick(90)
	game.snap('list')
	game.press('a', after=60)
	game.snap('quantity')
	game.press('up', after=20)
	game.press('up', after=20)
	game.press('a', after=30)
	game.wait('will be ¥')
	game.tick(60)
	game.press('a')
	game.mash('Thank you!')
	game.tick(90)
	game.snap('after buying')
	for _ in range(6):
		game.press('b', after=60)
		if game.cursor_at('Buy'):
			break
	game.mash(game.on_map, what='the shop to close', button='b')
	return 'How many?', '3 Digi Balls will be ¥600.', 'Here you are. Thank you!', 'Please come again!'


def items(game):
	game.script('opentext', ('verbosegiveitem', ITEMS['RARE_CANDY'], 5), ('verbosegiveitem', ITEMS['POKE_BALL'], 12),
		('verbosegiveitem', ITEMS['POTION'], 1), 'closetext')
	game.mash(game.ended)
	return 'gained 5 Rare Candies.', 'gained 12 Digi Balls.', 'gained Potion.', 'put the Potion in the Med.Pocket.'


def phone(game):
	game.set('wSpecialPhoneCallID', PHONE['SPECIALCALL_WORRIED'])
	game.hit('left', 20)
	game.wait(lambda: game.box, 900, 'the mail')
	game.mash(lambda: game.cursor_at('Yes'), what='the question')
	game.snap('question')
	game.press('a')
	game.mash(game.on_map, what='the mail to close')
	game.hit('right', 20)
	game.tick(60)
	return "it's Mom.", 'Should I save it?'


def pokegear(game):
	"""The clock, mail and radio, where the text palette belongs to the town map."""
	def back():
		return game.record.now[14][0].startswith('Read or')

	game.set('wStatusFlags', game.get('wStatusFlags') | 1)  # has the Pokédex, so the Pokégear is third
	game.poke('wPokegearFlags', 0xff)
	# Jack writes as soon as he can. It doesn't stop the player.
	game.poke('wPhoneList', 1 << PHONE['PHONE_MOM'] - 1 | 1 << PHONE['PHONE_SCHOOLBOY_JACK'] - 1)
	for _ in range(40):
		if game.get('wUnreadMail'):
			break
		game.set('wReceiveCallDelay_MinsRemaining', 0)
		game.tick(2)
	if game.get('wUnreadMail') != 1 << PHONE['PHONE_SCHOOLBOY_JACK'] - 1:
		raise Failure('no mail from Jack')
	game.tick(40)
	game.snap('mail arrives')
	game.tick(120)
	game.press('start', after=60)
	game.press('down', 'down', 'a')
	game.wait(lambda: 'exit.' in game.screen_text()[16], what='the clock')
	game.tick(30)
	game.snap('clock')
	game.check_rows([r'(Sun|Mon|Tues|Wednes|Thurs|Fri|Satur)day.*(Morning|Day|Evening|Night)', r'Press any button to exit\.'])
	game.press('right', after=120)
	game.snap('map')
	game.check_rows([r'New Bark Town'])
	game.press('right')
	game.wait('to whom?')
	game.tick(30)
	game.snap('mail')
	game.check_rows([r'Mail.*1 new', r'Jack.*Schoolboy'])
	game.press('down')
	game.press('a', after=60)
	game.snap('unread mail')
	game.choose('Read')
	game.tick(60)
	game.mash(back, what='the mail')
	game.tick(30)
	game.snap('read mail')
	if game.get('wUnreadMail') or any('new' in row for row in game.screen_text()):
		raise Failure('the mail is still unread')
	game.press('a', after=60)
	game.snap('mail menu')
	game.choose('Delete')
	game.mash(lambda: game.cursor_at('Yes'), what='the question')
	game.snap('delete')
	game.press('a', after=60)
	game.press('up')
	game.press('a', after=60)
	game.choose('Write')
	game.wait('reply!')
	game.mash(back, what='the reply')
	game.press('right', after=120)
	game.snap('radio')
	for _ in range(40):
		if game.record.now[14][0]:
			break
		game.press('up', after=6)
	game.tick(900)
	game.snap('station')
	game.check_rows([r'Station.*Tune', r"On air.*Oak's Digimon Talk"])
	game.leave()
	return 'Read or write to whom?', 'Sending the mail……', "You've got a reply!", 'Mail already?'


def pc(game):
	game.script('opentext', game.special('Special_PlayersHousePC'), 'closetext')
	game.mash(lambda: game.cursor_at(''), what='the PC menu')
	game.tick(30)
	game.snap('menu')
	game.press('a', after=90)
	game.snap('first item')
	game.press('b', after=60)
	for _ in range(8):
		if game.ended():
			break
		game.press('b', after=60)
	game.wait(game.ended)
	return 'turned on the PC.', 'What do you want to do?'


def save(game):
	game.press('start', after=60)
	game.choose('Save')
	game.wait('save the game?')
	game.tick(40)
	game.snap('question')
	game.press('a')
	game.mash('the game.', what='saving')
	game.tick(30)
	game.mash(lambda: not game.box, what='the box to close')
	return 'Would you like to save the game?', 'saved the game.'


def script_menus(game):
	"""Every menu that a map script opens, on its own map."""
	maps = dict(re.findall(r'^\tmap_attributes (\w+), (\w+),', Path(ROOT, 'data/maps/attributes.asm').read_text(), re.M))
	maps = {**{f'maps/{name}.asm': (name, place) for name, place in maps.items()},
		'engine/events/fossils.asm': ('PewterMuseumOfScience1F', 'PEWTER_MUSEUM_OF_SCIENCE_1F'),
		'engine/events/std_scripts.asm': ('GoldenrodDeptStore6F', 'GOLDENROD_DEPT_STORE_6F')}
	shown = 0
	game.poke('wCoins', 9999 >> 8, 9999 & 0xff)
	for path, (name, place) in maps.items():
		source, label, menus = Path(ROOT, path).read_text(), '', []
		if not re.search(r'^\tverticalmenu$', source, re.M):
			continue
		for line in source.splitlines():
			if found := re.match(r'(\w+):', line):
				label = found[1]
			elif found := re.match(r'\tloadmenu (\.?\w+)', line):
				menus.append(label + found[1] if found[1][0] == '.' else found[1])
		x, y = re.search(r'^\twarp_event +(\d+), +(\d+),', Path(ROOT, f'maps/{name}.asm').read_text(), re.M).groups()
		game.go(place, int(x), int(y))
		for menu in dict.fromkeys(menus):
			owner, _, local = menu.partition('.')
			found = re.search(rf'^{owner}:', source, re.M)
			if menu not in game.sym or not found:
				continue  # only in other versions, or shared with another map
			data = source[found.start():]
			data = data[data.index(f'\n.{local}:') if local else 0:]
			count, rest = re.search(r'^\tdb (\d+)(?: +; items)?\n(.*)', data, re.M | re.S).groups()
			items = re.findall(r'^\tdb "([^"]*)@"', rest, re.M)[:int(count)]
			names = [re.split('  |{', item)[0] for item in items]
			# Scripts find their menus in their own bank, so copy each menu to the same place in the empty one.
			bank, where = game.sym[menu]
			free, size = game.free, min(0x200, 0x7fff - where)
			if where <= game.mark:
				raise Failure(f'{menu} is where the mark is')
			if where < free + 0x100:
				game.free = where + size  # the script goes after the menu then
			game.boy.memory[game.bank, where:where + size] = list(game.boy.memory[bank, where:where + size])
			text = game.text(('text', 'Which one would'), ('line', 'you like, Gennai?'), 'done')
			game.script('opentext', ('writetext', text), ('loadmenu', where), 'verticalmenu', 'closewindow', 'closetext')
			game.wait(lambda: game.cursor_at(''), 600, f'{menu}')
			game.tick(20)
			game.snap(menu[-20:])
			rows = game.screen_text()
			for item in names:
				row = next((row for row, text in enumerate(rows) if re.search(rf'[│ ▶]{re.escape(item)}( |│|$)', text)), None)
				if row is None:
					game.record.error('missing', f'{item!r} of {menu} in {rows}', game.boy.screen.image)
				elif item[0] not in ' ×0123456789' and not any(attr & 8 for attr in game.visible(row)[1]):
					game.record.error('wide entry', f'{item!r} of {menu}', game.boy.screen.image)
			game.press(*['down'] * (len(items) - 1), after=8)
			game.press('a')
			game.wait(game.ended, 600, 'the menu to close')
			game.free = free
			shown += 1
	if shown < 30:
		game.record.error('missing', f'only {shown} menus found')
	game.go('PLAYERS_HOUSE_2F', *game.home)
	return 'Which one would you like, Gennai?',


def pc_menus(game):
	"""The menus of both PCs, which are drawn again after every other screen."""
	def entries(*wanted):
		game.tick(30)
		game.check_rows([rf'[│ ▶]{re.escape(entry)}( |│|$)' for entry in wanted])
	game.poke('wPlayerName', *encode('WwMmWwM@'))
	for event in 'EVENT_DECO_BED_1', 'EVENT_DECO_CARPET_1', 'EVENT_DECO_PLANT_1':
		if event in EVENTS:
			flag = EVENTS[event]
			bank, where = game.address('wEventFlags')
			game.boy.memory[bank, where + flag // 8] |= 1 << flag % 8
	game.fill('Items', ('REPEL', 2), ('NUGGET', 5))
	game.add('KIMERAMON', 40)
	game.set('wHallOfFameCount', 1)
	game.set('wStatusFlags', game.get('wStatusFlags') | 1)
	add_mail(game, ['Gennai', 'WWWWWWW', 'Mimi'])
	game.go('CHERRYGROVE_POKECENTER_1F', 5, 6)
	game.script('opentext', ('callasm', game.sym['PokemonCenterPC']), 'closetext')
	game.mash(lambda: game.cursor_at('Bill'), what='the PC menu')
	top = ["Bill's PC", "WwMmWwM's PC", "Prof.Oak's PC", 'Hall of Fame', 'Turn Off']
	entries(*top)
	for entry in top[0], top[3]:
		game.visit(entry)
	game.choose(top[2])
	game.mash('The link to Prof.')
	asked = game.record.text().count('Access whose PC?')
	game.mash(lambda: game.record.text().count('Access whose PC?') > asked, what='the PC menu after the rating')
	game.tick(30)
	entries(*top)
	game.point_at(top[1], 'up')
	game.choose(top[1])
	game.mash(lambda: game.cursor_at('Withdraw Item'), what="the player's PC")
	own = ['Withdraw Item', 'Deposit Item', 'Toss Item', 'Mail Box']
	entries(*own, 'Log Off')
	for entry in own[1], own[3], own[1]:
		game.visit(entry)
	game.point_at('Mail Box', 'up')
	game.choose('Mail Box')
	game.tick(60)
	game.press('a', after=30)
	mail = ['Read Mail', 'Put in Bag', 'Attach Mail', 'Cancel']
	entries(*mail)
	for entry in 'Read Mail', 'Attach Mail':
		game.point_at(entry)
		game.press('a', after=150)
		game.press('b', after=150)
		game.check_rows(['Gennai'])
		game.press('a', after=30)
		entries(*mail)
	game.press('b', after=60)
	game.press('b', after=60)
	entries(*own, 'Log Off')
	game.press('b')
	game.wait(lambda: game.cursor_at('Bill') or game.cursor_at('WwMmWwM'), what='the PC menu')
	entries(*top)
	game.press('b')
	game.mash(game.ended)
	# The one at home
	game.go('PLAYERS_HOUSE_2F', *game.home)
	game.script('opentext', game.special('Special_PlayersHousePC'), 'closetext')
	game.mash(lambda: game.cursor_at('Withdraw Item'), what='the PC menu')
	entries(*own, 'Decoration', 'Turn Off')
	game.visit('Decoration')
	entries(*own, 'Decoration', 'Turn Off')
	game.press('b')
	game.mash(game.ended)
	return 'What do you want to do?',


def submenus(game):
	"""The menus on top of the party, the bag and the party in a battle, as they open and close."""
	field = ['Cut', '(?:Brick Break|Rock Smash)', 'Headbutt', 'Waterfall']
	def open_menu(wanted, button='a', what='opening the menu'):
		game.switch(button, lambda: game.cursor_at(wanted[0]), what)
		game.check_rows([rf'[│ ▶]{entry}( |│|$)' for entry in wanted])
	game.add('KIMERAMON', 40, ['CUT', 'ROCK_SMASH', 'HEADBUTT', 'WATERFALL'])
	game.add('NYOKOMON', 40)
	game.add('TANEMON', 40, Item=ITEMS['FLOWER_MAIL'])
	game.fill('Items', ('REPEL', 2), ('NUGGET', 5))
	game.press('start', after=60)
	game.choose('Digimon')
	game.tick(90)
	closed = lambda: not any(map(game.cursor_at, ('Cut', 'Enter', 'Summary', 'Cancel', 'Give', 'Item', 'Quit', 'Swap', 'Use', 'By Type')))
	open_menu(field + ['Summary', 'Switch', 'Item', 'Cancel'])
	game.switch('b', closed, 'closing the menu')
	open_menu(field)
	game.point_at('Item', 'up')
	open_menu(['Give', 'Take', 'Swap'])
	game.press('down', 'down')
	game.switch('b', closed, 'closing the item menu')
	game.point_at('Nyokomon')
	open_menu(['Summary', 'Switch', 'Item', 'Cancel'])
	game.switch('b', closed, 'closing the short menu')
	game.press('down')
	open_menu(['Summary', 'Switch', 'Mail', 'Cancel'])
	game.point_at('Mail')
	open_menu(['Read', 'Take', 'Quit'])
	game.switch('b', closed, 'closing the mail menu')
	game.press('b', after=120)
	game.point_at('Bag')
	game.press('a', after=120)
	open_menu(['Use', 'Give', 'Toss', 'Quit'])
	game.switch('b', closed, 'closing the item menu')
	open_menu(['By Type', 'By Name', 'Quit'], 'start')
	game.switch('b', closed, 'closing the sorting menu')
	game.leave()
	game.tick(60)
	game.script('opentext', ('callasm', game.sym['BT_PartySelect']), 'closetext')
	game.wait(lambda: game.cursor_at(''), what='the Battle Tower')
	game.tick(30)
	game.point_at('Kimeramon', 'up')
	game.tick(10)
	open_menu(['Enter', 'Summary', 'Cancel'])
	game.switch('b', closed, 'closing the Battle Tower menu')
	game.tick(30)
	for place in 'First', 'Second', 'Third':
		open_menu(['Enter', 'Summary', 'Cancel'])
		game.press('a', after=90)
		game.check_rows([place])
		game.press('down')
	game.check_rows(['Yes', '▶No', r'Enter battle\?'])
	game.press('b', after=60)
	game.press('b')
	game.wait(game.ended)
	game.tick(60)
	game.fight('NYOKOMON', 5, ['GROWL'])
	game.battle_menu('Digimon')
	game.tick(120)
	for button in 'b', 'down':
		open_menu(['Switch', 'Summary', 'Cancel'])
		if button == 'down':
			game.press('down', 'down')
			button = 'a'
		game.switch(button, closed, 'closing the menu in a battle')
	game.visit('Kimeramon', 'again')
	game.press('b', after=90)
	game.battle_menu('Run')
	game.mash(game.ended)
	return 'Choose a Digimon.',


def yes_no_screens(game):
	"""Yes and No on screens that load tiles of their own."""
	def ask(what, button=None, limit=3000):
		if button:
			game.press(button)
		game.mash(lambda: game.cursor_at('Yes'), limit, what)
		game.tick(20)
		game.check_rows(['▶Yes', ' No'])
		game.switch('down', lambda: game.cursor_at('No'), f'moving the cursor {what}')
	game.add('KIMERAMON', 40)
	game.poke('wCoins', 0, 100)
	game.poke('wKeyItems', ITEMS['COIN_CASE'], 0)
	for name in 'Special_CardFlip', 'Special_SlotMachine':
		game.script('opentext', game.special(name), 'closetext')
		if name == 'Special_SlotMachine':
			game.wait(lambda: 'How many' in game.record.text() or 'Bet' in game.record.text(), 900, 'the slots')
			game.tick(30)
			game.snap('slots')
			for _ in range(400):
				if game.cursor_at('Yes'):
					break
				game.press('a', after=12)
		ask(name)
		game.press('a')
		game.wait(game.ended, 900, 'the game to close')
		game.tick(60)
	game.script('opentext', ('callasm', game.sym['_BillsPC']), 'closetext')
	game.tick(200)
	game.snap('box')
	ask('the box', 'b')
	game.press('a', after=60)
	game.mash(game.ended)
	return 'Play with three coins?', 'Play again?', 'Continue Box operations?'


START_MENU = ['Digivice', 'Digimon', 'Bag', 'D-Terminal', 'WwMmWwM', 'Save', 'Options', 'Exit']


def open_start_menu(game, entries, first=2):
	game.switch('start', lambda: game.cursor_at(''), 'opening the menu')
	rows = game.screen_text()
	shown = [rows[row].rstrip(' │').split('│')[-1].strip(' ▶') for row in range(first, first + 2 * len(entries), 2)]
	if shown != entries:
		game.record.error('wrong entries', f'{shown} instead of {entries}', game.boy.screen.image)
	return rows


def menu_pixels(game):
	return game.boy.screen.ndarray[:, 80:, :3].copy()


def same_menu(game, before, what):
	"""Every entry has to be back, pixel for pixel."""
	changed = (menu_pixels(game) != before).any(axis=(1, 2))
	if changed.any():
		game.record.error('menu changed', f'after {what}, from line {changed.argmax()}', game.boy.screen.image)


def start_menu(game):
	"""The menu on maps of every kind, with the boxes that go on top of it, and back from every screen."""
	game.add('KIMERAMON', 40)
	game.set('wStatusFlags', game.get('wStatusFlags') | 1)
	game.poke('wPokegearFlags', 0xff)
	game.poke('wPlayerName', *encode('WwMmWwM@'))
	for place, x, y in START_PLACES:
		game.go(place, x, y)
		open_start_menu(game, START_MENU)
		game.snap(place)
		for _ in START_MENU:
			game.press('down', after=20)
		game.point_at('Save', 'up')
		game.tick(20)
		before = menu_pixels(game)
		game.switch('a', lambda: game.cursor_at('Yes'), 'opening the save box')
		game.snap('save')
		game.check_rows(['Player *WwMmWwM', 'Badges', 'Digivice', 'Time', 'save', 'the game'])
		game.switch('b' if x % 2 else 'down', lambda: game.cursor_at('Save') or game.cursor_at('No'), 'answering')
		if game.cursor_at('No'):
			game.switch('a', lambda: game.cursor_at('Save'), 'refusing to save')
		same_menu(game, before, 'refusing to save')
		game.switch('b', lambda: not game.cursor_at(''), 'closing the menu')
		game.tick(30)
	game.go('PLAYERS_HOUSE_2F', *game.home)
	open_start_menu(game, START_MENU)
	for entry in START_MENU[:5] + START_MENU[6:7]:
		game.point_at(entry)
		game.on_card = entry == START_MENU[4]
		game.press('a', after=150)
		for _ in range(4):
			if game.cursor_at(entry) and 'Exit' in ' '.join(game.screen_text()):
				break
			game.press('b', after=150)
		game.on_card = False
		game.check_rows(START_MENU)
	game.press('b', after=40)
	return 'Would you like to save the game?',


def short_start_menu(game):
	"""The entries move up when some are missing, which puts others between the save box and its message."""
	def check(entries, first=2):
		open_start_menu(game, entries, first)
		asking = 'Quit' if 'Quit' in entries else 'Save'
		for answer in 'b', 'a':
			game.point_at(asking, 'up')
			game.tick(20)
			before = menu_pixels(game)
			game.press('a')
			game.mash(lambda: game.cursor_at('Yes'), what='the question')
			game.tick(20)
			game.snap(entries[0])
			if answer == 'a':
				game.press('down', after=20)
			game.switch(answer, lambda: game.cursor_at(asking), f'answering No to {asking}')
			same_menu(game, before, asking)
			game.check_rows(entries)
		game.press('b', after=40)
	game.poke('wPlayerName', *encode('WwMmWwM@'))
	flags, contest = game.get('wStatusFlags'), game.get('wStatusFlags2')
	rest = START_MENU[4:]
	for pokedex, party, gear in (0, 0, 0), (0, 0, 1), (0, 1, 0), (0, 1, 1), (1, 1, 0), (1, 1, 1):
		if party and not game.get('wPartyCount'):
			game.add('KIMERAMON', 40)
		game.set('wStatusFlags', flags & ~1 | pokedex)
		game.poke('wPokegearFlags', 0xff if gear else 0)
		front = START_MENU[:1] * pokedex + START_MENU[1:2] * party
		gear = START_MENU[3:4] * gear
		check(front + ['Bag'] + gear + rest)
		if party:
			# The box of a contest has tiles that only the park leaves free.
			game.go('NATIONAL_PARK_BUG_CONTEST', 10, 40)
			game.script(('callasm', game.sym['StartBugContestTimer']))
			game.wait(game.ended)
			game.set('wStatusFlags2', contest | 4)
			check(front + gear + ['WwMmWwM', 'Quit', 'Options', 'Exit'], 4)
			game.set('wStatusFlags2', contest)
			game.go('PLAYERS_HOUSE_2F', *game.home)
	return 'Would you like to save the game?',


def egg(game):
	game.add('NYOKOMON', 1, Happiness=0)
	game.poke('wPartyMon1IsEgg', game.get('wPartyMon1IsEgg') | 0x40)
	game.script(('callasm', game.sym['OverworldHatchEgg']))
	game.mash('nickname')
	game.tick(60)
	game.snap('nickname')
	game.press('b')
	game.wait(game.ended, 900, 'the map')
	return 'Huh?', 'Nyokomon came out of its Digi-egg!'


def bag(game):
	"""Healing, a level, a new move and an evolution, all from the bag."""
	game.add('KIMERAMON', 43, ['SCRATCH', 'LEER', 'BITE', 'GUST'], HP=(0, 9))
	game.add('NYOKOMON', 6, ['ABSORB', 'GROWL'])
	game.fill('Items', ('REPEL', 2))
	game.fill('Medicine', ('POTION', 3), ('RARE_CANDY', 5))
	game.press('start', after=60)
	game.choose('Bag')
	game.tick(90)
	game.choose('Repel')
	game.choose('Use')
	game.mash('used the', what='the Repel')
	game.back('Repel')
	game.press('right', after=60)
	game.use('Potion', 'Kimeramon')
	game.mash('recovered')
	game.back('Potion')
	game.use('Rare Candy', 'Kimeramon')
	game.mash('Should it forget')
	game.forget('Leer')
	game.back('Rare Candy')
	game.use('Rare Candy', 'Nyokomon')
	game.mash('Nyokomon digivolve to…')
	game.mash('Yokomon!')
	game.back('Rare Candy')
	game.leave()
	return ('Repels weak Digimon for 100 steps.', 'Kimeramon recovered', 'Kimeramon grew to level 44!',
		'Kimeramon wants to learn Crunch!', 'forgot Leer.', 'Kimeramon learned Crunch!', 'Nyokomon digivolve to… Yokomon!')


def digimentals(game):
	"""Digimentals are key items: they work at any level, can be used again, and do nothing for the wrong Digimon."""
	owned = [ITEMS[name] for name in ('DIGIMENTAL_COURAGE', 'DIGIMENTAL_MIRACLES', 'DIGIMENTAL_HOPE')]
	game.add('VEEMON', 5)
	game.add('WORMMON', 5)
	game.add('FLAMEDRMON', 30)
	game.add('PATAMON', 20, Item=ITEMS['EVERSTONE'])
	game.add('AGUMON', 20)
	game.poke('wKeyItems', *owned, 0)
	game.press('start', after=60)
	game.choose('Bag')
	game.tick(90)
	for _ in range(8):
		if any('Digimental' in row for row in game.screen_text()):
			break
		game.press('right', after=60)
	game.check_list('Digimental of Courage', 'Digimental of Miracles', 'Digimental of Hope')
	for item, name, result in (('Miracles', 'Flamedrmon', None), ('Courage', 'Agumon', None), ('Hope', 'Patamon', None),
			('Courage', 'Wormmon', 'Shadramon'), ('Miracles', 'Veemon', 'Magnamon')):
		item = f'Digimental of {item}'
		game.press('up', 'up', 'up', after=10)
		if result:
			game.use(item)
			game.tick(60)
			game.check_rows([rf'{name}.*'])
			game.choose(name)
			game.mash(f'{result}!')
		else:
			seen = game.record.text().count('any effect')
			game.use(item, name)
			game.mash(lambda: game.record.text().count('any effect') > seen, what='no effect')
		game.back(item)
	# Again, on a Digimon caught later
	game.leave()
	game.add('VEEMON', 5)
	game.press('start', after=60)
	game.choose('Bag')
	game.tick(90)
	game.use('Digimental of Miracles', 'Veemon')
	game.mash(lambda: game.record.text().count('Magnamon!') == 2, what='the second Magnamon')
	game.back('Digimental of Miracles')
	game.leave()
	where = game.address('wKeyItems')
	if [game.boy.memory[where[0], where[1] + i] for i in range(4)] != owned + [0]:
		game.record.error('key items', 'a Digimental was used up')
	return 'Wormmon armor digivolve to… Shadramon!', 'Veemon armor digivolve to… Magnamon!'


def crests(game):
	"""Crests warp a Rookie, Champion or Ultimate straight to its Mega, and can be used again."""
	game.add('AGUMON', 5)
	game.add('GREYMON', 30)
	game.add('MTLGREYMON', 45)
	game.add('WARGREYMON', 60)
	game.add('GOMAMON', 5)
	game.poke('wKeyItems', ITEMS['DIGIMENTAL_COURAGE'], ITEMS['CREST_COURAGE'], ITEMS['CREST_RELIABILITY'], 0)
	game.press('start', after=60)
	game.choose('Bag')
	game.tick(90)
	for _ in range(8):
		if any('Crest' in row for row in game.screen_text()):
			break
		game.press('right', after=60)
	game.check_list('Digimental of Courage', 'Crest of Courage', 'Crest of Reliability')
	done = 0
	for name in 'Wargreymon', 'Agumon', 'Greymon', 'MtlGreymon', 'Gomamon':
		crest = 'Crest of Reliability' if name == 'Gomamon' else 'Crest of Courage'
		seen = game.record.text().count('any effect')
		game.press('up', 'up', 'up', after=10)
		game.use(crest, name)
		if name == 'Wargreymon':
			game.mash(lambda: game.record.text().count('any effect') > seen, what='no effect')
		elif name == 'Gomamon':
			game.mash('Vikemon!')
		else:
			done += 1
			game.mash(lambda: game.record.text().count('Wargreymon!') == done, what=f'{name} to warp')
		game.back(crest)
	game.leave()
	where = game.address('wKeyItems')
	if 0 in [game.boy.memory[where[0], where[1] + i] for i in range(3)]:
		game.record.error('key items', 'a crest was used up')
	return 'Agumon warp digivolve to… Wargreymon!', 'Gomamon warp digivolve to… Vikemon!'


def dna(game):
	"""DNA Digivolutions with one partner and with several, and one that the player cancels."""
	def fuse(leader):
		game.press('start', after=60)
		game.choose('Digimon')
		game.tick(60)
		game.choose(leader)
		game.tick(30)
		game.choose('DNA')
		game.mash(lambda: game.cursor_at('Yes'), what='the question')
		game.choose('Yes')

	game.add('EXVEEMON', 40)
	game.add('STINGMON', 40)
	fuse('Ex-Veemon')
	game.mash('DNA digivolve to…')
	game.wait(lambda: 'Huh?' in game.record.text() or game.press('b', after=10), 900, 'it to stop')
	game.mash(lambda: game.cursor_at('Ex-Veemon'), what='the party')
	game.leave()
	fuse('Ex-Veemon')
	game.mash('Paildramon!')
	game.mash(lambda: game.cursor_at('Paildramon'), what='the party')
	game.leave()
	for name in 'DEVIMON', 'GREYMON', 'GARURUMON', 'KABUTRIMON':
		game.add(name, 40, ['SCRATCH'])  # room for Kimeramon's move
	fuse('Devimon')
	game.mash('Kimeramon!')
	game.mash(lambda: game.cursor_at('Kimeramon'), what='the party')
	game.leave()
	return ('Huh? Ex-Veemon and Stingmon stopped DNA Digivolving!', 'Ex-Veemon and Stingmon DNA digivolve to… Paildramon!',
		'Devimon, Greymon, Garurumon and Kabutrimon DNA digivolve to… Kimeramon!')


def lists(game):
	"""Scrolling through the pockets of the bag and a shop, and using the menus on top of them."""
	check = lambda *wanted: game.check_list(*wanted, numbers=numbers)
	stock = 'Repel Nugget Leftovers Everstone TwistedSpoon Escape_Rope Metal_Coat Magnet'.replace('_', ' ')
	stock = re.findall(r'Escape Rope|Metal Coat|\w+', stock)
	numbers = {name: 11 * i + 1 for i, name in enumerate(stock)} | {'Potion': 3, 'Rare Candy': 5}
	game.fill('Items', *((re.sub('(?<=[a-z])(?=S)| ', '', name).upper().replace('ESCAPEROPE', 'ESCAPE_ROPE')
		.replace('METALCOAT', 'METAL_COAT'), 11 * i + 1) for i, name in enumerate(stock)))
	game.fill('Medicine', ('POTION', 3), ('RARE_CANDY', 5))
	game.poke('wTMsHMs', *[0xff] * 9)
	game.poke('wKeyItems', 1, 2, 3, 4, 5, 0)
	game.poke('wRegisteredItems', 1, 3)
	game.poke('wMoney', 0x05, 0, 0)
	game.press('start', after=60)
	game.choose('Bag')
	game.tick(90)
	check(*stock[:5])
	for _ in range(5):
		game.press('down', after=12)
	check(*stock[1:6])
	game.press('a', after=30)
	game.snap('menu')
	game.press('b', after=30)
	check(*stock[1:6])
	game.press('a', after=30)
	game.choose('Toss')
	game.tick(40)
	game.snap('toss')
	game.press('b', after=40)
	check(*stock[1:6])
	for _ in range(5):
		game.press('down', after=4)
	game.tick(20)
	check(*stock[4:8], 'Cancel')
	for button in 'up', 'down', 'up':
		game.boy.button_press(button)
		game.tick(120)
		game.boy.button_release(button)
		game.tick(20)
	check(*stock[:5])
	for buttons in ('right',) * 7, ('left',) * 7:
		for button in buttons:
			game.press(button, after=8)
		game.tick(40)
	check(*stock[:5])
	game.press('right', after=60)
	check('Potion', 'Rare Candy', 'Cancel')
	game.press('right', 'right', after=60)
	check('DynamicPunch', 'Dragon Claw')
	for _ in range(9):
		game.press('down', after=12)
	game.snap('TMs')
	game.press('right', 'right', after=60)
	check('Bicycle', 'Old Rod', 'Good Rod', 'Super Rod', 'Itemfinder')
	game.leave()
	numbers['Potion'] = 200
	game.script('opentext', ('pokemart', 0, MARTS['MART_CHERRYGROVE_DEX']), 'closetext')
	game.wait('help you?')
	game.tick(60)
	game.choose('Buy')
	game.tick(90)
	check('Digi Ball', 'Heal Ball', 'Potion', 'Antidote')
	for _ in range(8):
		game.press('down', after=10)
	check('Cancel')
	for _ in range(8):
		game.press('up', after=10)
	check('Digi Ball', 'Heal Ball', 'Potion', 'Antidote')
	game.press('down', after=20)
	game.press('down', after=20)
	game.press('a', after=60)
	check('Digi Ball', 'Heal Ball', 'Potion')
	for _ in range(6):
		game.press('b', after=60)
		if game.cursor_at('Buy'):
			break
	numbers['Potion'] = 3
	game.choose('Sell')
	game.tick(90)
	check(*stock[:5])
	game.press('a', after=60)
	check(*stock[:4])
	game.press('b', after=90)
	check(*stock[:5])
	game.mash(game.on_map, what='the shop to close', button='b')
	return 'Repels weak Digimon for 100 steps.', 'Use for escaping from caves, etc.'


def long_lists(game):
	"""The same, with the longest names that are planned."""
	if 'PlaceNarrowListName.got_name' not in game.sym:
		return ()
	game.names.update({'Repel': 'Digimental of Friendship', 'Leftovers': 'Digimental of Reliability', 'Everstone': 'Digimental of Knowledge',
		'TwistedSpoon': 'Digimental of Honesty',
		'Escape Rope': 'Digimental of Sincerity', 'Good Rod': 'Digimental of Light', 'Magnet': 'Digimental of Kindness', 'Potion': 'Digimental of Friendship',
		'DynamicPunch': 'Transcendent Sword', 'Curse': 'Transcendent Sword'})
	return lists(game)


def item_pc(game):
	"""The list of items in the PC: scrolling, withdrawing and tossing."""
	stock = ['REPEL', 'NUGGET', 'LEFTOVERS', 'EVERSTONE', 'TWISTEDSPOON', 'ESCAPE_ROPE']
	names = ['Repel', 'Nugget', 'Leftovers', 'Everstone', 'TwistedSpoon', 'Escape Rope']
	numbers = {name: 11 * i + 9 for i, name in enumerate(names)}
	check = lambda *wanted: game.check_list(*wanted, numbers=numbers)
	game.fill('PCItems', *zip(stock, numbers.values()))
	game.fill('Items')
	game.script('opentext', game.special('Special_PlayersHousePC'), 'closetext')
	game.mash(lambda: game.cursor_at('Withdraw Item'), what='the PC menu')
	game.tick(30)
	game.press('a', after=120)
	check(*names[:4])
	for _ in range(4):
		game.press('down', after=12)
	check(*names[1:5])
	game.press('a', after=40)
	check(*names[1:4])
	game.press('up', 'up', after=10)
	game.press('a', after=60)
	game.mash(lambda: game.cursor_at(game.names.get('TwistedSpoon', 'TwistedSpoon')), what='the list')
	numbers['TwistedSpoon'] -= 3
	check(*names[1:5])
	for _ in range(3):
		game.press('down', after=4)
	game.tick(20)
	check(*names[3:6], 'Cancel')
	for button in 'up', 'down', 'up':
		game.boy.button_press(button)
		game.tick(90)
		game.boy.button_release(button)
		game.tick(20)
	check(*names[:4])
	game.press('b', after=90)
	game.choose('Toss Item')
	game.tick(120)
	check(*names[:4])
	game.press('a', after=60)
	game.press('a', after=60)
	game.mash(lambda: game.cursor_at('Yes'), what='the question')
	check(names[0])
	game.press('a', after=60)
	game.mash(lambda: game.cursor_at(game.names.get('Repel', 'Repel')), what='the list')
	numbers['Repel'] -= 1
	check(*names[:4])
	game.press('b', after=90)
	game.press('b', after=90)
	game.wait(game.ended)
	return 'How many do you want to withdraw?', 'Withdrew 3', 'Repels weak Digimon for 100 steps.'


def long_item_pc(game):
	"""The same, with the longest names that are planned."""
	if 'PlaceNarrowListName.got_name' not in game.sym:
		return ()
	game.names.update({'Nugget': 'Digimental of Friendship', 'Leftovers': 'Digimental of Reliability',
		'Everstone': 'Digimental of Knowledge', 'TwistedSpoon': 'Digimental of Sincerity', 'Escape Rope': 'Digimental of Light'})
	return item_pc(game)[2:]


def add_mail(game, names):
	(bank, where), (_, after) = game.sym['sMailbox1'], game.sym['sMailbox2']
	author, kind = (game.sym[f'sMailbox1{name}'][1] - where for name in ('Author', 'Type'))
	game.boy.memory[bank, where - 1] = len(names)
	for i, name in enumerate(names):
		mail = [0] * (after - where)
		mail[:3] = encode('Hi@')
		mail[author:author + len(name) + 1] = encode(name + '@')
		mail[kind] = ITEMS['FLOWER_MAIL']
		game.boy.memory[bank, where + i * len(mail):where + (i + 1) * len(mail)] = mail


def mailbox(game):
	"""The list of who sent mail, on top of the map: scrolling, reading and deleting."""
	names = ['Gennai', 'WWWWWWW', 'Mimi', 'Joe', 'Izzy', 'Sora']
	add_mail(game, names)
	game.fill('Items')
	game.script('opentext', game.special('Special_PlayersHousePC'), 'closetext')
	game.mash(lambda: game.cursor_at('Withdraw Item'), what='the PC menu')
	game.choose('Mail Box')
	game.tick(60)
	game.check_list(*names[:4])
	for _ in range(4):
		game.press('down', after=12)
	game.check_list(*names[1:5])
	game.press('up', after=12)
	game.press('a', after=30)
	game.snap('menu')
	game.press('a', after=120)
	game.snap('mail')
	game.press('b', after=150)
	game.check_list(*names[1:5])
	game.choose('Joe')
	game.choose('Put in Bag')
	game.mash(lambda: game.cursor_at('Yes'), what='the question')
	game.press('a', after=30)
	game.mash(lambda: game.cursor_at('Izzy'), what='the list')
	game.check_list('WWWWWWW', 'Mimi', 'Izzy', 'Sora')
	for _ in range(2):
		game.press('down', after=12)
	game.check_list('Mimi', 'Izzy', 'Sora', 'Cancel')
	for _ in range(6):
		if game.ended():
			break
		game.press('b', after=90)
	game.wait(game.ended)
	return 'What do you want to do?',


def main_menu(game):
	"""The box for saving, then a reset, the main menu and Continue."""
	game.poke('wPlayerName', *encode('WwMmWwM@'))
	game.poke('wStatusFlags', game.get('wStatusFlags') | 1)
	game.press('start', after=60)
	game.choose('Save')
	game.wait('save the game?')
	game.tick(40)
	box = ['Player *WwMmWwM', 'Badges', 'Digivice', 'Time']
	game.check_rows(box)
	game.press('a')
	game.mash('the game.', what='saving')
	game.tick(30)
	game.mash(lambda: not game.box, what='the box to close')
	game.reset()
	choices = ['Continue', 'New Game', 'Options', 'Music Player']
	clock = ['day', r'(Morning|Day|Evening|Night) +\d+:\d\d']
	game.check_rows(choices + clock)
	game.press('a', after=150)
	game.check_rows(box)
	game.press('b', after=90)
	game.check_rows(choices + clock)
	game.choose('Options')
	game.tick(90)
	menu = main_options(game)
	menu.check('from the main menu')
	for button in 'right', 'left':
		menu.change(button)
	game.press('b', after=90)
	game.check_rows(choices + clock)
	game.press('a', after=150)
	game.press('a', after=60)
	game.mash(game.on_map, what='the map')
	game.tick(200)
	return 'Would you like to save the game?', 'saved the game.'


COLORS = [r'Red +Blue', r'Yellow +Green', r'White +Black', 'Pink']


def cases(game):
	"""The lists of wings and candies on top of the party, and the Apricorn Box on top of the bag."""
	game.add('KIMERAMON', 40)
	game.poke('wKeyItems', ITEMS['WING_CASE'], ITEMS['CANDY_JAR'], ITEMS['APRICORN_BOX'], 0)
	game.poke('wWingAmounts', *sum(([(111 * i) >> 8, 111 * i & 0xff] for i in range(6)), []))
	game.poke('wCandyAmounts', 5, 14, 23, 32, 0)
	game.poke('wApricorns', *range(11, 78, 11))
	game.press('start', after=60)
	game.choose('Bag')
	game.tick(90)
	for _ in range(8):
		if any('Wing Case' in row for row in game.screen_text()):
			break
		game.press('right', after=60)
	wings = ['Health Wing', 'Muscle Wing', 'Resist Wing', 'Genius Wing', 'Clever Wing', 'Swift Wing']
	numbers = dict(zip(wings, (0, 111, 222, 444, 555, 333)))

	game.use('Wing Case', 'Kimeramon')
	game.tick(60)
	game.check_list(*wings[:5], numbers=numbers)
	game.check_rows(['Swift Wing', 'Cancel', r'Raises Health\.'])
	game.press('a', after=30)
	game.check_rows([r"You don't have any\."])
	game.press('a', after=60)
	game.choose('Kimeramon')
	game.tick(60)
	for stat in 'Attack', 'Defense', r'Sp\.Atk', r'Sp\.Def', 'Speed':
		game.press('down', after=20)
		game.check_rows([f'Raises {stat}'])
	game.press('down', after=20)
	game.check_rows([r"Don't use\."])
	game.press('up', 'up', after=20)
	game.press('a', after=40)
	game.check_rows([r'Use how many\?'])
	game.press('a')
	game.mash(lambda: game.cursor_at('Yes'), what='the question')
	game.press('a')
	game.mash(lambda: game.cursor_at('Kimeramon'), what='the party')
	game.choose('Kimeramon')
	game.tick(60)
	numbers['Clever Wing'] -= 1
	game.check_list(*wings[:5], numbers=numbers)
	game.back('Wing Case')

	game.use('Candy Jar', 'Kimeramon')
	game.tick(60)
	game.check_rows(['XS', 'S +', 'M', 'L', 'XL', 'Cancel', r'Gives 100 Exp\.'])
	for amount in 800, 3000, 10000, 30000:
		game.press('down', after=20)
		game.check_rows([rf'Gives {amount} Exp\.'])
	game.press('a', after=30)
	game.check_rows([r"You don't have any\."])
	game.press('a', after=60)
	game.choose('Kimeramon')
	game.tick(60)
	game.press('a', after=40)
	game.check_rows([r'Use how many\?'])
	game.press('a')
	game.mash(lambda: game.cursor_at('Kimeramon'), what='the party')
	game.back('Candy Jar')

	game.choose('Apricorn Box')
	game.choose('Use')
	game.tick(60)
	game.check_rows(COLORS + ['×11 +×22', '×33 +×44', '×55 +×66', '×77'])
	game.back('Apricorn Box')
	game.leave()
	return '1 will be applied. Proceed?',


def apricorns(game):
	"""Choosing some for Kurt, then the box with all of them where tiles for footprints are needed."""
	names = [f'{color} Apricorn' for color in ('Red', 'Blue', 'Yellow', 'Green', 'White', 'Black', 'Pink')]
	game.poke('wApricorns', *range(11, 78, 11))
	game.go('KURTS_HOUSE', 4, 5)
	before = game.map_looks()
	game.script('opentext', game.special('Special_SelectApricornForKurt'), 'closetext')
	game.mash(lambda: game.cursor_at(names[0]), what='the list')
	game.tick(30)
	game.check_list(*names[:4])
	for i, name in enumerate(names):
		game.check_list(*names[max(0, i - 3):max(4, i + 1)])
		game.press('a', after=30)
		game.mash(lambda: any('×01' in row for row in game.screen_text()), what='the number')
		game.check_rows([f'│{name} *│'])
		game.press('up', after=12)
		game.check_rows([f'│{name} *│', r'×02'])
		game.press('b', after=30)
		game.mash(lambda: game.cursor_at(name), what='the list')
		game.press('down', after=12)
	game.check_rows(['Cancel'])
	game.press('a', after=30)
	game.mash(game.ended, what='the map')
	game.tick(30)
	game.same_map(before, 'the list')
	game.go('ROUTE_32_COAST', 17, 50)
	before = game.map_looks()
	game.script('opentext', ('callasm', game.sym['ApricornBox']), 'closetext')
	game.tick(60)
	game.check_rows(COLORS)
	game.press('a')
	game.mash(game.ended, what='the map')
	game.tick(30)
	game.same_map(before, 'the Apricorn Box')
	game.press('start', after=60)
	game.choose('Save')
	game.wait('save the game?')
	game.tick(40)
	game.check_rows(['Player', 'Badges', 'Time'])
	game.press('b', after=90)
	game.press('b', after=90)
	game.same_map(before, 'the save box')
	game.go('PLAYERS_HOUSE_2F', *game.home)
	return ()


def fruit_trees(game):
	"""Picking three, two, and one that is the last with room in the box."""
	game.poke('wKeyItems', ITEMS['APRICORN_BOX'], 0)
	game.poke('wApricorns', 0, 0, 0, 0, 0, 0, 98)
	bank, start = game.sym['GetFruitTreeCount']
	code = game.boy.memory[bank, start:start + 5]  # ld a, 3 / call RandomRange
	if code[:3] != [0x3e, 3, 0xcd]:
		raise Failure('GetFruitTreeCount has changed')
	for x, count in (29, 3), (28, 2), (27, 3):
		game.go('ROUTE_42', x, 17)
		game.press('up', after=30)
		if count == 2:  # once is enough, as the game's clock runs on a lot each time
			before = game.map_looks()
		game.boy.memory[bank, start:start + 5] = [0x3e, count - 1, 0, 0, 0]
		game.press('a')
		game.mash(lambda: not game.box, what='the message to close')
		game.boy.memory[bank, start:start + 5] = code
		game.tick(30)
		if count == 2:
			game.same_map(before, 'the tree')
	game.go('PLAYERS_HOUSE_2F', *game.home)
	return [text for name, count, some in (('Yellow', 'three', 's'), ('Green', 'two', 's'), ('Pink', 'a', '')) for text in (
		f"Hey! It's {name} Apricorn!", f'Obtained {count}', f' {name} Apricorn{some}!', f'put the {name} Apricorn{some} in the Apricorn Box.')]


def reset_clock(game):
	"""The day and time have to be set again after the clock has been off for too long."""
	game.press('start', after=60)
	game.choose('Save')
	game.mash('saved the game.', what='saving')
	game.tick(30)
	game.mash(lambda: not game.box, what='the box to close')
	bank, flags = game.sym['sRTCStatusFlags']
	game.boy.hook_register(*game.sym['CheckRTCStatus'], lambda _: game.boy.memory.__setitem__((bank, flags), 0x80), None)
	try:
		game.reset()
		game.check_rows(['Continue', 'Music Player', 'Time not set'])
		game.press('a', after=150)
		game.check_rows(['Player', 'Badges', r'Time +\?\?\?'])
		game.press('a', after=60)
		game.mash('Cancel:', what='the time')
		game.tick(60)
		game.check_rows([r'day +\d+:\d\d [AP]M'])
		for _ in range(8):
			game.press('up', after=20)
		game.press('right', after=20)
		game.press('down', after=30)
		game.check_rows([r'day +\d+:\d\d [AP]M'])
		game.press('b', after=90)
		game.check_rows(['Continue', 'Music Player', 'Time not set'])
		game.press('a', after=150)
		game.press('a', after=60)
		game.mash('Cancel:', what='the time')
		game.tick(60)
		game.press('a')
		game.mash(lambda: game.cursor_at('Yes'), what='the question')
		game.press('a', after=60)
	finally:
		game.boy.hook_deregister(*game.sym['CheckRTCStatus'])
		game.boy.memory[bank, flags] = 0
	game.mash(game.on_map, what='the map')
	game.tick(200)
	return 'Please reset the time. Set with the Control Pad. Confirm: A Button Cancel: B Button Is this OK?',


def clock(game):
	"""Setting the day, then the time as in the introduction."""
	game.script('opentext', game.special('Special_SetDayOfWeek'), 'closetext')
	game.wait('What day is it?')
	days = ['Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday']
	game.tick(30)
	for day in days:
		game.check_rows([day])
		game.press('up', after=30)
	for _ in range(4):
		game.press('down', after=30)
	game.press('a', after=30)
	game.mash(lambda: game.cursor_at('Yes'), what='the question')
	game.press('a')
	game.wait(game.ended)
	game.tick(30)
	game.script(('callasm', game.sym['InitClock']), 'reloadmap')
	game.mash('What time is it?')
	game.tick(60)
	game.check_rows(["Day +10 o'clock"])
	for shown in "Day +9 o'clock", "Morning +8 o'clock":
		game.press('down', after=30)
		game.check_rows([shown])
	for _ in range(12):
		game.press('up', after=30)
	game.check_rows(["Evening +8 o'clock"])
	game.press('a', after=60)
	game.wait('How many minutes?')
	game.tick(30)
	game.check_rows(['0 min.'])
	game.press('down', after=30)
	game.check_rows(['59 min.'])
	game.press('a')
	game.mash(lambda: game.cursor_at('Yes'), what='the question')
	game.press('a')
	game.mash(game.ended, what='the map')
	return 'Wednesday, is it?', 'How many minutes?'


def card(game):
	"""The pages of the trainer card."""
	game.poke('wPlayerName', *encode('WwMmWwM@'))
	game.poke('wStatusFlags', game.get('wStatusFlags') | 1)
	game.poke('wBattlePoints', 0x04, 0xd2)
	game.press('start', after=60)
	game.on_card = True
	game.choose('WwMmWwM')
	game.tick(120)
	top = ['Name/ *WwMmWwM', r'№\. *\d{5}', 'Money +¥']
	bottom = [r'Digivice +\d', r'Play Time +\d+[: ]\d\d', 'Battle Pts +1234', 'Badges *▶']
	game.check_rows(top + bottom)
	for page in range(2):
		game.press('right', after=120)
		game.check_rows(top)
	game.press('left', after=120)
	game.press('b', after=120)
	game.poke('wStatusFlags', game.get('wStatusFlags') & ~1)
	game.poke('wBattlePoints', 0, 0)
	game.choose('WwMmWwM')
	game.tick(120)
	game.check_rows(top + bottom[1:2] + bottom[3:])
	game.press('b', after=120)
	game.on_card = False
	game.leave()
	return ()


# Every option, and its values in the order that Right goes through them
OPTIONS = (('Text Speed', ('Slow', 'Medium', 'Fast', 'Instant')), ('Text Autoscroll', ('None', 'Start', 'B', 'A or B')),
	('Frame', ()), ('Typeface', ('Normal', 'Narrow', 'Bold', 'Italic', 'Serif', 'Chicago', 'MICR', 'Unown')),
	('Keyboard', ('ABCDEF', 'QWERTY')), ('Sound', ('Mono', 'Stereo')), ('Battle Effects', ('Off', 'On')),
	('Battle Style', ('Set', 'Switch', 'Predict')), ('Nicknames', ('Ask', 'Always', 'Never')),
	('Running Shoes', ('Off', 'On')), ('Turning Speed', ('Slow', 'Fast')), ('Clock Format', ('12-hour', '24-hour')),
	('Digivice Units', ('Imperial', 'Metric')))
INITIAL_OPTIONS = (('Natures', ('No', 'Yes')), ('Abilities', ('No', 'Yes')), ('Physical/Special split', ('No', 'Yes')),
	('EV gain', ('No', 'All', '510')), ('Experience gain', ('Old', 'New', 'No')), ('Affection bonus', ('No', 'Yes')),
	('Real-time clock', ('No', 'Yes')), ('Perfect stats', ('No', 'Yes')), ('Traded Digimon obey', ('No', 'Yes')),
	('Digivolve in battle', ('No', 'Yes')), ('Color variation', ('No', 'Yes')))


class OptionsMenu:
	"""Goes through an options menu, and knows what it should look like."""

	def __init__(self, game, options, values, value_x):
		self.game, self.options, self.now, self.x = game, options, [*values], value_x
		self.scroll, self.cursor = 0, 0
		self.frames = sum(bool(re.fullmatch(r'FRAME_\d+', name)) for name in FLAGS)

	def values(self, option):
		return self.options[option][1] or [f'{i + 1}' for i in range(self.frames)]

	def regular(self, option):
		name, value = self.options[option][0], self.values(option)[self.now[option]]
		return name in ('Frame', 'Typeface') or value == '510'

	def check(self, label):
		"""The whole page, with nothing else between its names and values."""
		game = self.game
		game.snap(label)
		rest = game.boy.screen.ndarray[:96, 8:152, 1] < 100
		def error(text):
			game.record.error('options', f'{label}: {text}', game.boy.screen.image)
		def clear(row, col, width):
			rest[row * 8:row * 8 + 8, (col - 1) * 8:(col - 1 + width) * 8] = False
		for i in range(5):
			option, top = self.scroll + i, (1 + 2 * i) * 8
			name = self.options[option][0] if option < len(self.options) else 'Done'
			width = self.x - 3
			found = read_at(game, top, 16, width * 8)
			if found != name:
				error(f'{found!r} instead of {name!r}')
			clear(1 + 2 * i, 2, width)
			if option < len(self.options):
				value = self.values(option)[self.now[option]]
				width = len(value) if self.regular(option) else 19 - self.x
				if self.regular(option):
					line = numpy.packbits(game.boy.screen.ndarray[top:top + 8, self.x * 8:(self.x + width) * 8, 1] < 100, axis=0, bitorder='little').tobytes()
					fits = line == b''.join(game.fonts.glyphs[code - 0x80] for code in encode(value))
				else:
					found = read_at(game, top, self.x * 8, width * 8)
					fits = found == value
				if not fits:
					error(f'the value of {name} is not {value!r}' + ('' if self.regular(option) else f' but {found!r}'))
				clear(1 + 2 * i, self.x, width)
		if [i for i in range(5) if rest[8 + 16 * i:16 + 16 * i, :8].any()] != [self.cursor]:
			error('the cursor is somewhere else')
		clear(1 + 2 * self.cursor, 1, 1)
		if rest[:8, 136:].any() != (self.scroll > 0) or rest[88:, 136:].any() != (self.scroll + 5 <= len(self.options)):
			error('the wrong arrows')
		rest[:8, 136:] = rest[88:, 136:] = False
		if rest.any():
			error('there is something else')
		colours = game.boy.screen.ndarray[:96, 16:152, :3].reshape(-1, 3)
		if len(numpy.unique(colours, axis=0)) > 2 or colours.max(axis=0).min() < WHITE:
			error('other colours')

	def press(self, button, label, between=lambda frame: False):
		"""Every frame has to show the list as it was or as it will be, apart from the cursor and arrows."""
		game, seen = self.game, []
		def look():
			pixels = game.boy.screen.ndarray[:96, :, :3].copy()
			pixels[:, 8:16] = pixels[:8] = pixels[88:] = 0
			return pixels
		old = look()
		game.hit(button)
		for _ in range(24):
			game.tick()
			seen.append((look(), game.boy.screen.image.copy()))
		new = seen[-1][0]
		for now, image in seen:
			if (now != old).any() and (now != new).any() and not between(now == new):
				game.record.error('half-drawn options', label, image)
		return (old != new).any()

	def down(self):
		if self.cursor < 4:
			self.cursor += 1
		else:
			self.scroll += 1
		option = self.scroll + self.cursor
		name = self.options[option][0] if option < len(self.options) else 'Done'
		self.press('down', f'on the way to {name}')
		self.check(name)

	def up(self):
		if self.cursor:
			self.cursor -= 1
		else:
			self.scroll -= 1
		self.press('up', 'on the way up')
		self.check('up')

	def change(self, button, after=lambda value: None):
		"""Go to the next value, which may only change what is in its own place."""
		option = self.scroll + self.cursor
		name, values = self.options[option][0], self.values(option)
		self.now[option] = (self.now[option] + (1 if button == 'right' else -1)) % len(values)
		value = values[self.now[option]]
		own = numpy.zeros((96, 160), bool)
		for i in range(5):
			if self.scroll + i == option or name == 'Typeface' and self.scroll + i < len(self.options) and self.regular(self.scroll + i):
				own[8 + 16 * i:16 + 16 * i, self.x * 8:] = True
		# The font is loaded right after its name has been printed.
		self.press(button, f'{name}: {value}', lambda same: name == 'Typeface' and same.all(axis=2)[~own].all())
		after(value)
		self.check(f'{name}: {value}')

	def change_all(self, after=lambda value: None):
		for button in 'right', 'left':
			for _ in self.values(self.scroll + self.cursor):
				self.change(button, after)


def main_options(game):
	"""The options menu as it should be with the options of now."""
	first, second, third = (game.get(name) for name in ('wOptions1', 'wOptions2', 'wOptions3'))
	bit = lambda options, name: options >> FLAGS[name] & 1
	either = lambda options, one, two: 1 if bit(options, one) else 2 if bit(options, two) else 0
	return OptionsMenu(game, OPTIONS, [first & 3, (first & 12) >> 2,
		game.get('wTextboxFrame'), second & 7, bit(third, 'QWERTY_KEYBOARD_F'), bit(first, 'STEREO'),
		bit(first, 'BATTLE_EFFECTS'), either(second, 'BATTLE_SWITCH', 'BATTLE_PREDICT'),
		either(third, 'NICKNAMES_ALWAYS', 'NICKNAMES_NEVER'), bit(second, 'RUNNING_SHOES'),
		bit(first, 'TURNING_SPEED'), bit(second, 'CLOCK_FORMAT'), bit(second, 'POKEDEX_UNITS')], 12)


def options(game):
	"""Every option with every value, in both directions, while the style of the font and the frame change."""
	names = 'wOptions1', 'wOptions2', 'wOptions3', 'wTextboxFrame'
	game.press('start', after=60)
	game.choose('Options')
	game.tick(90)
	before = [game.get(name) for name in names]
	menu = main_options(game)
	menu.check('Options')
	style = frame = 0

	def load(value):
		"""Read the screen in the font and frame that should be there by now."""
		nonlocal style, frame
		name = OPTIONS[menu.scroll + menu.cursor][0]
		style, frame = menu.now[3] if name == 'Typeface' else style, menu.now[2] if name == 'Frame' else frame
		game.fonts = Fonts(game, OPTIONS[3][1][style], frame)
		pixels = game.boy.screen.ndarray[96:104, :8, 1] < 100
		if numpy.packbits(pixels, axis=0, bitorder='little').tobytes() != game.fonts.glyphs[CODES['┌'] - 0x80]:
			game.record.error('options', f'another frame than {frame + 1}', game.boy.screen.image)

	try:
		for option, (name, _) in enumerate(OPTIONS):
			menu.change_all(load if name in ('Frame', 'Typeface') else lambda value: None)
			if name == 'Text Speed':  # its description shows the speed
				game.press('a', after=90)
				menu.check('description')
			menu.down()
		if [game.get(name) for name in names] != before:
			game.record.error('options', 'they are not the same after all changes', game.boy.screen.image)
		# Names and values stay with each other on the way back, when some have changed.
		for _ in range(6):
			menu.up()
			menu.change('right')
		for _ in range(6):
			menu.up()
		for _ in range(6):
			menu.down()
			menu.change('left') if 7 <= menu.scroll + menu.cursor < 13 else None
	finally:
		game.fonts = Fonts(game)
	for name, value in zip(names, before):
		game.set(name, value)
	game.press('b', after=90)
	game.leave()
	return ('How fast text is displayed.', 'The font used for ordinary text.', 'Digivice height and weight units:',
		'Save options and exit the menu.')


def initial_options(game):
	"""The options of a new game, which come before anything else."""
	game.reset()
	game.choose('New Game')
	game.mash('Natures raise one stat', what='the options')
	game.tick(60)
	first, second = game.get('wInitialOptions'), game.get('wInitialOptions2')
	bit = lambda options, name: options >> FLAGS[name] & 1
	evs = second & 3
	menu = OptionsMenu(game, INITIAL_OPTIONS, [bit(first, 'NATURES_OPT'), bit(first, 'ABILITIES_OPT'), bit(first, 'PSS_OPT'),
		evs, 2 if bit(second, 'NO_EXP_OPT') else bit(first, 'SCALED_EXP_OPT'), bit(first, 'AFFECTION_OPT'),
		bit(second, 'RTC_OPT'), bit(first, 'PERFECT_IVS_OPT'), bit(first, 'TRADED_AS_OT_OPT'),
		bit(second, 'EVOLVE_IN_BATTLE_OPT'), bit(first, 'COLOR_VARY_OPT')], 15)
	menu.check('New Game')
	for option in range(len(INITIAL_OPTIONS)):
		menu.change_all()
		menu.down()
	if (game.get('wInitialOptions') ^ first | game.get('wInitialOptions2') ^ second) & ~(1 << FLAGS['RESET_INIT_OPTS']):
		game.record.error('options', 'they are not the same after all changes', game.boy.screen.image)
	for _ in range(11):
		menu.up()
		menu.change('right')
	game.press('start')
	game.mash('What time is it?', what='the clock')
	game.load()
	return ('Please choose how you want to play Polished Crystal.', 'Experience gain', 'independently of type.')[:1]


def naming(game):
	"""The questions above the letters, and a Digimon with the longest name that is planned."""
	for special, prompt in ('SpecialNameRival', "Rival's name?"), ('SpecialTrendyPhrase', "What's trendy?"):
		game.script('opentext', game.special(special), 'closetext')
		game.tick(150)
		game.check_rows([prompt])
		game.press('a', after=30)
		game.check_rows([prompt])
		game.press('start', after=40)
		game.press('a')
		game.wait(game.ended, what='the map')
		game.tick(60)
	game.names['Nyokomon'] = 'HerculesKabuterimon'
	game.add('NYOKOMON', 1, Happiness=0)
	game.poke('wPartyMon1IsEgg', game.get('wPartyMon1IsEgg') | 0x40)
	game.script(('callasm', game.sym['OverworldHatchEgg']))
	game.mash('nickname')
	game.mash(lambda: game.cursor_at('Yes'), what='the question')
	game.press('a', after=150)
	game.check_rows([game.names['Nyokomon'], '/'])
	game.press('start', after=40)
	game.press('a')
	game.wait(game.ended, 900, 'the map')
	return 'nickname',


def long_party(game):
	"""Names as long as they will be, and the HP and labels beside them."""
	def check(**hp):
		"""Look for the names and HP of the numbered Digimon."""
		rows = game.screen_text()
		for number, wanted in hp.items():
			name = game.names[number[1:]]
			if not any(re.search(rf'{name} .*{wanted}$', re.sub("(?<=/) +", "", row)) for row in rows):
				game.record.error('missing name', f'{name} {wanted} in {rows}', game.boy.screen.image)
	if 'PlacePartyLabel' not in game.sym:
		return ()
	for number, (species, name) in enumerate((('KIMERAMON', 'HerculesKabuterimon'), ('NYOKOMON', 'Moon=Millenniummon'),
			('KIMERAMON', 'ShogunGekomon'), ('NYOKOMON', 'Imperialdramon FM'), ('KIMERAMON', 'W' * 16), ('NYOKOMON', 'Tanemon'))):
		game.add(species, 100 if number < 4 else 12 + number)
		game.poke(f'wPartyMon{number + 1}Nickname', *encode(str(number) + '@'))
		game.names[str(number)] = name
	for number, hp in (1, (0, 9)), (3, (0, 88)), (6, (0, 0)):
		game.poke(f'wPartyMon{number}HP', *hp)
	game.poke('wTMsHMs', *[0xff] * 9)
	game.fill('Medicine', ('HYPER_POTION', 5))
	game.press('start', after=60)
	game.choose('Digimon')
	game.tick(90)
	check(_0=r' 9/\d{3}', _1=r'(\d{3})/\1', _2=r' 88/\d{3}', _3=r'(\d{3})/\1', _5=r'0/\d\d')
	game.press('a', after=30)
	game.choose('Switch')
	game.tick(30)
	game.snap('switch')
	game.press('down', 'down')
	game.press('a', after=90)
	game.snap('switched')
	if 'ShogunGekomon' not in game.screen_text()[1]:
		game.record.error('missing name', 'after switching', game.boy.screen.image)
	check(_0=r' 9/\d{3}', _1=r'(\d{3})/\1', _2=r' 88/\d{3}', _3=r'(\d{3})/\1', _5=r'0/\d\d')
	game.press('b', after=90)
	game.choose('Bag')
	game.tick(90)
	game.press('right', after=60)
	game.use('Hyper Potion', 'HerculesKabuterimon')
	game.mash('recovered')
	check(_0=r'129/\d{3}', _1=r'(\d{3})/\1')
	game.back('Hyper Potion')
	for _ in range(2):
		game.press('right', after=60)
	game.press('a', after=30)
	game.choose('Use')
	game.mash(lambda: game.cursor_at('Yes'), what='the question')
	game.press('a', after=120)
	game.snap('labels')
	if not any(label in ' '.join(game.screen_text()) for label in ('Able', 'Not able')):
		game.record.error('missing name', 'Able', game.boy.screen.image)
	game.press('b', after=90)
	game.leave()
	game.tick(60)

	# The same in a battle
	game.fight('NYOKOMON', 5, ['GROWL'])
	game.battle_menu('Digimon')
	game.tick(90)
	check(_0=r'129/\d{3}', _1=r'(\d{3})/\1', _2=r' 88/\d{3}')
	game.press('down', after=20)
	game.press('a', after=30)
	game.snap('battle')
	game.press('b', after=30)
	game.press('b', after=90)
	game.battle_menu('Bag')
	game.tick(90)
	if not game.cursor_at('Hyper Potion'):
		game.press('right', after=60)
	game.use('Hyper Potion', 'ShogunGekomon')
	game.mash('recovered')
	game.battle_menu('Run')
	game.mash(game.ended)
	return 'Choose a Digimon.', 'Move to where?', 'Teach which Digimon?', 'Use on which Digimon?'


def summary(game):
	"""Descriptions beside the pictures with the most tiles, which keep moving."""
	# The first byte of the personality picks the ability, which is random otherwise.
	vital_spirit, water_absorb = 'Prevents it from falling asleep.', 'Restores HP if hit by Water|moves.'
	leftovers = 'Restores HP during battle.|(Hold)'
	for species, ability in ('MAGMORTAR', 3), ('CLODSIRE', 2):
		game.add(species, 50, ['TACKLE', 'BITE'], Item=ITEMS['LEFTOVERS'], Personality=ability << 5)
	game.press('start', after=60)
	game.choose('Digimon')
	game.tick(90)
	game.press('a', after=40)
	game.choose('Summary')
	game.tick(60)
	for button, description in (('right', vital_spirit), ('down', water_absorb), ('up', vital_spirit),
			('right', leftovers), ('down', leftovers), ('up', leftovers), ('left', vital_spirit)):
		game.press(button, after=100)
		game.snap(button)
		# The second line is drawn 12 pixels below the first.
		if '|'.join(filter(None, map(game.narrow_line, (15 * 8, 15 * 8 + 12)))) != description:
			game.record.error('missing name', description, game.boy.screen.image)
	for _ in range(3):
		game.press('b', after=90)
	game.leave()
	return ()


LONG_MOVE, LONG_ITEM, LONG_SPECIES = 'Transcendent Sword', 'Digimental of Friendship', 'HerculesKabuterimon'
# The parts of the summary screen without its frame: the one on the right, and the one below
PANELS = (slice(16, 91), slice(67, 159)), (slice(104, 142), slice(2, 158))
STATS = (16, 64, 24, 'HP'), (36, 64, 40, 'Attack'), (48, 64, 40, 'Defense'), (60, 64, 40, 'Sp.Atk'), (72, 64, 40, 'Sp.Def'), (84, 64, 40, 'Speed')


def read_at(game, top, left, width, regular=False):
	"""Text anywhere on the screen, or None if it can't be read."""
	pixels = game.boy.screen.ndarray[top:top + 8, left:left + width, 1] < 100
	line = numpy.packbits(pixels, axis=0, bitorder='little').tobytes()
	codes = game.fonts.read_fixed(line) if regular else game.fonts.read_narrow(line) if any(line) else []
	return None if codes is None else game.fonts.string(codes, False).strip()


def check_page(game, label, *wanted):
	"""Each text is given as its top, left and width, what it says, and True if it is in the regular font."""
	game.snap(label)
	for top, left, width, text, *regular in wanted:
		found = read_at(game, top, left, width, *regular)
		if found != text:
			game.record.error('wrong text', f'{label}: {found!r} instead of {text!r} at {left}, {top}', game.boy.screen.image)


def turn_page(game, button, label, *wanted):
	"""Every frame has to show each panel as it was, as it will be, or without anything in it."""
	def panels():
		return [game.boy.screen.ndarray[panel][:, :, :3].copy() for panel in PANELS]
	old, seen = panels(), []
	game.hit(button)
	for _ in range(60):
		game.tick()
		now = panels()
		if not seen or any((a != b).any() for a, b in zip(seen[-1][0], now)):
			seen.append((now, game.boy.screen.image.copy()))
	game.tick(40)
	check_page(game, label, *wanted)
	new = panels()
	for frame, image in seen:
		for name, was, now, will in zip(('side', 'bottom'), old, frame, new):
			if (now != was).any() and (now != will).any() and now[:, :, 1].min() < 100:
				game.record.error('half-drawn screen', f'the {name} panel, before {label}', image)


def signature_moves(game):
	"""Moves have another name for some Digimon, which changes as they evolve. TMs and others keep the regular one."""
	game.add('GREYMON', 40, ['SCRATCH', 'FIRE_PUNCH'])
	game.add('GABUMON', 27, ['SCRATCH', 'ICY_WIND'])
	game.add('GROWLMON', 40, ['SCRATCH', 'FIRE_PUNCH'])
	game.add('GREYMON', 40, ['SCRATCH'])
	# Fewer than four moves are learned without questions, so the names come up in the messages.
	game.fill('Medicine', ('RARE_CANDY', 5))
	game.script('opentext', ('setval', MOVES['FIRE_PUNCH']), game.special('Special_MoveTutor'), 'closetext')
	game.wait(lambda: game.cursor_at('Greymon'), what='the party')
	game.tick(30)
	game.press('a')
	game.mash('knows Nova Blast.')
	game.mash(lambda: game.cursor_at('Greymon'), what='the party again')
	game.tick(30)
	game.press('down', 'down', after=20)
	game.press('a')
	game.mash('knows Fire Punch.')
	game.mash(lambda: game.cursor_at('Growlmon'), what='the party again')
	game.tick(30)
	game.press('down', after=20)
	game.press('a')
	game.mash('learned Nova Blast!')
	game.mash(game.ended)
	game.tick(60)

	game.press('start', after=60)
	game.choose('Bag')
	game.tick(90)
	for _ in range(8):
		if any('Rare Candy' in row for row in game.screen_text()):
			break
		game.press('right', after=60)
	game.use('Rare Candy', 'Gabumon')
	game.mash('Garurumon!')
	game.back('Rare Candy')
	game.leave()
	game.script('opentext', game.special('MoveDeletion'), 'waitbutton', 'closetext')
	game.mash(lambda: game.cursor_at('Garurumon'), what='the party')
	game.tick(30)
	game.choose('Garurumon')
	game.mash('should it forget')
	game.wait(lambda: game.cursor_at('Scratch') or game.press('a', after=60), what='the moves to delete')
	game.tick(30)
	game.snap('to delete')
	game.choose('Howling Blaster')
	game.wait(lambda: game.cursor_at('Yes'), what='the question')
	game.press('b')
	game.mash(game.ended)
	game.tick(60)

	game.press('start', after=60)
	game.choose('Digimon')
	game.tick(60)
	game.choose('Garurumon')
	game.choose('Summary')
	game.tick(300)
	game.press('right', after=60)
	game.press('right', after=60)
	game.snap('summary')
	if read_at(game, 36, 64, 96) != 'Howling Blaster':
		game.record.error('wrong text', 'Howling Blaster is not on the summary screen', game.boy.screen.image)
	game.press('b', after=150)
	game.leave()

	game.no_side_effects()
	game.fight('MTLGARURMN', 40, ['ICE_BEAM'])
	game.poke('wEnemyMonHP', 0, 1)
	game.attack('Nova Blast')
	game.mash('Greymon used Nova Blast!')
	game.mash(game.on_map, what='the map')
	return 'make it forget Howling Blaster?', 'used Freezing Breath!', 'Greymon used Nova Blast!'


def summary_pages(game):
	"""Every text on every page, with the longest names, and every frame while the page changes."""
	vital_spirit, water_absorb = ('Prevents it from falling asleep.',), ('Restores HP if hit by Water', 'moves.')
	leftovers, no_item = ('Restores HP during battle.', '(Hold)'), ('', '')
	for name in 'Cut', 'Bite':
		game.names[name] = LONG_MOVE
	game.names.update({'Leftovers': LONG_ITEM, 'Magmortar': LONG_SPECIES})
	w, morning, night = 'W' * 10, 1 << 5, 3 << 5
	# The best of the values that differ here, and its remainder, pick the character.
	game.add('MAGMORTAR', 50, ['CUT', 'HEADBUTT', 'BITE', 'SURF'], Item=ITEMS['LEFTOVERS'], Personality=3 << 5, PP=(1, 2, 3, 4),
		DVs=(0xf0, 0, 0), CaughtData=(morning | 1, 0xff, read_constants('constants/landmark_constants.asm')['CELADON_UNIVERSITY']), ID=(0x30, 0x39))
	game.poke('wPartyMon1Nickname', *encode(w + '@'))
	game.poke('wPartyMon1OT', *encode(w[:7] + '@'))
	game.add('CLODSIRE', 100, ['TACKLE'], Personality=2 << 5, PP=5, DVs=(0, 0, 0xf0), CaughtData=(night | 1, 98, 1))
	game.poke('wPartyMon2Nickname', *encode('Nick@'))
	game.add('NYOKOMON', 1, Happiness=3)
	game.poke('wPartyMon3IsEgg', game.get('wPartyMon3IsEgg') | 0x40)

	pink = ((16, 64, 16, 'No.'), (32, 64, 96, w), (44, 64, 96, f'/{LONG_SPECIES}'), (72, 64, 96, f'OT/ {w[:7]}'), (84, 64, 40, 'ID No.'),
		(84, 104, 40, '12345', True), (104, 8, 56, 'Exp. Points'), (120, 8, 56, 'Level Up'))
	pink_2 = ((16, 64, 16, 'No.'), (32, 64, 96, 'Nick'), (44, 64, 96, '/Clodsire'), (84, 64, 40, 'ID No.'), (104, 8, 56, 'Exp. Points'))
	ability = lambda name, lines: [(104, 8, 120, name)] + [(top, 8, 144, line) for top, line in zip((120, 132), lines)]
	blue, blue_2 = (*STATS, *ability('Vital Spirit', vital_spirit)), (*STATS, *ability('Water Absorb', water_absorb))
	def moves(*names):
		return [(16 + 20 * i, 64, 96, name) for i, (name, _) in enumerate(names)] + [
			(24 + 20 * i, 120, 16, f'{pp:2}'.strip(), True) for i, (_, pp) in enumerate(names) if pp]
	first = (LONG_MOVE, 1), ('Headbutt', 2), (LONG_MOVE, 3), ('Surf', 4)
	green = (*moves(*first), *ability(LONG_ITEM, leftovers))
	green_2 = (*moves(('Tackle', 5), ('-', 0), ('-', 0), ('-', 0)), *ability('No held item', no_item))
	orange = ((16, 64, 88, 'Nature/'), (28, 72, 88, 'Hardy'), (48, 64, 88, 'Character/'), (60, 72, 88, 'Takes plenty of'), (72, 72, 88, 'siestas'),
		(112, 8, 144, 'Morning from a Digi-egg'), (132, 8, 144, 'Celadon University'))
	orange_2 = ((28, 72, 88, 'Hardy'), (60, 72, 88, 'Mischievous'), (72, 72, 88, ''), (112, 8, 40, 'Night at'), (112, 56, 16, '98', True),
		(132, 8, 144, 'New Bark Town'))
	egg = ((16, 64, 96, 'No. ???'), (32, 64, 96, 'Digi-egg'), (72, 64, 96, 'OT/ ?????'), (84, 64, 96, 'ID No. ?????'),
		(104, 8, 144, "It's making sounds inside."), (116, 8, 144, "It's going to hatch soon!"))

	game.press('start', after=60)
	game.choose('Digimon')
	game.tick(90)
	party = game.screen_text()
	font = bytes(game.boy.memory[0, 0x8800:0x9000])
	game.press('a', after=40)
	game.choose('Summary')
	game.tick(300)  # until the picture stops moving, which can take turns with the page
	check_page(game, 'pink', *pink)
	for button, label, wanted in (('right', 'blue', blue), ('right', 'green', green), ('right', 'orange', orange), ('right', 'pink again', pink),
			('down', 'pink 2', pink_2), ('right', 'blue 2', blue_2), ('right', 'green 2', green_2), ('right', 'orange 2', orange_2),
			('up', 'orange 1', orange), ('left', 'green 1', green), ('down', 'green 2', green_2), ('left', 'blue 2', blue_2), ('up', 'blue 1', blue),
			('left', 'pink 1', pink), ('down', 'pink 2', pink_2), ('down', 'egg', egg), ('up', 'pink after the egg', pink_2), ('up', 'pink', pink)):
		turn_page(game, button, label, *wanted)

	# The details of each move, and moving one
	game.press('right', after=60)
	game.press('right', after=60)
	turn_page(game, 'a', 'details', *moves(*first), (120, 8, 144, 'Cuts using claws, scythes, etc.'))
	turn_page(game, 'down', 'details 2', *moves(*first))
	game.press('a', after=30)
	turn_page(game, 'down', 'details 3', *moves(*first))
	turn_page(game, 'down', 'details 4', *moves(*first))
	swapped = (LONG_MOVE, 1), ('Surf', 4), (LONG_MOVE, 3), ('Headbutt', 2)
	turn_page(game, 'a', 'swapped', *moves(*swapped))
	turn_page(game, 'b', 'item again', *moves(*swapped), *ability(LONG_ITEM, leftovers))
	game.press('b', after=150)
	if game.screen_text() != party:
		game.record.error('missing', f'the party is not the same: {game.screen_text()}', game.boy.screen.image)
	if bytes(game.boy.memory[0, 0x8800:0x9000]) != font:
		game.record.error('missing', 'the regular font has not come back', game.boy.screen.image)
	game.leave()
	return ()


def summary_elsewhere(game):
	"""The summary during a battle and from Bill's PC, which both have to look the same after it."""
	game.add('MAGMORTAR', 50, ['CUT', 'HEADBUTT', 'BITE', 'SURF'], Personality=3 << 5)
	game.add('CLODSIRE', 50, ['TACKLE'], Personality=2 << 5)
	def visit(before, what):
		game.choose('Summary')
		game.tick(300)
		check_page(game, what, (32, 64, 96, 'Magmortar'), (104, 8, 56, 'Exp. Points'))
		turn_page(game, 'right', f'{what}, blue', *STATS, (104, 8, 120, 'Vital Spirit'))
		turn_page(game, 'right', f'{what}, green', (16, 64, 96, 'Cut'), (76, 64, 96, 'Surf'), (104, 8, 120, 'No held item'))
		turn_page(game, 'down', f'{what}, next', (16, 64, 96, 'Tackle'), (36, 64, 96, '-'))
		turn_page(game, 'up', f'{what}, back', (16, 64, 96, 'Cut'), (76, 64, 96, 'Surf'))
		game.press('b', after=150)
		if game.screen_text()[:BOX_TOP] != before:
			game.record.error('missing', f'{what} is not the same: {game.screen_text()} after {before}', game.boy.screen.image)
	game.fight('NYOKOMON', 5, ['GROWL'])
	game.battle_menu('Bag')  # which comes back to the same text as later
	game.tick(90)
	game.press('b', after=90)
	battle = game.screen_text()[:4]
	game.battle_menu('Digimon')
	game.tick(90)
	party = game.screen_text()[:BOX_TOP]
	game.press('a', after=40)
	visit(party, 'the party in battle')
	game.press('b', after=120)
	game.snap('battle')
	if game.screen_text()[:4] != battle:
		game.record.error('missing', f'the battle is not the same: {game.screen_text()}', game.boy.screen.image)
	game.battle_menu('Run')
	game.mash(game.ended)
	game.tick(60)

	game.script('opentext', ('callasm', game.sym['PokemonCenterPC']), 'closetext')
	game.mash(lambda: game.cursor_at('Bill'), what='the list of PCs')
	game.press('a', after=60)
	game.on_pc = True
	game.mash(lambda: not game.box, what="Bill's PC")
	game.tick(200)
	game.press('down', 'left', 'down', 'right', after=60)
	game.tick(120)
	pc = game.screen_text()[:BOX_TOP]
	game.press('a', after=60)
	visit(pc, "Bill's PC")
	for _ in range(6):
		if game.ended():
			break
		game.press('b', after=90)
		if game.cursor_at('Yes'):
			game.press('down', after=10)
			game.press('a', after=90)
	game.wait(game.ended, what='the map')
	game.on_pc = False
	return 'Choose a Digimon.',


def check_moves(game, label, name, *wanted):
	"""The moves that are listed, each with its PP beside it, below one heading."""
	rows, pixels = game.screen_text(), game.boy.screen.ndarray[:, :, 1] < 100
	game.snap(label)
	if name not in rows[1]:
		game.record.error('missing name', f'{label}: {name} in {rows[1]!r}', game.boy.screen.image)
	if read_at(game, 16, 128, 16) != 'PP' or sum(row.count('PP') for row in rows) != 1:
		game.record.error('wrong text', f'{label}: not one heading in {rows}', game.boy.screen.image)
	for i, (move, pp) in enumerate(wanted):
		top = 24 + 16 * i
		found = read_at(game, top, 16, 88), read_at(game, top, 112, 40, True)
		if found != (move, pp.strip()):
			game.record.error('wrong text', f'{label}: {found} instead of {move} {pp}', game.boy.screen.image)
		if pp != '--' and pixels[top:top + 8, 112:120].any() != pp[0].isdigit():
			game.record.error('wrong text', f'{label}: the PP of {move} is not in line', game.boy.screen.image)
		if pixels[top:top + 8, 104:112].any():
			game.record.error('wrong text', f'{label}: no gap between {move} and its PP', game.boy.screen.image)
		if i < 3 and pixels[top + 8:top + 16, 16:152].any():
			game.record.error('wrong text', f'{label}: something is below {move}', game.boy.screen.image)


def move_screens(game):
	"""Picking a move to learn again, to forget for another one, and to delete."""
	for name in 'Cut', 'Leer', 'Dragon Rage':
		game.names[name] = LONG_MOVE
	game.add('KIMERAMON', 40, ['CUT', 'SURF', 'HEADBUTT', 'WATERFALL'], PP=(1, 2, 3, 4))
	game.add('MAGMORTAR', 50, ['CUT', 'BITE'], PP=(1, 2))
	known = (LONG_MOVE, ' 1/30'), ('Surf', ' 2/15'), ('Headbutt', ' 3/15'), ('Waterfall', ' 4/15')
	old = ('Scratch', '35/35'), (LONG_MOVE, '30/30'), (LONG_MOVE, '10/10'), ('Bite', '25/25')
	game.script('opentext', ('setval', 0), game.special('Special_MoveTutor'), 'closetext')
	game.wait(lambda: game.cursor_at('Kimeramon'), what='the party')
	game.tick(30)
	party = game.screen_text()[:BOX_TOP]
	game.press('a')
	game.wait(lambda: game.cursor_at('Scratch'), what='the moves to learn')
	game.tick(20)
	check_moves(game, 'to learn', 'Kimeramon', *old)
	for _ in range(4):
		game.press('down', after=20)
	game.tick(20)
	check_moves(game, 'further down', 'Kimeramon', *old[1:])
	game.press('up', 'up', 'up', 'up', after=20)
	game.tick(20)
	check_moves(game, 'back up', 'Kimeramon', *old)
	game.press('down', after=20)
	game.press('a')
	game.mash(lambda: game.cursor_at('Yes'), what='the question')
	game.press('a')
	game.mash(lambda: game.cursor_at(LONG_MOVE), what='the moves to forget')
	game.tick(30)
	check_moves(game, 'to forget', 'Kimeramon', *known)
	for _ in range(4):
		game.press('down', after=20)
	game.tick(20)
	check_moves(game, 'the new one', 'Kimeramon', *known[1:], (LONG_MOVE, '30/30'))
	game.press('b', after=8)
	game.mash(lambda: game.cursor_at('Yes'), what='the question')
	game.press('a')
	game.mash(lambda: game.cursor_at('Kimeramon') or game.ended(), what='the end')
	game.tick(60)
	if not game.ended():
		if game.screen_text()[:BOX_TOP] != party:
			game.record.error('missing', f'the party is not the same: {game.screen_text()}', game.boy.screen.image)
		game.press('b')
		game.wait(game.ended, what='the map')
	game.tick(60)

	game.script('opentext', game.special('MoveDeletion'), 'waitbutton', 'closetext')
	game.mash(lambda: game.cursor_at('Kimeramon'), what='the party')
	game.tick(30)
	game.choose('Magmortar')
	game.mash(lambda: game.cursor_at(LONG_MOVE), what='the moves to delete')
	game.tick(30)
	check_moves(game, 'to delete', 'Magmortar', (LONG_MOVE, ' 1/30'), ('Bite', ' 2/25'), ('-', '--'), ('-', '--'))
	game.choose('Bite')
	game.mash(lambda: game.cursor_at('Yes'), what='the question')
	game.press('a')
	game.mash(game.ended)
	game.names.clear()
	return 'Which move should be forgotten?', 'make it forget Bite?', 'did not learn Leer.'


def moves(game):
	"""The move list: with long names, other orders, messages and empty rows, and on top of another menu."""
	game.names.update({'Scratch': 'Transcendent Sword', 'Gust': 'Transcendent Sword'})
	game.add('KIMERAMON', 43, ['SCRATCH', 'LEER', 'BITE', 'GUST'])
	game.add('NYOKOMON', 20, ['ABSORB', 'GROWL'])
	game.fill('Medicine', ('ETHER', 5))
	game.fight('KIMERAMON', 5, ['LEER'])
	name = lambda move: game.names.get(move, move) if 'PlaceNarrowMoveList' in game.sym else move
	game.battle_menu('Fight')
	game.tick(30)
	for move in name('Scratch'), 'Leer', 'Bite', name('Gust'), name('Scratch'):
		if not game.cursor_at(move):
			game.record.error('missing name', move, game.boy.screen.image)
		game.press('down', after=10)
	game.press('select', after=20)
	game.press('down', after=10)
	game.press('select', after=20)
	game.snap('swapped')
	game.press('start', after=60)
	game.press('a', after=30)
	game.press('b', after=30)
	game.snap('closed')
	game.battle_menu('Digimon')
	game.tick(60)
	game.choose('Nyokomon')
	game.choose('Switch')
	game.battle_menu('Fight')
	game.tick(30)
	if not game.cursor_at('Absorb'):
		game.record.error('missing name', 'Absorb', game.boy.screen.image)
	game.snap('two moves')
	game.press('b', after=30)
	game.battle_menu('Bag')
	game.tick(60)
	game.press('right', after=60)
	game.use('Ether', 'Kimeramon')
	game.mash(lambda: game.cursor_at(name('Scratch')) or game.cursor_at('Bite') or game.cursor_at('Leer'), what='the move list')
	game.tick(30)
	game.snap('ether')
	game.press('b', after=90)
	game.snap('back')
	game.press('b', after=90)
	game.press('b', after=90)
	game.battle_menu('Fight')
	game.tick(30)
	game.choose('Absorb')
	game.battle_menu('Run')
	game.mash(game.on_map, what='the map')
	return 'Nyokomon used Absorb!', 'of which move?'


def party(game):
	"""Giving and taking an item, and swapping one for another."""
	game.add('KIMERAMON')
	game.add('NYOKOMON', 6)
	game.fill('Items', ('NUGGET', 5), ('LEFTOVERS', 5))
	game.press('start', after=60)
	game.choose('Digimon')
	game.tick(90)
	for item in 'Nugget', 'Leftovers':
		game.choose('Kimeramon')
		game.choose('Item')
		game.choose('Give')
		game.tick(60)
		game.choose(item)
		game.mash(lambda: game.cursor_at('Kimeramon') or game.cursor_at('Yes'), what='the party')
		if game.cursor_at('Yes'):
			game.press('a')
			game.mash(lambda: game.cursor_at('Kimeramon'), what='the party')
	game.choose('Kimeramon')
	game.choose('Item')
	game.choose('Take')
	game.mash(lambda: game.cursor_at('Kimeramon'), what='the party')
	game.leave()
	return 'Made Kimeramon hold Nugget.', 'Took'


def party_hp(game):
	"""HP that change on the party screen: every frame has to show whole numbers, whatever line the screen is drawing."""
	def numbers():
		found = []
		for slot in range(6):
			ink = game.boy.screen.ndarray[16 * slot + 8:16 * slot + 16, 120:160, 1] < 100
			codes = game.fonts.read_narrow(numpy.packbits(ink, axis=0, bitorder='little').tobytes()) if ink.any() else []
			text = '?' if codes is None else ''.join(game.fonts.string(codes).split())
			found.append(tuple(map(int, text.split('/'))) if re.fullmatch(r'\d+/\d+', text) else None)
		return found

	def change(label, frames, *slots):
		"""Press A at several points in time, and read all HP on each frame."""
		state, tries = io.BytesIO(), 6
		game.boy.save_state(state)
		known = copy.deepcopy((game.cells, game.drawing, game.cell_position))
		for wait in range(tries):
			game.load(state)
			game.cells, game.drawing, game.cell_position = copy.deepcopy(known)
			game.tick(wait + 1)
			seen = [(numbers(), None)]
			game.hit('a')
			for _ in range(frames):
				game.tick()
				seen.append((numbers(), game.boy.screen.image.copy()))
			game.snap(f'{label} {wait}')
			old, new = seen[0][0], seen[-1][0]
			if None in old + new or any((old[slot] != new[slot]) != (slot in slots) for slot in range(6)):
				game.record.error('wrong number', f'{label} changes {old} to {new}', game.boy.screen.image)
				continue
			for slot in range(6):
				last, goal = old[slot], new[slot]
				for shown, image in seen:
					now = shown[slot]
					if now is None:
						game.record.error('torn number', f'HP {slot + 1} while they change, {label}', image)
						break
					step = now[0] - last[0], goal[0] - now[0]
					if min(step) < 0 < max(step) or now[1] not in (old[slot][1], goal[1]):
						game.record.error('wrong number', f'HP {slot + 1} go from {last} to {now}, {label}', image)
						break
					last = now
			game.record.count('changes of HP')

	def use(item, slot):
		game.press('start', after=60)
		game.choose('Bag')
		game.tick(90)
		for _ in range(8):
			if any(item in row for row in game.screen_text()):
				break
			game.press('right', after=60)
		game.choose(item)
		game.choose('Use')
		game.tick(60)
		game.press(*['down'] * slot, after=10)

	for i in range(6):
		game.add('KIMERAMON', 40, ['FRESH_SNACK'])
	game.fill('Medicine', ('POTION', 9), ('HYPER_POTION', 9), ('REVIVE', 9), ('RARE_CANDY', 9))
	for item, frames, slot, hp in (('Potion', 80, 0, 1), ('Potion', 80, 2, 1), ('Potion', 80, 5, 1),
			('Hyper Potion', 170, 3, 1), ('Revive', 130, 3, 0), ('Rare Candy', 40, 1, 50), ('Rare Candy', 40, 4, 50)):
		game.poke('wPartyMenuCursor', 1)
		game.poke(f'wPartyMon{slot + 1}HP', 0, hp)
		use(item, slot)
		change(f'{item} for {slot + 1}', frames, slot)
		game.tick(90)
		game.leave()
	game.poke('wPartyMon3HP', 0, 100)
	game.poke('wPartyMon4HP', 0, 1)
	game.poke('wPartyMenuCursor', 1)
	game.press('start', after=60)
	game.choose('Digimon')
	game.tick(90)
	game.press('down', 'down', after=10)
	game.press('a', after=40)
	game.choose('Fresh Snack')
	game.tick(60)
	game.press('down', after=10)
	game.snap('for whom')
	change('Fresh Snack', 160, 2, 3)
	game.tick(60)
	game.press('a', after=90)
	game.leave()
	return 'recovered', 'grew to level 41!'


def wild(game):
	"""Ability pop-ups, stat changes, switching and a catch."""
	game.add('KIMERAMON', 43, ['GROWL', 'TACKLE', 'BITE', 'GUST'], Ability=0x20)
	game.add('NYOKOMON', 20, ['ABSORB', 'GROWL'])
	game.fill('Balls', ('MASTER_BALL', 5))
	game.fight('KIMERAMON', 30, ['LEER', 'GROWL'])
	game.attack('Growl')
	game.battle_menu('Digimon')
	game.tick(60)
	game.choose('Nyokomon')
	game.choose('Switch')
	game.battle_menu('Bag')
	game.tick(60)
	game.snap('bag')
	for _ in range(4):
		if game.cursor_at('Master Ball'):
			break
		game.press('right', after=40)
	game.use('Master Ball')
	game.mash('caught!')
	game.mash(lambda: game.cursor_at('Yes'), what='the nickname')
	game.press('b')
	game.wait(game.ended, 900, 'the map')
	return ('A wild Kimeramon appeared!', 'Go! Kimeramon!', 'Kimeramon used Growl!', "Attack fell!", 'Go! Nyokomon!',
		'was caught!')


def win(game):
	"""Knocking out a wild Digimon, experience, a level and a new move."""
	game.add('KIMERAMON', 43, ['GROWL', 'TACKLE', 'BITE', 'GUST'], Exp=tuple((5 * 44 ** 3 // 4 - 1).to_bytes(3, 'big')))
	game.fight('NYOKOMON', 20, ['GROWL'])
	game.attack('Bite')
	game.mash('Should it forget')
	game.forget('Growl')
	game.mash(game.ended)
	return ('Kimeramon used Bite!', 'The foe Nyokomon fainted!', 'Kimeramon gained', 'Kimeramon grew to level 44!',
		'Kimeramon learned Crunch!')


def faint(game):
	"""Losing a Digimon, sending out the next and running away."""
	game.add('NYOKOMON', 5, ['GROWL'], HP=(0, 1))
	game.add('KIMERAMON', 60, ['GROWL', 'TACKLE'])
	game.fight('KIMERAMON', 30, ['TACKLE'])
	game.attack('Growl')
	game.mash(lambda: game.cursor_at('Yes'), what='the question')
	game.press('a', after=60)
	game.choose('Kimeramon')
	game.press('a')
	game.battle_menu('Run')
	game.mash(game.ended)
	return 'Nyokomon fainted!', 'Go! Kimeramon!', 'Got away safely!'


FAME_TEAM = (  # species, level, form, nickname, and whether it's female
	('Kimeramon', 50, 1, 'WWWWWWWWWW', False), ('Greymon', 100, 1, 'Greymon', True), ('Monocromon', 7, 2, 'WwMmWwMmWw', False),
	('Magmortar', 62, 0x21, 'i', True), ('Garurumon', 36, 1, "Mimi's", False), ('Patamon', 5, 1, 'Patamon', True))
assert all(MONS[species.upper()] >> 8 == form >> 5 for species, _, form, *_ in FAME_TEAM)
FAME_ID = 12345
FAME_LENGTH = 1 + 2 + 2 + 1 + 10  # species, ID, personality and form, level, nickname


def fame_entry(count, team):
	"""What the save has for a team."""
	data = [count]
	for species, level, form, nickname, female in team:
		data += [MONS[species.upper()] & 0xff, FAME_ID >> 8, FAME_ID & 0xff, 0x40, form | female << 7, level,
			*(encode(nickname) + encode('@') * 10)[:10]]
	return (data + [0xff] + [0] * FAME_LENGTH * 6)[:2 + FAME_LENGTH * 6]


def fame_font(game):
	"""The letters of the regular font, some of which make room for names in the Hall of Fame."""
	return bytes(game.boy.memory[0, 0x8000 + CODES['A'] * 16:0x8000 + (CODES['♀'] + 1) * 16])


def check_fame_page(game, label, heading, member, number=''):
	"""Everything on the page of a member of the team."""
	species, level, _, nickname, female = member
	name = game.names.get(species, species)
	expect_rows(game, label, [(2, heading), (13, name), (14, '/' + nickname)])
	if number:
		check_page(game, label, (16, 16, 24, number, True))
	check_page(game, label, (104, 144, 8, '♀' if female else '♂', True),
		(128, 16 if level < 100 else 8, 24, str(level), True), (128, 80, 40, f'{FAME_ID:05}', True))
	if not re.fullmatch(r'\d{3}', read_at(game, 104, 24, 24, True) or ''):
		game.record.error('wrong number', f'{label}: no number before {name}', game.boy.screen.image)
	columns = 48 + numpy.flatnonzero((game.boy.screen.ndarray[104:112, 48:144, 1] < 100).any(axis=0))
	first, last = columns.min(), columns.max()
	if last > 140 or first < 50 or first not in (56, 57) and last < 139:
		game.record.error('wrong place', f'{name} goes from column {first} to {last}', game.boy.screen.image)


def watch_fame(game, done, page, player=False, button=None):
	"""Go on until done, and call page once for each new page. Their rows can't change until the whole page goes."""
	memory, screen = game.boy.memory, game.boy.screen
	pages, same, moved, pressed = 0, 0, True, 0
	last = first_picture = picture = None

	def check_picture():
		"""The animation ends with the picture that it starts with."""
		if picture is not None and not player and (picture != first_picture).any():
			game.record.error('wrong picture', f'page {pages} appeared with another one', screen.image)

	for _ in range(4000):
		if done():
			check_picture()
			return pages
		if button and same > 30 and game.record.still > 20 and game.record.frames - pressed > 30:
			game.hit(button)
			pressed = game.record.frames
		game.tick()
		moving = memory[0xff42] or memory[0xff43]
		shown = screen.ndarray[:, :, 1].min() < 200
		if moving or moved:
			tiles = {tile for row in range(18) for tile in game.visible(row)[0]} - {SPACE}
			if moving and moved and shown and tiles and max(tiles) >= SPACE:
				game.record.error('text beside a moving picture', f'tile {max(tiles):02x}', screen.image)
			moved = moving
			continue
		view = screen.ndarray[:, :, :3].copy()
		if player:
			view[:, 88:] = view[96:] = 255  # also the messages
		else:
			view[40:96, 48:104] = 255
		if view.min() >= 200:
			check_picture()
			first_picture = picture = None
		else:
			picture = screen.ndarray[40:96, 48:104, :3].copy()
			if first_picture is None:
				first_picture = picture
		look = [row.tobytes() if row.min() < 200 else b'' for row in view.reshape(18, 8, 160, 3)] if view.min() < 200 else None
		same = same + 1 if look == last else 0
		# The map is copied in parts, so some rows can be later than others.
		if last and look and any(before and before != now for before, now in zip(last, look)):
			game.record.error('unsteady page', 'it changed without going away first', screen.image)
		if look and same == 20:
			page(pages)
			pages += 1
		last = look
	raise Failure('the Hall of Fame never ended')


def induct(game, team, name):
	"""Enter the Hall of Fame like after the last battle of the League, and go on until the credits."""
	for slot, (species, level, form, nickname, female) in enumerate(team, 1):
		game.add(species.upper(), level, ID=(FAME_ID >> 8, FAME_ID & 0xff), DVs=(0x99, 0x99, 0x99), Personality=0x40,
			Form=form | female << 7)
		bank, where = game.address('wPartyMonNicknames')
		where += (slot - 1) * 11
		game.boy.memory[bank, where:where + 11] = (encode(nickname) + encode('@') * 11)[:11]
	game.poke('wPlayerName', *encode((name + '@' * 8)[:8]))
	game.poke('wPlayerID', FAME_ID >> 8, FAME_ID & 0xff)
	seen = []
	places = 'AnimateHallOfFame', 'HOF_AnimatePlayerPic', 'FadeOutPalettes', 'Credits'
	for place in places:
		game.boy.hook_register(*game.sym[place], seen.append, place)
	try:
		# Lance leads the way to the machine, which takes over from there.
		game.script(('warp', *MAPS['HALL_OF_FAME'], 4, 13))
		game.mash(lambda: 'AnimateHallOfFame' in seen, 6000, what='the Hall of Fame')
		font = fame_font(game)
		bank, where = game.sym['sHallOfFame']
		entry = fame_entry(1, team)
		if [*game.boy.memory[bank, where:where + len(entry)]] != entry:
			game.record.error('wrong save', f'{team}', game.boy.screen.image)
		pages = watch_fame(game, lambda: 'HOF_AnimatePlayerPic' in seen,
			lambda page: check_fame_page(game, f'induction {page + 1}', 'New Hall of Famer!', team[page]))
		if pages != len(team):
			game.record.error('missing', f'{pages} pages for a team of {len(team)}', game.boy.screen.image)
		seen.clear()

		def player(_):
			expect_rows(game, 'the player', [(4, name), (8, 'Play Time')])
			check_page(game, 'the player', (48, 32, 40, f'{FAME_ID:05}', True))
			if not re.search(r'\d:\d\d', game.screen_text()[9]):
				game.record.error('missing', 'the time', game.boy.screen.image)
		if watch_fame(game, lambda: 'FadeOutPalettes' in seen, player, True, 'a') != 1:
			game.record.error('missing', 'the page of the player', game.boy.screen.image)
		game.wait(lambda: 'Credits' in seen, what='the credits')
		game.tick(200)
		game.snap('credits')
		if fame_font(game) != font:
			game.record.error('garbled letters', 'in the credits', game.boy.screen.image)
	finally:
		for place in places:
			game.boy.hook_deregister(*game.sym[place])


def hall_of_fame(game):
	"""The Hall of Fame with a full team, then the credits, a reset, and the map again."""
	game.names.update({'Kimeramon': LONG_SPECIES, 'Greymon': 'Moon=Millenniummon'})
	game.poke('wStatusFlags', game.get('wStatusFlags') | 1)
	induct(game, FAME_TEAM, 'WWWMWWW')
	# The credits take minutes, so go straight to their end.
	resets = []
	game.boy.hook_register(*game.sym['MainMenu'], resets.append, 1)
	game.set('wJumptableIndex', game.get('wJumptableIndex') | 0x80)
	game.press('a', after=60)
	game.wait(lambda: resets or game.press('start', after=40), what='the main menu')
	game.boy.hook_deregister(*game.sym['MainMenu'])
	game.tick(60)
	game.check_rows(['Continue', 'New Game', 'Options'])
	game.press('a', after=150)
	game.press('a', after=400)
	game.go('PLAYERS_HOUSE_2F', *game.home)
	return ()


def short_hall_of_fame(game):
	"""The Hall of Fame with a team of one, and a short name. This goes back to the map by loading a state."""
	induct(game, FAME_TEAM[5:], 'i')
	game.load()
	return ()


def hall_of_fame_pc(game):
	"""As many teams as there can be on the PC, with every heading."""
	game.names.update({'Kimeramon': LONG_SPECIES, 'Greymon': 'Moon=Millenniummon'})
	game.poke('wPlayerName', *encode('A@'))  # the length of the intro decides what the player types
	counts = (200, 123, 7, 1, *[200] * 6)
	teams = [FAME_TEAM, FAME_TEAM[2:4], *[FAME_TEAM[slot % 6:slot % 6 + 1] for slot in range(8)]]
	bank, where = game.sym['sHallOfFame']
	for count, team in zip(counts, teams):
		entry = fame_entry(count, team)
		game.boy.memory[bank, where:where + len(entry)] = entry
		where += len(entry)
	game.add('PATAMON')
	game.set('wHallOfFameCount', counts[0])
	game.set('wStatusFlags', game.get('wStatusFlags') | 1)
	game.go('CHERRYGROVE_POKECENTER_1F', 5, 6)
	before = game.map_looks()
	game.script('opentext', ('callasm', game.sym['PokemonCenterPC']), 'closetext')
	game.mash(lambda: game.cursor_at('Bill'), what='the PC menu')
	font = fame_font(game)

	opened, ready = [], []
	hooks = (game.sym['_HallOfFamePC'], opened), (game.sym['_HallOfFamePC.loop'], ready)  # which waits for a button

	def turn(button, place=None):
		"""Press a button, and check the page that it leads to, or that it leads back to the menu."""
		start = game.record.frames
		opened.clear()
		if button == 'open':
			game.point_at('Hall of Fame')
			game.press('a', after=1)
			game.wait(lambda: opened, what='the Hall of Fame')
		else:
			game.hit(button)
		if place is None:
			game.tick(200)
			game.check_rows([rf'[│ ▶]{entry}( |│|$)' for entry in ("Bill's PC", "A's PC", "Prof.Oak's PC", 'Hall of Fame', 'Turn Off')])
			if fame_font(game) != font or read_at(game, 112, 8, 144) != 'Access whose PC?':
				game.record.error('menu changed', f'after {button}', game.boy.screen.image)
			return
		team, slot = place
		heading, number = ('HOF Master!', '') if counts[team] == 200 else ('-Time Famer', str(counts[team]))
		if watch_fame(game, lambda: game.record.frames > start + 60 and ready[-1:] > [game.record.frames - 3], lambda _: check_fame_page(game,
				f'team {team + 1}, {slot + 1}', heading, teams[team][slot], number)) != 1:
			game.record.error('missing', f'the page of {teams[team][slot]}', game.boy.screen.image)

	for where, seen in hooks:
		game.boy.hook_register(*where, lambda seen: seen.append(game.record.frames), seen)
	try:
		# A goes through all of the teams, and back to the menu after the last one.
		button = 'open'
		for team, members in enumerate(teams):
			for slot in range(len(members)):
				turn(button, (team, slot))
				button = 'a'
		turn('a')
		# Start goes on to the next team, and B leaves.
		turn('open', (0, 0))
		turn('a', (0, 1))
		turn('start', (1, 0))  # with the most tiles for its animation, which the menu has text in
		turn('b')
	finally:
		for where, _ in hooks:
			game.boy.hook_deregister(*where)
	game.choose('Turn Off')
	game.mash(game.ended)
	game.tick(60)
	game.same_map(before, 'the PC')
	game.go('PLAYERS_HOUSE_2F', *game.home)
	return ()


def trainer(game):
	# The speech has to be in the bank of the map's scripts.
	speech = game.sym['InitialRadioText1'][1]
	game.add('KIMERAMON', 90, ['BITE', 'TACKLE'])
	game.script(('loadtrainer', TRAINERS['YOUNGSTER'], TRAINERS['JOEY2']), ('winlosstext', speech, speech),
		'startbattle', 'reloadmapafterbattle')
	for _ in range(6):
		game.mash(lambda: game.ended() or game.cursor_at('Fight') or game.cursor_at('Yes'), what='the next turn')
		if game.ended():
			break
		if game.cursor_at('Yes'):
			game.press('b')
		else:
			game.attack('Bite')
	game.wait(game.ended)
	return 'wants to battle!', "Prof.Oak's Digimon Talk! Please tune in next time!", 'for winning!'


def command_menus(game):
	"""The command menu after everything that can use its tiles, and in each kind of battle that has another one."""
	game.add('KIMERAMON', 43, ['GROWL', 'TACKLE', 'TRANSFORM', 'BITE'], Exp=tuple((5 * 44 ** 3 // 4 - 1).to_bytes(3, 'big')))
	game.add('NYOKOMON', 20, ['ABSORB', 'GROWL'])
	game.fill('Balls', ('POKE_BALL', 5))
	game.fill('Medicine', ('POTION', 5))
	game.fight('MAGMORTAR', 60, ['GROWL'])
	game.commands('at the start')
	for button, item in ('right', 'Digimon'), ('down', 'Run'), ('left', 'Bag'), ('up', 'Fight'):
		game.press(button)
		if not game.cursor_at(item):
			game.record.error('command menu', f'the cursor is not at {item}', game.boy.screen.image)
	for _ in range(2):
		game.press('a', after=30)
		game.press('b', after=0)
		game.commands('after the move list')
	game.attack('Growl')
	game.commands('after an animation')
	game.battle_menu('Digimon')
	game.tick(90)
	game.choose('Kimeramon')
	game.choose('Summary')
	game.tick(120)
	game.press('right', after=60)
	game.back('Kimeramon')
	game.press('b', after=30)
	game.commands('after the summary', 'Digimon')
	game.battle_menu('Digimon')
	game.tick(90)
	game.choose('Nyokomon')
	game.choose('Switch')
	game.commands('after switching')
	game.battle_menu('Bag')
	game.tick(60)
	game.snap('bag')
	game.press('b', after=60)
	game.commands('after the bag', 'Bag')
	game.battle_menu('Bag')
	game.tick(60)
	for _ in range(4):
		if game.cursor_at('Digi Ball'):
			break
		game.press('right', after=40)
	game.break_free()
	game.use('Digi Ball')
	game.commands('after a ball', 'Bag')
	game.battle_menu('Digimon')
	game.tick(90)
	game.choose('Kimeramon')
	game.choose('Switch')
	game.commands('after switching back')
	game.attack('Transform')
	game.commands('after transforming')
	game.battle_menu('Run')
	game.mash(game.ended)
	game.tick(60)

	# The next Digimon of a trainer comes after a level and a new move.
	(bank, start), (_, end) = game.sym['wOTPartyMon1'], game.sym['wOTPartyMon2']
	speech = game.sym['InitialRadioText1'][1]

	def change_party(_):
		game.poke('wOTPartyMon2', *game.boy.memory[bank, start:end])
		game.poke('wOTPartyCount', 2, *[game.boy.memory[bank, start]] * 2, 0xff)
		names = game.address('wOTPartyMonNicknames')
		game.poke('wOTPartyMonNicknames', *game.boy.memory[names[0], names[1]:names[1] + 11] * 2)

	game.boy.hook_register(*game.sym['BattleStartMessage'], change_party, None)
	try:
		game.script(('loadtrainer', TRAINERS['YOUNGSTER'], TRAINERS['JOEY2']), ('winlosstext', speech, speech),
			'startbattle', 'reloadmapafterbattle')
		game.commands('against a trainer')
		game.attack('Bite')
		game.mash('Should it forget')
		game.forget('Growl')
		game.commands('after a level')
		game.attack('Bite')
		game.wait(lambda: game.ended() or game.press('a', after=30), 9000, 'the end')
	finally:
		game.boy.hook_deregister(*game.sym['BattleStartMessage'])
	game.tick(60)

	for kind, balls in ('BATTLETYPE_SAFARI', 'wSafariBallsRemaining'), ('BATTLETYPE_CONTEST', 'wParkBallsRemaining'):
		first = COMMANDS_SAFARI[3][0] if kind == 'BATTLETYPE_SAFARI' else 'Fight'
		for count in 20, 10:
			game.set(balls, count)
			game.fight('CLODSIRE', 60, ['GROWL'], kind)
			game.commands(f'{kind} {count}', first)
			for button in 'right', 'down', 'left':
				game.press(button)
				game.snap(button)
			if count == 20:
				game.teach_enemy(['GROWL'])
				if first == 'Ball':
					game.poke('wEnemyMonSpeed', 0, 0)  # or it may run away
				game.press(*('up', 'left') if first == 'Ball' else ())
				game.break_free()
				game.press('a')
				game.commands('after a ball', 'Ball')
				if game.get(balls) != 19:
					game.record.error('command menu', f'{game.get(balls)} balls left', game.boy.screen.image)
			game.press('down', 'right')
			game.press('a')
			game.mash(game.ended)
			game.tick(60)
	return 'Kimeramon transformed into Magmortar!', 'Kimeramon grew to level 44!'


def battle_names(game):
	"""The names beside the HP bars, as long as they can be, through whatever redraws or hides them."""
	foe, longest, widest = 'Moon=Millenniummon', LONG_SPECIES, 'WWWWWMWWWW'
	game.add('KIMERAMON', 43, ['GROWL', 'TACKLE', 'TRANSFORM', 'BITE'], Exp=tuple((5 * 44 ** 3 // 4 - 1).to_bytes(3, 'big')))
	game.add('NYOKOMON', 20, ['ABSORB', 'GROWL'])
	game.poke('wPartyMon2Nickname', *encode(widest + '@'))
	game.names.update({'Kimeramon': longest, 'Magmortar': foe})
	game.fill('Balls', ('POKE_BALL', 5))
	game.fill('Medicine', ('POTION', 5))
	game.fight('MAGMORTAR', 60, ['GROWL'])
	game.turn('at the start', foe, longest)
	# Names that change while they are on screen do so in one frame.
	for i in range(8):
		game.names.update(zip(('Kimeramon', 'Magmortar'), (foe, longest) if i % 2 == 0 else (longest, foe)))
		game.poke('wEnemyHUDNameLost', 1)
		game.poke('wPlayerHUDNameLost', 1)
		game.press('a', after=30 + i % 3)
		game.press('b', after=0)
		game.turn(f'after change {i}', game.names['Magmortar'], game.names['Kimeramon'])
	for move in 'Growl', 'Transform':
		game.attack(move)
		game.turn(f'after {move}', foe, longest)
	game.battle_menu('Digimon')
	game.tick(90)
	game.choose(widest)
	game.choose('Summary')
	game.tick(120)
	game.press('right', after=60)
	game.back(widest)
	game.press('b', after=30)
	game.turn('after the summary', foe, longest, 'Digimon')
	game.battle_menu('Digimon')
	game.tick(90)
	game.choose(widest)
	game.choose('Switch')
	game.turn('after switching', foe, widest)
	game.battle_menu('Bag')
	game.tick(60)
	game.press('b', after=60)
	game.turn('after the bag', foe, widest, 'Bag')
	game.battle_menu('Bag')
	game.tick(60)
	for _ in range(4):
		if game.cursor_at('Digi Ball'):
			break
		game.press('right', after=40)
	game.break_free()
	game.use('Digi Ball')
	game.turn('after a ball', foe, widest, 'Bag')
	game.poke('wBattleMonHP', 0, 1)
	game.teach_enemy(['TACKLE'])
	game.attack('Growl')
	game.mash(lambda: game.cursor_at('Yes'), what='the question')
	game.press('a', after=60)
	game.choose(longest)
	game.turn('after fainting', foe, longest)
	game.poke('wEnemyMonHP', 0, 1)
	game.attack('Bite')
	game.mash(game.ended)
	game.tick(60)

	# The shortest names, and two of them on a trainer's side.
	game.names.update({'Kimeramon': 'I', 'Magmortar': 'Nyokomon', 'Ditto': foe})
	(bank, start), (_, end) = game.sym['wOTPartyMon1'], game.sym['wOTPartyMon2']
	speech, party = game.sym['InitialRadioText1'][1], []

	def change_party(_):
		first = game.boy.memory[bank, start:end]
		game.poke('wOTPartyCount', 2, MONS['DITTO'], MONS['DITTO'], 0xff)
		game.poke('wOTPartyMon2', *first)
		game.poke('wOTPartyMonNicknames', *encode('Ditto@@@@@@Ditto@@@@@@'))
		for slot in 1, 2:
			for name, values in ('', [MONS['DITTO']]), ('Form', [1]), ('Item', [0]), ('Moves', [MOVES['GROWL'], 0, 0, 0]), ('HP', [0, 1, 0, 40]):
				game.poke(f'wOTPartyMon{slot}{name}', *values)
		party.append(1)

	game.poke('wPartyMon1HP', 0, 100)
	game.poke('wPartyMon2HP', 0, 30)
	options = game.get('wOptions2')
	game.set('wOptions2', options & ~(3 << FLAGS['BATTLE_SWITCH']) | 1 << FLAGS['BATTLE_SWITCH'])
	game.boy.hook_register(*game.sym['BattleStartMessage'], change_party, None)
	try:
		game.script(('loadtrainer', TRAINERS['YOUNGSTER'], TRAINERS['JOEY2']), ('winlosstext', speech, speech),
			'startbattle', 'reloadmapafterbattle')
		game.turn('against a trainer', foe, 'I')
		game.attack('Bite')
		game.mash(lambda: game.cursor_at('Yes') and not any('forget' in row for row in game.screen_text()), what='the offer to switch')
		game.tick(20)
		picture = game.boy.screen.ndarray[48:88, :64, :3].copy()
		game.press('a', after=90)
		game.press('b')
		game.mash(lambda: game.cursor_at('Yes'), what='the offer again')
		game.tick(20)
		if (game.boy.screen.ndarray[48:88, :64, :3] != picture).any():
			game.record.error('picture', 'it is not the same after the party menu', game.boy.screen.image)
		game.press('a', after=90)
		game.choose(widest)
		game.turn('after the offer', foe, widest)
		game.poke('wBattleMonAttack', 1, 0)
		game.attack('Absorb')
		game.wait(lambda: game.ended() or game.press('a', after=30), 9000, 'the end')
	finally:
		game.boy.hook_deregister(*game.sym['BattleStartMessage'])
		game.set('wOptions2', options)
	return f'Go! {widest}!', f'{widest} fainted!'


def battle_kinds(game):
	"""The names in battles that go in other ways: a ghost, the Safari Zone, contests, and a new species in the middle of it."""
	game.add('KIMERAMON', 43, ['GROWL', 'BITE'])
	game.names.update({'Kimeramon': LONG_SPECIES, 'Clodsire': 'Moon=Millenniummon'})
	foe = game.names['Clodsire']
	for kind, balls, shown in (('BATTLETYPE_GHOST', None, ('Ghost', LONG_SPECIES)), ('BATTLETYPE_SAFARI', 'wSafariBallsRemaining', (foe, None)),
			('BATTLETYPE_CONTEST', 'wParkBallsRemaining', (foe, LONG_SPECIES))):
		first = 'Ball' if kind == 'BATTLETYPE_SAFARI' else 'Fight'
		if balls:
			game.set(balls, 10)
		game.fight('CLODSIRE', 60, ['GROWL'], kind)
		game.turn(kind, *shown, first)
		if balls:
			game.poke('wEnemyMonSpeed', 0, 0)
			game.teach_enemy(['GROWL'])
			game.press('up', 'left') if first == 'Ball' else game.press('down', 'left')
			game.break_free()
			game.press('a')
			game.turn('after a ball', *shown, 'Ball')
		game.press('down', 'right')
		game.press('a')
		game.mash(game.ended)
		game.tick(60)

	# After a link battle, the names of both players are in the regular font.
	players, seen = ('A:♂♀', "B'd<PK>"), []
	link = next(game.sym[name] for name in game.sym if name.endswith('.HandleEndOfBattle'))

	def end(_):
		game.set('wLinkMode', FLAGS['LINK_COLOSSEUM'])
		for name, player in zip(('wPlayerName', 'wOTPlayerName'), players):
			game.poke(name, *encode(player + '@'))

	def result(_):
		game.set('wLinkMode', 0)
		seen.extend(game.fonts.string(game.fonts.read_fixed(numpy.packbits(game.boy.screen.ndarray[top:top + 8, 32:80, 1] < 100,
			axis=0, bitorder='little').tobytes())) for top in (40, 80))

	game.boy.hook_register(*link, end, None)
	game.boy.hook_register(*game.sym['ShowLinkBattleResult'], result, None)
	try:
		game.fight('CLODSIRE', 60, ['GROWL'])
		game.turn('before the end', foe, LONG_SPECIES)
		game.press('down', 'right')
		game.press('a')
		game.mash(game.ended)
	finally:
		game.boy.hook_deregister(*link)
		game.boy.hook_deregister(*game.sym['ShowLinkBattleResult'])
	game.tick(60)
	if seen != [*players]:
		game.record.error('wrong text', f'{seen} instead of {players} after a link battle', game.boy.screen.image)

	# A new species opens the Digivice, which has height and numbers in the regular font.
	game.set('wStatusFlags', game.get('wStatusFlags') | 1)
	game.fill('Balls', ('MASTER_BALL', 5))
	game.fight('CLODSIRE', 60, ['GROWL'])
	game.turn('before a catch', foe, LONG_SPECIES)
	game.battle_menu('Bag')
	game.tick(60)
	for _ in range(4):
		if game.cursor_at('Master Ball'):
			break
		game.press('right', after=40)
	game.use('Master Ball')
	game.mash('newly added to')
	game.mash(lambda: not game.box, what='the Digivice')
	game.tick(200)
	game.snap('Digivice')
	for char in '№′″':
		at = 0x8000 + CODES[char] * 16
		if game.fonts.columns(game.boy.memory[0, at:at + 16:2]) != game.fonts.glyphs[CODES[char] - 0x80]:
			game.record.error('wrong text', f'{char} in the Digivice', game.boy.screen.image)
	game.mash(lambda: game.cursor_at('Yes'), what='the nickname')
	game.press('b')
	game.wait(game.ended, 900, 'the map')
	game.tick(60)

	# Nyokomon gets to level 7 and another name while the battle goes on.
	game.names['Nyokomon'], game.names['Yokomon'] = LONG_SPECIES, 'Moon=Millenniummon'
	game.poke('wPartyCount', 0, 0xff)
	game.add('NYOKOMON', 6, ['TACKLE'], Exp=(0, 0, 200))
	speech = game.sym['InitialRadioText1'][1]
	(bank, start), (_, end) = game.sym['wOTPartyMon1'], game.sym['wOTPartyMon2']

	def change_party(_):
		game.poke('wOTPartyMon2', *game.boy.memory[bank, start:end])
		game.poke('wOTPartyCount', 2, *[game.boy.memory[bank, start]] * 2, 0xff)
		game.poke('wOTPartyMonNicknames', *encode('Clodsire@@@' * 2))
		for slot in 1, 2:
			game.poke(f'wOTPartyMon{slot}HP', 0, 1)
			game.poke(f'wOTPartyMon{slot}Moves', MOVES['GROWL'], 0, 0, 0)
			game.poke(f'wOTPartyMon{slot}Ability', 0)

	options = game.get('wInitialOptions2')
	game.set('wInitialOptions2', options | 1 << FLAGS['EVOLVE_IN_BATTLE_OPT'])
	game.boy.hook_register(*game.sym['BattleStartMessage'], change_party, None)
	try:
		game.script(('loadtrainer', TRAINERS['YOUNGSTER'], TRAINERS['JOEY2']), ('winlosstext', speech, speech),
			'startbattle', 'reloadmapafterbattle')
		game.turn('before the new species', foe, LONG_SPECIES)
		game.attack('Tackle')
		game.mash('digivolve to…')
		game.mash(lambda: game.cursor_at('Yes') or game.cursor_at('Fight'), what='the next turn')
		if game.cursor_at('Yes'):
			game.press('b')
		game.turn('after the new species', foe, game.names['Yokomon'])
		game.attack('Tackle')
		game.wait(lambda: game.ended() or game.press('a', after=30), 9000, 'the end')
	finally:
		game.boy.hook_deregister(*game.sym['BattleStartMessage'])
		game.set('wInitialOptions2', options)
	return 'Nyokomon grew to level 7!',


def tutorial(game):
	"""Lyra catches a Digimon, and picks the commands herself."""
	game.add('KIMERAMON')
	game.script(('loadwildmon', MONS['WORMMON'], 1, 5), ('catchtutorial', FLAGS['BATTLETYPE_TUTORIAL']))
	game.wait(game.ended, 6000, 'the catch')
	if not game.record.counts.get('frames with the command menu'):
		game.record.error('command menu', 'it never came up')
	return 'was caught!',


def large_pictures(game):
	"""Magmortar and Clodsire, whose front pictures have the most animation tiles, while text is on screen."""
	magmortar = MONS['MAGMORTAR']
	speech = game.sym['InitialRadioText1'][1]
	game.add('MAGMORTAR', 90, ['BITE', 'LEER'])
	(bank, start), (_, end) = game.sym['wOTPartyMon1'], game.sym['wOTPartyMon2']

	def change_party(_):
		"""A team of Ditto, with Imposter, and a Magmortar that hides behind a Substitute."""
		first = game.boy.memory[bank, start:end]
		game.poke('wOTPartyCount', 2, MONS['DITTO'], magmortar & 0xff, 0xff)
		game.poke('wOTPartyMon2', *first)
		game.poke('wOTPartyMonNicknames', *encode('Ditto@@@@@@Magmortar@@'))
		for slot, species, move, hp, ability in (1, MONS['DITTO'], 'LEER', 1, 0x60), (2, magmortar, 'SUBSTITUTE', 200, 0):
			mon = f'wOTPartyMon{slot}'
			game.poke(mon, species & 0xff)
			game.poke(mon + 'Form', species >> 8 << 5 | 1)
			game.poke(mon + 'Item', 0)
			game.poke(mon + 'Ability', ability)
			game.poke(mon + 'Moves', MOVES[move], 0, 0, 0)
			game.poke(mon + 'PP', 20, 0, 0, 0)
			game.poke(mon + 'HP', 0, hp, 0, 200)

	options = game.get('wOptions1')
	game.set('wOptions1', options & ~(1 << FLAGS['BATTLE_EFFECTS']))
	game.boy.hook_register(*game.sym['BattleStartMessage'], change_party, None)
	try:
		game.script(('loadtrainer', TRAINERS['YOUNGSTER'], TRAINERS['JOEY2']), ('winlosstext', speech, speech),
			'startbattle', 'reloadmapafterbattle')
		for _ in range(12):
			game.mash(lambda: game.ended() or game.cursor_at('Fight') or game.cursor_at('Yes'), what='the next turn')
			if game.ended():
				break
			if game.cursor_at('Yes'):
				game.press('b')
			else:
				first_turn = game.get('wOptions1') != options and 'Ditto fainted' in game.record.text()
				if first_turn:
					game.set('wOptions1', options)  # animations back on
				game.attack('Leer' if first_turn else 'Bite')
		game.wait(game.ended)
	finally:
		game.boy.hook_deregister(*game.sym['BattleStartMessage'])
	game.set('wOptions1', options)
	game.tick(60)

	# The Digimon struggles in the ball and breaks free.
	game.fill('Balls', ('POKE_BALL', 5))
	game.fight('MAGMORTAR', 50, ['LEER'])
	game.battle_menu('Bag')
	game.tick(60)
	for _ in range(4):
		if game.cursor_at('Digi Ball'):
			break
		game.press('right', after=40)
	game.break_free()
	game.use('Digi Ball')
	game.battle_menu('Run')
	game.mash(game.ended)
	game.tick(60)

	game.add('WOOPER', 19, ['TACKLE'])
	game.poke('wPartyMon2Form', game.get('wPartyMon2Form') & ~0x1f | 5)  # Paldean form
	game.fill('Medicine', ('RARE_CANDY', 2))
	game.press('start', after=60)
	game.choose('Bag')
	game.tick(90)
	for _ in range(4):
		if game.cursor_at('Rare Candy'):
			break
		game.press('right', after=40)
	game.use('Rare Candy', 'Wooper')
	game.mash('Clodsire!')
	game.back('Rare Candy')
	game.leave()
	return ('sent out Ditto!', 'Foe Ditto transformed into Magmortar!', 'sent out Magmortar!', 'made a substitute!',
		'A wild Magmortar appeared!', 'Digimon', 'Wooper digivolve to… Clodsire!')


def intro(game):
	"""The options, the clock and the welcome, seen while starting the game."""
	return ('Natures raise one stat but lower another by 10%.', 'What time is it? How many minutes? Whoa!',
		'Hello! Sorry to keep you waiting! Welcome to the world of Digimon!', 'many mysteries to solve.',
		'A world of dreams and adventures with Digimon awaits! Let\'s go! I\'ll be seeing you later!')


def speeds(game):
	"""How long two full lines take at each text speed, with no button held."""
	text = game.text(('text', SPEED_TEXT[0]), ('line', SPEED_TEXT[1]), 'done')
	state = io.BytesIO()
	game.boy.save_state(state)
	for speed in 'SLOW_TEXT', 'MED_TEXT', 'FAST_TEXT', 'INST_TEXT', 'held':
		game.load(state)
		game.tick()
		options = game.get('wOptions1') & ~(FLAGS['INST_TEXT'] | 1 << FLAGS['NO_TEXT_SCROLL'])
		game.set('wOptions1', options | FLAGS.get(speed, FLAGS['SLOW_TEXT']))
		game.script('opentext', ('writetext', text), 'waitbutton', 'closetext')
		game.wait(lambda: game.box, what='the box')
		opened = game.record.frames
		if speed == 'held':
			game.hit('a', 300)
		game.wait(lambda: game.record.now[14][0], what='the first letter')
		first = game.record.frames
		game.wait(lambda: game.record.now[16][0] == SPEED_TEXT[1], what='the last letter')
		game.record.timing[speed] = first - opened, game.record.frames - first
		game.tick(20)
		game.snap(speed)
		game.boy.button_release('a')
		game.tick(5)
		game.mash(game.ended)
		game.tick(30)
	return ' '.join(SPEED_TEXT),


def picture(game):
	"""A Digimon's picture on the map, over text that asks a question."""
	ask = game.text(('text', 'Will you take the'), ('line', 'Digimon Kimeramon?'), 'done')
	after = game.text(('text', 'It looks pleased!'), 'done')
	game.script('reanchormap', ('pokepic', MONS['KIMERAMON'], 1), ('cry', MONS['KIMERAMON'], 1), 'waitbutton',
		'closepokepic', 'opentext', ('writetext', ask), 'yesorno', ('writetext', after), 'waitbutton', 'closetext')
	game.tick(40)
	game.snap('picture')
	game.mash(lambda: game.cursor_at('Yes'), what='the menu')
	game.press('a')
	game.mash(game.ended)
	return 'Will you take the Digimon Kimeramon? It looks pleased!',


def center(game):
	"""Healing at the counter, among people and the healing machine."""
	game.add('KIMERAMON', HP=(0, 9))
	game.go('CHERRYGROVE_POKECENTER_1F', 5, 3)
	game.press('up', after=30)
	before = game.map_looks()
	game.press('a')
	game.mash(game.on_map, 5000, what='the nurse to finish')
	game.same_map(before, 'healing')
	game.go('PLAYERS_HOUSE_2F', *game.home)
	return ()


def screens(game):
	"""Full screens opened from the menu, then text on the map again."""
	game.add('KIMERAMON')
	game.press('start', after=60)
	game.choose('Digimon')
	game.tick(60)
	game.choose('Kimeramon')
	game.choose('Summary')
	game.tick(120)
	for page in range(4):
		game.snap(f'summary {page}')
		game.press('right', after=60)
	game.back('Kimeramon')
	game.back('Digimon')
	game.choose('Options')
	game.tick(90)
	game.snap('options')
	game.back('Options')
	game.leave()
	text = game.text(('text', 'Back on the map,'), ('line', 'safe and sound.'), 'done')
	game.script('opentext', ('writetext', text), 'waitbutton', 'closetext')
	game.mash(game.ended)
	return 'Choose a Digimon.', 'Back on the map, safe and sound.',


def read_any(game, top, left, width, pixels=None):
	"""Like read_at, but for text in any one color on any other."""
	pixels = game.boy.screen.ndarray if pixels is None else pixels
	box = pixels[top:top + 8, left:left + width, :3]
	colors, counts = numpy.unique(box.reshape(-1, 3), axis=0, return_counts=True)
	if len(colors) > 2:
		return None
	line = numpy.packbits((box != colors[counts.argmax()]).any(axis=2), axis=0, bitorder='little').tobytes()
	codes = game.fonts.read_narrow(line) if any(line) else []
	return None if codes is None else game.fonts.string(codes, False).strip()


def store(game, box, slots, party=1):
	"""Copy a member of the party into these slots of a box."""
	def far_call(name):
		bank, address = game.sym[name]
		return [0x3e, bank, 0x21, address & 0xff, address >> 8, 0xcd, far & 0xff, far >> 8]
	far, code, free = game.sym['FarCall_hl'][1], [], game.free
	for slot in slots:
		code += [0x06, 0, 0x0e, party, *far_call('GetStorageBoxMon')]
		for name, value in ('wTempMonBox', box), ('wTempMonSlot', slot):
			code += [0x3e, value, 0xea, game.sym[name][1] & 0xff, game.sym[name][1] >> 8]
		code += far_call('UpdateStorageBoxMonFromTemp')
	game.script(('callasm', (game.bank, game.write(code + [0xc9]))))
	game.wait(game.ended, 3000, 'the box')
	game.tick(10)
	game.free = free


def open_boxes(game):
	game.script('opentext', ('callasm', game.sym['_BillsPC']), 'closetext')
	game.on_pc = True
	game.tick(200)


def close_boxes(game):
	for _ in range(8):
		if game.cursor_at('Yes'):
			break
		game.press('b', after=60)
	game.press('down', 'a', after=60)
	game.wait(game.ended, 900, 'the map')
	game.on_pc = False


def mon_details(game):
	"""The picture, the names, the item, and the level of the Digimon under the cursor."""
	pixels = game.boy.screen.ndarray[:, :, :3].copy()
	pixels[24:32, 96:120] = 0  # the cursor is here while it is on the title
	return numpy.concatenate([part.reshape(-1, 3) for part in (pixels[:32, 56:], pixels[:56, :56], pixels[64:72, :56])])


def mon_step(game, button, label, name='', species='', item='', level='', limit=None):
	"""Everything about a Digimon has to change in the same frame, soon after moving the cursor."""
	old, seen = mon_details(game), []
	game.hit(button)
	for _ in range(40):
		game.tick()
		seen.append((mon_details(game), game.boy.screen.image.copy()))
	game.snap(label)
	new = mon_details(game)
	for frame, image in seen:
		if (frame != old).any() and (frame != new).any():
			game.record.error('half-drawn screen', f'the details of {label}', image)
			break
	if (old != new).any() and limit:
		took = next(i for i, (frame, _) in enumerate(seen, 1) if (frame == new).all())
		game.record.count('steps in boxes')
		if took > limit:
			game.record.error('slow', f'{took} frames until {label}', game.boy.screen.image)
	check_mon(game, label, name, species, item, level)


def check_mon(game, label, name='', species='', item='', level=''):
	pixels = game.still_map()
	found = read_any(game, 0, 64, 96, pixels), read_any(game, 8, 64, 96, pixels), read_any(game, 24, 80, 80, pixels)
	if found != (name, species and '/' + species, item):
		game.record.error('wrong text', f'{label}: {found} instead of {name}, {species}, {item}', game.boy.screen.image)
	if (0 < game.get('wShadowOAMSprite30') < 160) != bool(item):
		game.record.error('sprite', f'{label}: the icon of an item, which is {item!r}', game.boy.screen.image)
	if level:
		box = pixels[64:72, :32]
		colors, counts = numpy.unique(box.reshape(-1, 3), axis=0, return_counts=True)
		line = numpy.packbits((box != colors[counts.argmax()]).any(axis=2), axis=0, bitorder='little').tobytes()
		shown = game.fonts.string(game.fonts.read_fixed(line))
		if level not in shown:
			game.record.error('wrong number', f'{label}: {shown!r} instead of level {level}', game.boy.screen.image)


def box_title(game):
	return read_any(game, 40, 72, 72, game.still_map())


def check_title(game, title, label=''):
	found = box_title(game)
	if found != title:
		game.record.error('wrong text', f'the box is called {found!r} instead of {title!r} {label}', game.boy.screen.image)
	pixels = game.still_map()[40:48, 72:144]
	ink = numpy.flatnonzero((pixels != pixels[0, 0]).any(axis=(0, 2)))
	if len(ink) and abs(ink[0] - (71 - ink[-1])) > 1:
		game.record.error('wrong text', f'{title!r} is not in the middle', game.boy.screen.image)


def sprite_cells(game):
	cells, oam = numpy.zeros((18, SCREEN_COLS), bool), game.boy.memory[0xfe00:0xfea0]
	size = 16 if game.boy.memory[0xff40] & 4 else 8
	for y, x in zip(oam[::4], oam[1::4]):
		if 0 < y < 160 and 0 < x < 168:
			cells[max(0, (y - 16) // 8):(y - 17 + size) // 8 + 1, max(0, (x - 8) // 8):(x - 1) // 8 + 1] = True
	return cells


def steady_step(game, button, label, frames=70, rows=18, cols=SCREEN_COLS):
	"""What looks the same before and after this has to look like that on every frame, such as the icons beside a menu."""
	def cells():
		return game.boy.screen.ndarray[:, :, :3].reshape(18, 8, SCREEN_COLS, 8, 3).swapaxes(1, 2).reshape(18, SCREEN_COLS, -1).copy()
	before, seen, covered = cells(), [], sprite_cells(game)
	game.hit(button)
	for _ in range(frames):
		game.tick()
		seen.append((cells(), game.boy.screen.image.copy()))
		covered |= sprite_cells(game)
	same = (before == cells()).all(axis=2) & ~covered
	same[rows:] = same[:, cols:] = False
	for frame, image in seen:
		changed = (frame != before).any(axis=2) & same
		if changed.any():
			row, col = map(int, numpy.argwhere(changed)[0])
			game.record.error('flicker', f'{changed.sum()} cells, first at row {row} column {col}, {label}', image)
			break
	game.snap(label)


def box_details(game):
	"""The details in Bill's PC: an empty and a full box, Eggs, items, and the longest names."""
	longest, w = LONG_SPECIES, 'W' * 10
	game.names['Magmortar'] = longest
	game.add('MAGMORTAR', 100, ['CUT'], Item=ITEMS['BRIGHTPOWDER'])
	game.poke('wPartyMon1Nickname', *encode(w + '@'))
	game.add('CLODSIRE', 7, ['TACKLE'])
	game.add('NYOKOMON', 1, Happiness=3)
	game.poke('wPartyMon3IsEgg', game.get('wPartyMon3IsEgg') | 0x40)
	game.poke('wPartyMon3Nickname', *encode('Egg@'))
	store(game, 1, [1, 3, 5, 9], 1)
	store(game, 1, [2, 6, 7], 2)
	store(game, 1, [4], 3)
	store(game, 3, range(1, 21), 2)
	big, small, egg = (w, longest, 'BrightPowder', '100'), ('Clodsire', 'Clodsire', '', '7'), ('Egg',)
	open_boxes(game)
	check_title(game, 'Box 1')
	check_mon(game, 'the first', *big)
	for button, label, wanted in (('right', 'a short name', small), ('right', 'a long name', big), ('right', 'an egg', egg),
			('left', 'after the egg', big), ('down', 'the second row', small), ('left', 'beside it', small), ('left', 'the same one', big),
			('down', 'the third row', big), ('down', 'an empty slot', ()), ('up', 'a full slot', big),
			('left', 'the party', small), ('left', 'the first in the party', big), ('down', 'an egg in the party', egg), ('up', 'above the egg', big)):
		mon_step(game, button, label, *wanted, limit=12)
	game.press('b', after=90)
	game.press('a', after=90)
	if not game.cursor_at('Yes'):
		check_mon(game, 'after the question', *big)
	# Nothing of a Digimon stays while the cursor is on the title
	mon_step(game, 'start', 'the title', limit=12)
	for box in 2, 3, 4:
		old, title = box_title(game), f'Box {box}'
		game.hit('right')
		for _ in range(70):
			game.tick()
			found = read_any(game, 40, 72, 72)  # the side frames of box_title would use up the press
			if found not in (old, title):
				game.record.error('half-drawn screen', f'{found!r} between {old} and {title}', game.boy.screen.image)
				break
		check_title(game, title)
		mon_step(game, 'down', f'the first of {title}', *(small if box == 3 else ()), limit=12)
		mon_step(game, 'up', f'the title of {title}', limit=12)
	# Going through boxes quickly ends with the same picture as going there slowly.
	game.tick(60)
	slow = game.still_map()  # without the cursor, which bobs
	for button, steps in ('left', 3), ('right', 3):
		for _ in range(steps):
			game.hit(button, 2)
			game.tick(5)
	for _ in range(12):
		game.tick(90)
		number = re.match(r'Box (\d+)$', box_title(game) or '')
		if not number:
			game.record.error('wrong text', f'{box_title(game)!r} is the name of a box', game.boy.screen.image)
			break
		if number[1] == '4':
			break
		game.press('right' if int(number[1]) < 4 else 'left', after=10)
	game.tick(90)
	game.snap('quickly')
	if (game.still_map() != slow).any():
		game.record.error('missing', 'the box is not the same after going through others quickly', game.boy.screen.image)
	close_boxes(game)
	return 'Continue Box operations?',


def check_same(game, before, label):
	"""Coming back has to show the same picture, apart from the cursor."""
	now = game.still_map()
	game.snap(label)
	if (now != before).any():
		row, col = map(int, numpy.argwhere((now != before).any(axis=2))[0] // 8)
		game.record.error('missing', f'{label} is not the same, first at row {row} column {col}', game.boy.screen.image)


def box_menus(game):
	"""Every menu in Bill's PC, and the way back from the screens behind them, with unlucky names."""
	longest, w = LONG_SPECIES, 'Wargreymon'
	game.names['Magmortar'] = longest
	game.add('MAGMORTAR', 100, ['CUT'], Item=ITEMS['BRIGHTPOWDER'])
	game.poke('wPartyMon1Nickname', *encode(w + '@'))
	game.add('CLODSIRE', 7, ['TACKLE'])
	game.add('NYOKOMON', 1, Happiness=3)
	game.poke('wPartyMon3IsEgg', game.get('wPartyMon3IsEgg') | 0x40)
	game.poke('wPartyMon3Nickname', *encode('Egg@'))
	game.fill('Items', ('REPEL', 2), ('NUGGET', 5))
	store(game, 1, [1, 2, 3, 4, 9, 10], 1)
	store(game, 1, [5, 6], 2)
	big, small = (w, longest, 'BrightPowder', '100'), ('Clodsire', 'Clodsire', '', '7')
	wait = lambda text: game.wait(lambda: text in ' '.join(game.record.text().split()), what=repr(text))
	def menu(label, *entries):
		game.check_rows([rf'[│▶ ]{entry}( |│|$)' for entry in entries])
		game.snap(label)
	open_boxes(game)
	# This comes before anything else loads the palettes, which would hide that they are missing. Whether
	# wrong colors are on screen also depends on the line that is drawn just then.
	game.press('start', after=60)
	for phase in range(8):
		game.press('a', after=60 + phase)
		steady_step(game, 'a', 'opening the list of boxes', rows=12, cols=7)
		game.press('b', after=90)
	game.press('down', after=60)
	game.press('left', after=60)
	check_mon(game, 'the first', *big)
	before = game.still_map()

	# The menus of a Digimon, its item, and an Egg
	own = 'Withdraw', 'Summary', 'Switch', 'Item', 'Release', 'Cancel'
	steady_step(game, 'a', 'opening the menu')
	menu('the menu', *own)
	steady_step(game, 'b', 'closing the menu')
	check_same(game, before, 'the box after its menu')
	game.press('a', after=60)
	game.point_at('Item')
	steady_step(game, 'a', 'opening the item menu', rows=12, cols=9)
	menu('the item menu', 'Move', 'Put in Bag', 'Cancel')
	steady_step(game, 'b', 'closing the item menu', rows=12)
	check_same(game, before, 'the box after the item menu')

	# The summary, which needs all of the tiles
	game.press('a', after=60)
	game.choose('Summary')
	game.tick(300)
	check_page(game, 'the summary', (32, 64, 96, w), (44, 64, 96, f'/{longest}'), (104, 8, 56, 'Exp. Points'))
	game.press('b', after=200)
	check_same(game, before, 'the box after the summary')

	# Its item goes to the bag, and another one comes back.
	game.press('a', after=60)
	game.choose('Item')
	game.tick(40)
	game.choose('Put in Bag')
	wait('to Bag.')
	game.snap('to the bag')
	game.mash(lambda: not game.box, what='the end of the message')
	game.tick(40)
	check_mon(game, 'without its item', w, longest, '', '100')
	game.press('a', after=60)
	game.choose('Item')
	game.tick(40)
	menu('without an item', 'Give', 'Cancel')
	game.choose('Give')
	game.tick(150)
	game.snap('the bag')
	game.choose('Repel')
	game.tick(60)
	if game.cursor_at('Give'):
		game.press('a')
	game.tick(150)
	if game.box:
		game.mash(lambda: not game.box, what='the end of the message')
	game.tick(60)
	check_mon(game, 'with another item', w, longest, 'Repel', '100')

	# The title
	named = 'Aaaaaaaa'
	game.press('start', after=60)
	before = game.still_map()
	steady_step(game, 'a', 'opening the menu of the box')
	menu('the menu of the box', 'Change', 'Rename', 'Theme', 'Release All', 'Cancel')
	steady_step(game, 'b', 'closing the menu of the box')
	check_same(game, before, 'the box after the menu of the box')
	game.press('a', after=60)
	game.choose('Rename')
	game.tick(150)
	game.check_rows(['Box name'])
	for _ in range(8):
		game.press('b', after=10)
	for _ in range(8):
		game.press('a', after=10)
	game.press('start', after=20)
	game.press('a', after=200)
	check_title(game, named, 'after typing it')
	after = game.still_map()
	after[40:48, 72:144] = before[40:48, 72:144]
	if (after != before).any():
		game.record.error('missing', 'the box is not the same with another name', game.boy.screen.image)

	# The list of boxes, and back
	before = game.still_map()
	game.press('a', after=60)
	steady_step(game, 'a', 'opening the list of boxes', rows=12, cols=7)
	rows = ' '.join(game.screen_text())
	if named not in rows or any(f'Box {number}' not in rows for number in range(2, 5)):
		game.record.error('missing', f'the first boxes in {rows}', game.boy.screen.image)
	for number in range(2, 15):
		game.press('down', after=12)
		if not game.cursor_at(f'Box {number}'):
			game.record.error('missing', f'Box {number} in {game.screen_text()}', game.boy.screen.image)
	for _ in range(9):
		game.hit('down', 2)
		game.tick(4)
	game.tick(30)
	game.point_at('Cancel', tries=20)
	game.snap('the end of the list')
	if read_at(game, 96, 72, 48) != 'Cancel':
		game.record.error('wrong text', f'{read_at(game, 96, 72, 48)!r} below the boxes', game.boy.screen.image)
	game.press('a', after=100)
	check_same(game, before, 'the box after the list')
	game.press('a', after=60)
	game.choose('Change')
	game.tick(60)
	game.choose('Box 3')
	game.tick(120)
	check_title(game, 'Box 3')

	# Every theme, in an empty box
	with open(os.path.join(ROOT, 'data/pc/theme_names.asm'), encoding='utf-8') as f:
		themes = re.findall(r'db "([^"]*)@"', f.read())
	for i, theme in enumerate(themes):
		game.press('a', after=60)
		game.point_at('Theme')
		game.press('a', after=60)
		game.point_at(theme, 'down' if i else 'up', 2 * len(themes))
		game.tick(20)
		preview = game.boy.screen.ndarray[68, 54].copy()
		game.press('a', after=100)
		if (game.boy.screen.ndarray[68, 54] != preview).any():
			game.record.error('box colour', f'another than in the preview of {theme}', game.boy.screen.image)
		check_title(game, 'Box 3', f'with the theme {theme}')
		game.snap(theme)
	# and one with Digimon in it
	game.press('left', after=100)
	game.press('left', after=100)
	check_title(game, named, 'after the themes')
	game.press('down', after=40)
	check_mon(game, 'after the themes', w, longest, 'Repel', '100')
	game.press('start', after=40)
	game.press('a', after=60)
	game.choose('Release All')
	wait('Really release the entire Box?')
	game.mash(lambda: game.cursor_at('Yes') or game.cursor_at('No'), what='the question')
	game.press('b', after=60)
	check_title(game, named, 'after the question')
	close_boxes(game)
	return 'Continue Box operations?', 'Really release the entire Box?'


def box_moves(game):
	"""Digimon and items on the move in Bill's PC, and everything it says about them."""
	longest = LONG_SPECIES
	game.names['Magmortar'] = longest
	game.add('MAGMORTAR', 100, ['CUT'], Item=ITEMS['BRIGHTPOWDER'])
	game.poke('wPartyMon1Nickname', *encode('Wargreymon@'))
	game.add('CLODSIRE', 7, ['TACKLE'])
	store(game, 1, [1, 2], 1)
	store(game, 1, [3], 2)
	store(game, 2, range(1, 21), 2)
	game.add('TANEMON', 40, Item=ITEMS['FLOWER_MAIL'])
	big, small = ('Wargreymon', longest, 'BrightPowder', '100'), ('Clodsire', 'Clodsire', '', '7')
	said = lambda text: lambda: text in ' '.join(game.record.text().split())
	def message(text, button='a'):
		game.mash(said(text), what=repr(text))
		game.tick(20)
		game.snap(text[:24])
		if game.cursor_at('Yes') or game.cursor_at('No'):
			return
		game.mash(lambda: not game.box, what='the end of the message')
		game.tick(60)
	def choose(entry):
		game.press('a', after=60)
		game.choose(entry)
	def slot(label, *wanted):
		game.tick(60)
		check_mon(game, label, *wanted)
	open_boxes(game)

	# Moving a Digimon: its details stay while it is held, wherever the cursor goes.
	choose('Switch')
	slot('picked up', *big)
	for button in 'right', 'right', 'down', 'left':
		mon_step(game, button, f'held, {button}', *big)
	game.press('start', after=60)
	check_mon(game, 'held on the title', *big)
	game.press('right', after=120)
	check_title(game, 'Box 2')
	check_mon(game, 'held in another box', *big)
	game.press('left', after=120)
	game.press('down', after=40)
	game.press('down', after=40)
	game.press('a', after=100)
	slot('put down', *big)
	mon_step(game, 'up', 'the one above it', *big, limit=12)
	mon_step(game, 'left', 'where it was', limit=12)
	mon_step(game, 'right', 'the one beside it', *big, limit=12)

	# The same with an item
	game.press('a', after=60)
	game.choose('Item')
	game.tick(40)
	game.choose('Move')
	game.tick(60)
	game.snap('holding an item')
	game.press('right', after=60)
	check_mon(game, 'while holding an item', *small)
	if read_any(game, 16, 80, 80, game.still_map()) != 'BrightPowder':
		game.record.error('wrong text', 'the item that is held', game.boy.screen.image)
	game.press('a', after=90)
	slot('with the item', 'Clodsire', 'Clodsire', 'BrightPowder', '7')
	mon_step(game, 'left', 'the one that had it', 'Wargreymon', longest, '', '100', limit=12)

	# In and out of the party
	choose('Withdraw')
	slot('after withdrawing it')
	mon_step(game, 'down', 'the one below it', *big, limit=12)
	mon_step(game, 'down', 'an empty slot', limit=12)
	mon_step(game, 'left', 'another one', limit=12)
	mon_step(game, 'left', 'the party', *small, limit=12)
	game.press('a', after=60)
	game.check_rows([rf'[│▶ ]{entry}( |│|$)' for entry in ('Deposit', 'Summary', 'Switch', 'Item', 'Release', 'Cancel')])
	game.choose('Deposit')
	game.tick(90)
	slot('after depositing it', 'Tanemon', 'Tanemon', 'Flower Mail', '40')
	before = game.still_map()
	choose('Deposit')
	message('Held Mail must be removed first.')
	check_same(game, before, 'after the message about Mail')
	choose('Item')
	game.tick(60)
	game.check_rows([rf'[│▶ ]{entry}( |│|$)' for entry in ('Move', 'Take', 'Read', 'Cancel')])
	game.choose('Read')
	game.tick(200)
	game.snap('the Mail')
	game.press('b', after=200)
	check_same(game, before, 'after the Mail')

	# Letting one go
	game.press('left', after=60)
	check_mon(game, 'the first in the party', *big)
	before = game.still_map()
	choose('Release')
	message('Really release Wargreymon?')
	game.press('b', after=90)
	check_same(game, before, 'after the question')
	choose('Release')
	message('Really release Wargreymon?')
	game.point_at('Yes')
	game.press('a')
	game.mash(said('Bye, Wargreymon!'), what='the last words')
	game.snap('Bye')
	game.mash(lambda: not game.box, what='the end of the message')
	slot('the next one', 'Tanemon', 'Tanemon', 'Flower Mail', '40')
	close_boxes(game)
	return 'Held Mail must be removed first.', 'Really release Wargreymon?', 'released outside. Bye, Wargreymon!'


def narrow_rows(game):
	"""The narrow text on each row in any colors, which are often light on dark, without the sprites."""
	pixels, rows = game.still_map(), []
	drawn = {tile for (bank, first), (width, *_) in game.cells.items() if not bank for tile in range(first, first + width)}
	for row in range(18):
		tiles, attrs = game.visible(row)
		start, words = None, []
		for col in range(SCREEN_COLS + 1):
			# One of the blank tiles can also be a letter, if it isn't beside another.
			narrow = col < SCREEN_COLS and (attrs[col] & 8 or tiles[col] in drawn) and tiles[col] != SPACE and tiles[col:col + 2] != [BLANKS[1]] * 2
			if start is not None and (not narrow or tiles[col] != tiles[start] + col - start):
				words.append(read_any(game, row * 8, start * 8, (col - start) * 8, pixels) or UNKNOWN)
				start = None
			if narrow and start is None:
				start = col
		rows.append(words)
	return rows


def expect_rows(game, label, wanted):
	"""These narrow strings have to be on these rows."""
	game.snap(label)
	rows = narrow_rows(game)
	for row, *words in wanted:
		if any(word not in rows[row] for word in words):
			game.record.error('wrong text', f'{label}: {rows[row]} instead of {words} on row {row}', game.boy.screen.image)


def small_boxes(game):
	"""Labels beside floors, money, coins, and items, and the small menus on some maps."""
	question = ('writetext', game.text(('text', 'Which one?'), 'done'))
	def leave(button='a'):
		game.mash(game.ended, button=button)
		game.tick(30)
	game.add('NYOKOMON', 12, ['GROWL'])

	# The elevator of a department store
	game.go('CELADON_DEPT_STORE_ELEVATOR', 1, 3)
	bank, where = game.sym['CeladonDeptStoreElevatorButton.Floors']
	game.poke('wBackupMapGroup', *MAPS['CELADON_DEPT_STORE_3F'][:2])
	floors = game.write(list(game.boy.memory[bank, where:where + 40]))
	game.script('opentext', ('elevator', floors), 'closetext')
	game.wait(lambda: game.cursor_at('1F'), what='the floors')
	game.tick(20)
	expect_rows(game, 'the elevator', [(2, 'Now on:', '1F'), (4, '3F', '2F')])
	for i in range(2, 6):
		game.press('down', after=10)
		if not game.cursor_at(f'{i}F'):
			game.record.error('missing', f'{i}F in {game.screen_text()[:6]}', game.boy.screen.image)
	game.press('down', after=10)
	expect_rows(game, 'the last floors', [(2, 'Now on:', '3F'), (4, '3F', '4F'), (6, '5F'), (8, 'Cancel')])
	game.press('b')
	leave()

	# Money and coins
	game.poke('wCoins', 20, 2)
	game.poke('wMoney', 0, 11, 184)
	for place, x, y in ('CELADON_GAME_CORNER', 5, 8), ('GOLDENROD_CITY', 10, 20):
		game.go(place, x, y)
		for special, rows, patterns in (('Special_DisplayMoneyAndCoinBalance', [(1, 'Money'), (3, 'Coin')], ['^│?.*Money +¥3000', 'Coin +5122']),
				('Special_DisplayCoinCaseBalance', [(0, 'Coin')], ['5122'])):
			game.script('opentext', game.special(special), question, 'promptbutton', 'closetext')
			game.mash('Which one?')
			game.tick(20)
			expect_rows(game, f'{place.lower()} {special[15:]}', rows)
			game.check_rows(patterns)
			leave()

	# Mom's savings
	game.go('PLAYERS_HOUSE_1F', 5, 5)
	game.poke('wMomsMoney', 1, 2, 3)
	game.poke('wMomSavingMoney', 0x81)
	for entry, label in ('Get', 'Withdraw'), ('Save', 'Deposit'):
		game.script('opentext', game.special('Special_BankOfMom'), 'closetext')
		game.mash(lambda: game.cursor_at('Get'), what="Mom's menu")
		game.choose(entry)
		game.mash(lambda: any(words[:1] == ['Saved'] for words in narrow_rows(game)[2:3]), what='the savings')
		game.tick(20)
		expect_rows(game, label, [(2, 'Saved'), (4, 'Held'), (6, label)])
		game.check_rows(['Saved +¥66051', 'Held +¥3000', f'{label} +¥0'])
		leave('b')

	# Someone who buys items, with the longest name
	game.fill('Items', ('REPEL', 12))
	game.poke('wCurItem', ITEMS['REPEL'])
	game.names['Repel'] = 'KingHerakles Powder'
	game.go('DIGLETTS_CAVE', 17, 31)
	game.script('opentext', game.special('ItemManiac_SelectQuantity'), 'closetext')
	game.mash(lambda: any(['×01' in row for row in game.screen_text()[:12]]), what='the count')
	game.tick(20)
	expect_rows(game, 'an item to sell', [(10, game.names['Repel'])])
	game.press('up', 'up')
	expect_rows(game, 'three to sell', [(10, game.names['Repel'])])
	game.check_rows(['×03'])
	game.press('b')
	leave('b')

	# The blackboard, which has to be in the same bank as the script
	game.go('EARLS_POKEMON_ACADEMY', 3, 8)
	bank, where = game.sym['AcademyBlackboard.MenuHeader']
	free = game.free
	if where < free + 0x100:
		raise Failure('the blackboard is where the script goes')
	game.boy.memory[game.bank, where:where + 0x80] = list(game.boy.memory[bank, where:where + 0x80])
	game.script('opentext', question, ('loadmenu', where), '_2dmenu', 'closewindow', 'closetext')
	game.wait(lambda: game.cursor_at('Psn'), what='the blackboard')
	game.tick(20)
	expect_rows(game, 'the blackboard', [(2, 'Psn', 'Par'), (4, 'Slp', 'Brn'), (6, 'Frz', 'Quit')])
	game.press('down', 'right')
	game.check_rows(['Slp +▶Brn'])
	game.press('b')
	leave()

	game.go('PLAYERS_HOUSE_2F', *game.home)
	# The stats of a Digimon to train
	game.script('opentext', game.special('Special_HyperTrain'), 'closetext')
	game.mash(lambda: game.cursor_at('HP'), what='the stats')
	game.tick(20)
	expect_rows(game, 'the stats', [(6, 'HP', 'Speed'), (8, 'Attack', 'Sp.Atk'), (10, 'Defense', 'Sp.Def')])
	game.press('b')
	leave('b')

	# The sender of mail
	game.poke('wCurCaller', 4)
	game.script('opentext', ('callasm', game.sym['ShowSenderOfMail']), question, 'promptbutton', 'closetext')
	game.mash('Which one?')
	game.tick(20)
	expect_rows(game, 'the sender', [(1, 'Prof.Elm'), (2, 'Digimon Prof.')])
	leave()

	# Items on the select button
	keys = [ITEMS[name] for name in ('BICYCLE', 'OLD_ROD', 'ITEMFINDER', 'SECRETPOTION')]
	game.poke('wKeyItems', *keys, 0)
	game.poke('wRegisteredItems', *keys)
	game.cells.clear()  # these are going to have the same tiles, but get there in another way
	game.press('select', after=60)
	expect_rows(game, 'registered items', [(14, 'Bicycle'), (15, 'Old Rod'), (16, 'Itemfinder'), (17, 'SecretPotion')])
	game.press('b', after=60)
	return 'Which floor?', 'Which one?'


def decorations(game):
	"""Lists of every decoration in the room, with a longer doll, above the menus that open them."""
	own = 'Bed', 'Carpet', 'Plant', 'Poster', 'Game Console', 'Ornament', 'Big Doll', 'Exit'
	game.names['Koromon Doll'] = long_doll = 'HerculesKabuterimon Doll'
	events = [('setevent', value) for name, value in EVENTS.items() if name.startswith('EVENT_DECO_')]
	for start in range(0, len(events), 16):
		game.script(*events[start:start + 16])
		game.wait(game.ended)
	game.script('opentext', game.special('Special_PlayersHousePC'), 'closetext')
	game.mash(lambda: game.cursor_at('Withdraw'), what='the PC')
	game.tick(20)
	game.choose('Decoration')
	game.tick(60)
	kinds = game.menu_looks()
	game.check_rows([f'[│▶ ]{entry}( |│|$)' for entry in own])
	def listed():
		return [' '.join(words) for words in narrow_rows(game)[2:17:2]]
	def in_list():
		return any('Cancel' in words or len(words) == 1 and words[0].endswith(' Doll') for words in narrow_rows(game))
	for kind, first in (('Bed', 'Feathery Bed'), ('Carpet', 'Red Carpet'), ('Plant', 'Magna Plant'), ('Poster', 'Town Map'), ('Game Console', None),
			('Big Doll', None)):
		game.point_at(kind)
		game.press('a', after=60)
		game.snap(kind)
		rows = [words for words in narrow_rows(game)[2:16:2] if words]
		if first and rows[0] != [first] or not any('Cancel' in words for words in rows) or not any('Put it away' in words for words in rows):
			game.record.error('wrong text', f'{rows} for {kind}', game.boy.screen.image)
		game.press('b', after=60)
		if game.menu_looks() != kinds:
			game.record.error('missing', f'the menu is not the same after {kind}: {game.menu_looks()}', game.boy.screen.image)

	# The long list, one step at a time, and then quickly
	game.point_at('Ornament')
	game.press('a', after=60)
	names = listed()
	for _ in range(40):
		rows = narrow_rows(game)[2:17:2]
		if any(len(words) != 1 or UNKNOWN in words[0] for words in rows):
			game.record.error('wrong text', f'{rows} in the list of dolls', game.boy.screen.image)
			break
		names += [words[0] for words in rows if words[0] not in names]
		if game.cursor_at('Cancel'):
			break
		game.press('down', after=10)
	game.snap('the last dolls')
	if len(names) < 20 or long_doll not in names or names[-2:] != ['Put it away', 'Cancel']:
		game.record.error('missing', f'dolls in {names}', game.boy.screen.image)
	for _ in range(len(names) + 4):
		game.hit('up', 2)
		game.tick(4)
	game.tick(30)
	game.point_at(names[0], 'up', 40)
	rows = listed()
	if rows != names[:8]:
		game.record.error('wrong text', f'{rows} instead of {names[:8]}', game.boy.screen.image)

	# The side and the message are on top of it.
	game.point_at(long_doll, tries=40)
	behind = narrow_rows(game)
	game.press('a', after=90)
	expect_rows(game, 'the sides', [(2, 'Right side'), (4, 'Left side'), (6, 'Cancel')])
	if narrow_rows(game)[8:12] != behind[8:12]:
		game.record.error('wrong text', f'{narrow_rows(game)[8:12]} instead of {behind[8:12]} behind the sides', game.boy.screen.image)
	game.hit('b')
	for _ in range(90):
		game.tick()
		if read_at(game, 112, 8, 120) == 'What do you want to do?':
			game.record.error('flash', 'the question of the PC without its menus', game.boy.screen.image)
	game.snap('after the sides')
	if not in_list():
		game.press('a', after=60)
		game.point_at(long_doll, tries=40)
	game.choose(long_doll)
	game.tick(90)
	game.choose('Left side')
	game.tick(60)
	game.snap('the message')
	game.mash(lambda: game.cursor_at('Ornament'), what='the menu after the message')
	game.tick(60)
	game.snap('after the message')
	if game.menu_looks() != kinds:
		game.record.error('missing', f'the menu is not the same after the message: {game.menu_looks()}', game.boy.screen.image)

	# Put it away again. The room is the same afterwards, and the PC turns itself off.
	game.choose('Ornament')
	game.tick(60)
	game.point_at('Put it away', tries=40)
	game.press('a', after=90)
	game.choose('Left side')
	game.mash(lambda: game.cursor_at('Ornament'), what='the menu after putting it away')
	game.tick(60)
	game.press('b')
	game.mash(game.ended, button='b')
	game.go('PLAYERS_HOUSE_2F', *game.home)  # the script of the room does this after changes
	return 'Which side do you want to put it on?', 'Set up the Koromon Doll.', 'Put away the Koromon Doll.'


def contest_boxes(game):
	"""The box of a contest behind the start menu, two Digimon side by side, and the coins at a card game."""
	longest = LONG_SPECIES
	flags = game.get('wStatusFlags2')
	game.add('NYOKOMON', 12, ['GROWL'])
	# Comparing the one that is caught with the one before.
	game.names['Kimeramon'] = longest
	game.poke('wContestMonSpecies', MONS['KIMERAMON'] & 255)
	game.poke('wContestMonForm', 1)
	game.poke('wContestMonLevel', 13)
	game.poke('wContestMonMaxHP', 0, 42)
	game.set('wParkBallsRemaining', 20)
	game.fight('ANGEWOMON', 100, ['GROWL'], 'BATTLETYPE_CONTEST')
	game.commands('in the contest')
	where = game.sym['wEnemyMonMaxHP'][1]
	health = int.from_bytes(game.boy.memory[where:where + 2], 'big')
	game.poke('wEnemyMonCatchRate', 255)
	game.poke('wEnemyMonHP', 0, 1)
	game.press('down', 'left')
	game.press('a')
	game.mash('Switch', what='the question')
	game.tick(40)
	expect_rows(game, 'both Digimon', [(0, 'Stock Digimon'), (2, longest), (4, 'Health'), (6, 'This Digimon'), (8, 'Angewomon'), (10, 'Health')])
	pixels = game.still_map()
	for top, text in (24, '13'), (32, ' 42'), (72, '100'), (80, f'{health:3}'):
		shown = numpy.packbits(pixels[top:top + 8, 88:112, 1] < 100, axis=0, bitorder='little').tobytes()
		if text not in game.fonts.string(game.fonts.read_fixed(shown), False):
			game.record.error('wrong number', f'{game.fonts.string(game.fonts.read_fixed(shown), False)!r} instead of {text!r}', game.boy.screen.image)
	game.mash(game.ended)
	game.tick(60)
	game.names.clear()

	game.names['Kimeramon'] = longest
	game.go('NATIONAL_PARK_BUG_CONTEST', 10, 40)
	game.script(('callasm', game.sym['StartBugContestTimer']))
	game.wait(game.ended)
	game.set('wStatusFlags2', flags | 4)
	game.poke('wParkBallsRemaining', 17)
	for mon, rows in (0, [(1, 'Caught', 'None'), (5, 'Balls')]), (MONS['KIMERAMON'], [(1, 'Caught', longest), (3, 'Level'), (5, 'Balls')]):
		game.poke('wContestMon', mon & 255)
		game.poke('wContestMonSpecies', mon & 255)
		game.poke('wContestMonForm', 1)
		game.poke('wContestMonLevel', 13)
		game.press('start', after=60)
		expect_rows(game, 'the box of the contest', rows)
		game.check_rows(['Balls +17'] + ['Level +13'] * (mon > 0))
		if game.visible(1)[1][18] & 8:  # where names are, and no border
			game.record.error('wrong text', 'the name is on top of the border', game.boy.screen.image)
		looks = game.menu_looks()
		game.choose('Quit')
		game.mash(lambda: game.cursor_at('Yes') or game.cursor_at('No'), what='the question')
		expect_rows(game, 'below the question', rows)
		game.press('b', after=60)
		if not game.cursor_at('Quit'):
			raise Failure('the menu is gone')
		game.press('b', after=60)
		game.press('start', after=60)
		if [row[:10] for row in game.menu_looks()] != [row[:10] for row in looks]:
			game.record.error('missing', f'the box of the contest is not the same: {game.menu_looks()}', game.boy.screen.image)
		game.press('b', after=60)
	game.set('wStatusFlags2', flags)
	game.go('PLAYERS_HOUSE_2F', *game.home)

	# Card Flip has the label in bank 0, through every step of a round.
	game.poke('wCoins', 1, 2)
	game.poke('wKeyItems', ITEMS['COIN_CASE'], 0)
	game.script('opentext', game.special('Special_CardFlip'), 'closetext')
	game.wait(lambda: game.cursor_at('Yes'), what='the card game')
	game.tick(30)
	shown = 0
	for button in 'aaaaaa':
		game.hit(button)
		for _ in range(120):
			game.tick()
			label = read_at(game, 128, 72, 24)
			# A new message goes over the whole box, until the coins are back.
			if label != 'Coin' and (label or (game.boy.screen.ndarray[128:136, 72:144, 1] < 100).any()):
				game.record.error('wrong text', f'{label!r} beside the coins', game.boy.screen.image)
			shown += label == 'Coin'
			line = numpy.packbits(game.boy.screen.ndarray[128:136, 112:152, 1] < 100, axis=0, bitorder='little').tobytes()
			if label == 'Coin' and not re.match(r'\d{5}$', game.fonts.string(game.fonts.read_fixed(line))):
				game.record.error('wrong number', f'{game.fonts.string(game.fonts.read_fixed(line))!r} coins', game.boy.screen.image)
	if shown < 400:
		game.record.error('missing', f'the coins were only there for {shown} frames', game.boy.screen.image)
	game.snap('cards')
	game.mash(lambda: game.cursor_at('Yes'), what='another round')
	game.press('down', 'a')
	game.mash(game.ended)
	return 'Play with three coins?', 'Choose a card.'


SCENARIOS = [intro, speeds, paragraphs, sign, yes_no, mart, items, phone, pokegear, pc, save, start_menu, short_start_menu, script_menus, pc_menus, submenus, yes_no_screens, egg, bag, digimentals, crests, dna, lists, long_lists, item_pc, long_item_pc, mailbox, main_menu, options, initial_options, reset_clock, clock, card, naming, cases, apricorns, fruit_trees, moves, signature_moves, party, party_hp, long_party, summary, summary_pages, summary_elsewhere, move_screens, wild, win, faint, trainer, hall_of_fame, short_hall_of_fame, hall_of_fame_pc, command_menus, battle_names, battle_kinds, tutorial, large_pictures, picture,
	center, screens, box_details, box_menus, box_moves, small_boxes, decorations, contest_boxes]


def run(game, scenario, delay=0):
	"""Play one scenario and check that the map is as it was."""
	record = game.record = Record()
	game.on_card = game.on_pc = False
	if scenario is intro:
		record = game.record = game.intro
	game.load()
	game.tick(delay)
	game.crashed.clear()
	game.free = game.mark + 1
	game.snap('start')
	game.names.clear()
	game.cells.clear()
	before, walk = game.map_looks(), game.walk_looks()
	expected = ()
	try:
		expected = scenario(game)
		game.tick(60)
		if game.get('wMenuTileSet'):
			record.error('missing', 'wMenuTileSet was left on', game.boy.screen.image)
		game.same_map(before, f'{scenario.__name__}')
		if not game.walk_looks() <= walk:
			record.error('sprite', 'the player looks different when walking')
	except Failure as failure:
		record.error('stopped', str(failure), game.boy.screen.image)
	record.finish()
	seen = ' '.join(record.text().replace(UNKNOWN, '').split())
	for text in expected:
		if text not in seen:
			record.error('missing text', repr(text))
	return record


def save_sheet(record, path):
	shots = record.shots
	sheet = Image.new('RGB', (WIDTH * PER_ROW, (HEIGHT + 12) * max(1, -(-len(shots) // PER_ROW))))
	draw = ImageDraw.Draw(sheet)
	for i, (image, label, bad) in enumerate(shots):
		x, y = i % PER_ROW * WIDTH, i // PER_ROW * (HEIGHT + 12)
		sheet.paste(image, (x, y))
		draw.text((x + 2, y + HEIGHT), label, fill='red' if bad else 'white')
	sheet.save(path)


def main():
	parser = argparse.ArgumentParser()
	parser.add_argument('rom')
	parser.add_argument('outdir')
	parser.add_argument('--part', default='1/1')
	parser.add_argument('--only', help='comma-separated scenarios to run')
	parser.add_argument('--delay', type=int, default=0, help='frames to wait first, for other random numbers')
	parser.add_argument('--quiet', action='store_true', help='leave out the text that was read')
	args = parser.parse_args()
	part, parts = map(int, args.part.split('/'))
	names = args.only.split(',') if args.only else [scenario.__name__ for scenario in SCENARIOS][part - 1::parts]
	os.makedirs(args.outdir, exist_ok=True)
	game = Smoke(args.rom)
	game.home = game.get('wXCoord'), game.get('wYCoord')
	bad = 0
	for name in names:
		record = run(game, globals()[name], args.delay)
		save_sheet(record, os.path.join(args.outdir, f'{name}.png'))
		with open(os.path.join(args.outdir, f'{name}.txt'), 'w', encoding='utf-8') as f:
			f.write('\n'.join(record.lines) + '\n')
		bad += bool(record.errors)
		print(f'{"FAIL" if record.errors else "ok  "} {name}: {record.frames} frames, lines {record.fonts}, {record.counts}')
		if record.timing:
			print('     frames from the box to the first letter, and to the last:', record.timing)
		for error, frames in record.errors[:SHOWN]:
			print(f'     {error}' + f' ({frames} times in a row)' * (frames > 1))
		if len(record.errors) > SHOWN:
			print(f'     and {len(record.errors) - SHOWN} more')
		if not args.quiet:
			print('    ', ' / '.join(record.lines))
	raise SystemExit(bool(bad))


if __name__ == '__main__':
	main()
