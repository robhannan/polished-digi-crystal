#!/usr/bin/env python3
"""Check that message box lines and descriptions fit in the narrow font.

Usage: python3 tools/digimon/text_width.py [--top N] [--strict] [--chars]

Names and numbers put in while the game runs count as the widest they can be.
The game only prints a `wrap` as a space when what follows it fits on the line,
so the text between two of them is checked as if it had a line of its own.
Descriptions of items, moves and abilities get two lines. Those of abilities also
have to fit in the regular font, which the Pokédex still uses. Names in the bag
and in shops get one row, and those of moves come after the number of a TM. The
longest names that are planned are checked along with those in the game.
Exits 1 on any problem.
"""

import argparse
import glob
import re
import subprocess
from collections import Counter
from itertools import product
from pathlib import Path

from PIL import Image

from roster import load_roster, read

CHARMAP = 'constants/charmap.asm'
NGRAMS = 'data/text/ngrams.asm'
# In the order that engine/gfx/vwf.asm joins them, starting from the space
FONT = ('gfx/font/space.png', 'gfx/font/vwf.png')
SCREEN_COLUMNS = 20
MENU_FILES = {'engine/events/std_scripts.asm': 'MAP', 'engine/events/fossils.asm': 'ROOM', 'engine/events/mom.asm': 'MAP',
	'engine/items/mart.asm': 'MAP', 'engine/pokemon/mail.asm': 'MAP', 'engine/overworld/decorations.asm': 'DECO',
	'engine/items/pack.asm': 'SCREEN', 'engine/pokemon/mon_menu.asm': 'PARTY',
	'engine/pokemon/party_menu.asm': 'SCREEN', 'engine/battle/core.asm': 'SCREEN'}
REGULAR_FONTS = [f'gfx/font/{name}.png' for name in
	('normal', 'narrow', 'bold', 'italic', 'serif', 'chicago', 'micr', 'unown')]
MAX_WIDTH = 144

# The widest things that can fill a gap in a message
MOVE = 'Transcendent Sword'
TYPED_LENGTH = 7  # the player, the rival and the trendy phrase
WEEKDAY = 'Wednesday'
NAMES = ('data/moves/names.asm', 'data/items/names.asm', 'data/items/key_names.asm',
	'data/items/apricorn_names.asm', 'data/abilities/names.asm', 'data/maps/landmarks.asm')
# The longest key items can't be held or named by anyone, so only these messages show them.
PARTNER_ITEM = re.compile(r'(?:Digimental|Crest) of ')
PARTNER_ITEM_TEXTS = {('_GainedItemText', 'wStringBuffer4'), ('_FoundItemText', 'wStringBuffer3'),
	('_PutItemInPocketText', 'wStringBuffer1'), ('ElmPhoneEvoText_Item', 'wStringBuffer4')}
SPECIES = re.compile(r'Nickname|Species|MonOrItem')

# Text shown on its own screen, or in a list or menu, instead of a message box
MENUS = re.compile(r'data/pokemon/dex_entries'
	r'|engine/pokemon/summary/|data/credits_strings|engine/movie/bsod')

DESCRIPTIONS = 'data/{}/descriptions.asm'
DEX_COLUMNS = 19  # for two lines in engine/pokemon/abilities.asm

# Lists of the bag and shops, with the pixels that NARROW_LIST_NAME_TILES and NARROW_LIST_MOVE_CELLS have
LISTS = (('data/items/names.asm', 112), ('data/items/key_names.asm', 112), ('data/items/exp_candy_names.asm', 112),
	('data/moves/names.asm', 88), ('data/items/wing_names.asm', 56), ('data/items/apricorn_names.asm', 72))
PLANNED = {112: ('Digimental of Friendship', 'Digimental of Reliability', 'Digimental of Knowledge', 'Digimental of Sincerity'),
	88: (MOVE,)}

# Other strings in narrow cells: the file, how to find them, and how many cells they have or None if the string
# comes with that. MENU is a list for PlaceMenuLabels.
MENU = r'^\tdb (\d+), "([^"]*)@"'
LABELS = (
	('engine/menus/intro_menu.asm', MENU, None),
	('engine/menus/trainer_card.asm', MENU, None),
	('engine/items/item_effects.asm', MENU, None),
	('engine/menus/main_menu.asm', r'^\tdb "([^"]*)@"', 7),
	('engine/text/weekday.asm', r'db "([^"]*)@"', 6),
	('engine/rtc/timeset.asm', r'^(?:NITE|MORN|DAY|EVE)_String: +db "([^"]*)@"', 4),
	('engine/rtc/timeset.asm', r'^String_oclock:\n\tdb "([^"]*)@"', 4),
	('engine/rtc/timeset.asm', r'^String_min:\n\tdb "([^"]*)@"', 2),
	('engine/menus/naming_screen.asm', r'(?:NameString|PhraseString):\n\tdb "([^"]*)@"', 12),
	('engine/menus/trainer_card.asm', r'^\.Name: +db "([^"]*)@"', 9),
	('engine/menus/trainer_card.asm', r'^\.ID: +db "([^"]*)@"', 3),
	('engine/pokegear/phone.asm', MENU, None),
	('engine/pokegear/pokegear.asm', r'Name: +db "([^"]*)@"', 13),
	('data/maps/landmarks.asm', r'Name: +rawchar "([^"]*)@"', 12),
	('data/phone/non_trainer_names.asm', r'^\.(?!bikeshop)\w+: +db "([^"]*)@"', 5),
	('data/phone/non_trainer_names.asm', r'^\.\w+: +db "[^"]*@", "([^"]*)@"', 9),
	('engine/menus/trainer_card.asm', r'^\.(?:Money: +|Badges:\n\t)db "([^"]*)@"', 4),
	('engine/menus/menu_2.asm', MENU, None),
	('engine/menus/menu_2.asm', r'^MoneyString:\n\tdb "([^"]*)@"', 'MONEY_LABEL_CELLS'),
	('engine/menus/menu_2.asm', r'^CoinString:\n\tdb "([^"]*)@"', 'COIN_LABEL_CELLS'),
	('engine/menus/menu_2.asm', r'^\.None:\n\tdb "([^"]*)@"', 'CONTEST_NAME_CELLS'),
	('engine/menus/menu_2.asm', r'^\.Level:\n\tdb "([^"]*)@"', 'CONTEST_LEVEL_CELLS'),
	('engine/games/card_flip.asm', r'^\.CoinStr:\n\tdb "([^"]*)@"', 'COIN_LABEL_CELLS'),
	('engine/events/mom.asm', r'^Mom_\w+String:\n\tdb "([^"]*)@"', 'MOM_LABEL_CELLS'),
	('engine/events/elevator.asm', r'^Elevator_CurrentFloorText:\n\tdb "([^"]*)@"', 'FLOOR_LABEL_CELLS'),
	('data/events/elevator_floors.asm', r'^\.\w+: +db "([^"]*)@"', 'FLOOR_CELLS'),
	('engine/events/bug_contest/display_stats.asm', r'^\.Health:\n\tdb "([^"]*)@"', 'CONTEST_HEALTH_CELLS'),
	('engine/events/bug_contest/display_stats.asm', r'^\.(?:Stock|This):\n\tdb "([^"]*)@"', 'CONTEST_TITLE_CELLS'),
	('data/phone/non_trainer_names.asm', r'^\.\w+: +db "([^"]*)@"', 'CALLER_NAME_CELLS'),
	('data/phone/non_trainer_names.asm', r'^\.\w+: +db "[^"]*@", "([^"]*)@"', 'CALLER_CLASS_CELLS'),
	('data/items/names.asm', r'^\tli "([^"]*)"', 'ITEM_MANIAC_NAME_CELLS'),
	('data/items/key_names.asm', r'^\tli "(?!Digimental|Crest)([^"]*)"', 'REGISTERED_ITEM_CELLS'),
	('data/pc/theme_names.asm', r'db "([^"]*)@"', 'BOX_LIST_CELLS'),
)
# Bank 1 tiles for those on top of maps, and the tilesets of the maps (None for all of them)
MAP_TILES = (('NARROW_TEXT_TILE', 36, None), ('NARROW_MAP_TILE', 16, None), ('NARROW_MAP_TILE_2', 9, None), ('NARROW_ROOM_TILE', 50, 'ROOM'),
	('NARROW_MAIL_TILE', 35, 'PC'), 	('NARROW_PC_TILE', 26, 'PC'), ('NARROW_PC_TILE_2', 15, 'PC'),
	('KURT_APRICORN_TILE', 54, 'TRADITIONAL_HOUSE'),
	('FLOOR_TILE', 27, 'MART'), ('FLOOR_TILE', 27, 'HIDEOUT'), ('FLOOR_TILE', 27, 'BATTLE_TOWER_INSIDE'),
	('MONEY_LABEL_TILE', 7, 'GAME_CORNER'), ('MONEY_LABEL_TILE', 7, 'JOHTO_MODERN'), ('CONTEST_LABEL_TILE', 22, 'PARK'),
	*((tile, 14, 'JOHTO_HOUSE') for tile in (0x59, 0x67, 0x80, 0x8e, 0x9c, 0xaa, 0xe1, 0xef)))

# Texts where RAM only ever holds something shorter than a name
SHORT = {
	('ErinMonIsMuchStrongerText', 'wStringBuffer3'): 'Erin',
	('_PnP_Text4', 'wStringBuffer2'): '<CLASS>',
	('_PnP_Text4', 'wStringBuffer1'): '<TRAINER>',
	('TMMartCostsThisMuchText', 'wStringBuffer2'): 'TM00',
	('ContestResults_PlayerWonAPrizeText', 'wStringBuffer3'): '1',
}

# These only name the trainer who sends the mail
MAIL_SENDER = re.compile(r'\w+(?:AnswerPhone|Greet)(?:Day|Nite)?Text$'), 'wStringBuffer3'

LABEL = re.compile(r'(\w+|(?=\.))(\.\w+)?:')
STRING = re.compile(r'(text|line|cont|para|wrap|next1?|page|done|prompt)\b\s*(.*)')
QUOTED = re.compile(r'"([^"]*)"')
ARGS = re.compile(r'("[^"]*"[\s,]*)*')
COMMAND = re.compile(r'(text_\w+)\s*([^;]*)')
BREAK = re.compile('<WRAP>|<LNBRK>|<NEXT>|<LINE>|<CONT>|<PARA>')
# These do not move the cursor
SILENT = ('text_start', 'text_pause', 'text_sound', 'text_promptbutton')

problems = []


class Font:
	def __init__(self):
		quoted = re.findall(r'^\s*charmap "([^"]+)", *\$([0-9a-f]+)', read(CHARMAP), re.M)
		self.ids = {char: int(value, 16) for char, value in quoted}
		self.token = re.compile('|'.join(map(re.escape, sorted(self.ids, key=len, reverse=True))) + '|.')
		self.widths = [w for path in FONT for w in self.read_widths(path)]
		self.inserts = {}
		self.used = Counter()

	@staticmethod
	def read_widths(path):
		"""Gray columns mark the unused right side of each tile, like in tools/vwf.c."""
		with Image.open(path) as image:
			image = image.convert('L')
			for y in range(0, image.height, 8):
				for x in range(0, image.width, 8):
					row = [image.getpixel((x + i, y)) for i in range(8)]
					yield next((i for i, shade in enumerate(row) if 0 < shade < 255), 8)

	def expand(self, text):
		"""Replace the characters that stand for a longer string."""
		return ''.join(self.inserts.get(char, char) for char in self.token.findall(text))

	def width(self, text):
		total = 0
		for char in self.token.findall(self.expand(text)):
			if char == '@':
				continue
			self.used[char] += 1
			value = self.ids[' ' if char == '¯' else char] if char in self.ids else -1
			if value < self.ids[' ']:
				raise ValueError(f'{char} has no narrow glyph')
			total += self.widths[value - self.ids[' ']]
		return total

	def widest(self, texts):
		return max(texts, key=self.width)


def set_inserts(font):
	"""Fill in what the n-grams and name characters print."""
	roster = load_roster()
	species = font.widest([row['digimon'] for row in roster if row['digimon']])
	typed = font.widest('ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz') * TYPED_LENGTH
	strings = dict(re.findall(r'^(\.\w+): *rawchar "([^"]*)@"', read(NGRAMS), re.M))
	order = re.findall(r'^\tdr (\.\w+)', read(NGRAMS), re.M)
	chars = {value: char for char, value in font.ids.items()}
	first = font.ids['#']
	for i, name in enumerate(order):
		font.inserts[chars[first + i]] = strings.get(name, typed)
	for name in ('<USER>', '<TARGET>'):
		font.inserts[name] = 'Foe ' + species
	classes = re.findall(r'^\tli "([^"]*)"', read('data/trainers/class_names.asm'), re.M)
	trainers = re.findall(r'^\tdef_trainer \w+, *"([^"]*)"', read('data/trainers/parties.asm'), re.M)
	font.inserts['<CLASS>'] = font.expand(font.widest(classes))
	font.inserts['<TRAINER>'] = font.widest(trainers)
	font.inserts['<ENEMY>'] = font.inserts['<CLASS>'] + ' ' + font.inserts['<TRAINER>']
	return species


def all_names():
	"""Every name that a string buffer could hold, apart from those of Digimon, people, and partner items."""
	return [name for path in NAMES for name in re.findall(r'\b(?:li|rawchar) "([^"@]+)', read(path))
		if not PARTNER_ITEM.match(name)]


def contact_names():
	"""The trainers who send mail. Their constants are their names and a number."""
	trainers = re.findall(r'^\tphone (?!TRAINER_NONE)\w+, +([A-Z]+)\d+,', read('data/phone/phone_contacts.asm'), re.M)
	return [name.capitalize() for name in trainers]


class Line:
	"""A line of a message, as far as it has been printed."""
	def __init__(self, path='', number=0, text='', wrap=False, wrapped=False):
		self.path, self.number, self.text = path, number, text
		self.wrap = wrap  # the game is still measuring this text
		self.wrapped = wrapped  # there was a `wrap` earlier in the paragraph

	def add(self, path, number, text):
		start = (self.path, self.number, self.text + text) if self.text else (path, number, text)
		return Line(*start, self.wrap, self.wrapped)

	def stop(self):
		"""Go on past something that the game can't look beyond."""
		return Line(self.path, self.number, self.text, 'stopped' if self.wrap else False, self.wrapped)


class Checker:
	def __init__(self, font, species, other):
		self.font, self.species, self.other = font, species, other
		self.files, self.labels, self.done, self.shown = {}, {}, {}, set()
		# Endings that change the word instead of adding to it grow less
		self.plural = max((new.removeprefix(old) for old, new in
			re.findall(r'^\tplural "([^"]*)", *"([^"]*)"', read('data/text/plural_table.asm'), re.M)
			if new.startswith(old)), key=font.width)
		self.numbers = {}

	def load(self, path):
		scope, lines = '', []
		for i, line in enumerate(read(path).splitlines()):
			label = LABEL.match(line)
			if label:
				scope = label[1] or scope
				self.labels[scope + (label[2] or '')] = path, i
				line = line[label.end():].lstrip(':')
			lines.append((scope, line.strip()))
		self.files[path] = lines

	def constant(self, name):
		if name not in self.numbers:
			command = ['git', 'grep', '-hE', rf'^DEF {name} +EQU +[0-9]+', '--', 'constants', 'maps', 'engine']
			found = subprocess.run(command, capture_output=True, text=True, check=False).stdout
			self.numbers[name] = found.split()[3] if found else '000'
		return self.numbers[name]

	def finish(self, lines):
		for line in lines:
			if line.text:
				self.done[line.path, line.number, line.text] = self.width(line)

	def width(self, line):
		try:
			return self.font.width(line.text)
		except ValueError as error:
			problems.append(f'{line.path}:{line.number}: {error}: {line.text}')
			return 0

	def print_string(self, path, number, kind, args, lines):
		if kind not in ('text', 'done', 'prompt'):
			self.finish(lines)
			wrapped = kind != 'para' and any(line.wrapped for line in lines)
			if wrapped and kind != 'wrap':
				problems.append(f'{path}:{number}: `{kind}` after a `wrap` in the same paragraph')
			lines = [Line(path, number, '', kind == 'wrap', wrapped or kind == 'wrap')]
		args = re.sub(r'STRFMT\(("[^"]*")[^"]*\)', lambda m: m[1].replace('%d', '000'), args)
		text = ''.join(QUOTED.findall(ARGS.match(args)[0]))
		text = re.sub(r'\{d:(\w+)\}', lambda m: self.constant(m[1]), text)
		first, *rest = BREAK.split(self.font.expand(text))
		if first and any(line.wrap == 'stopped' for line in lines):
			problems.append(f'{path}:{number}: the `wrap` before this can\'t measure it: {first}')
		lines = [line.add(path, number, first) for line in lines]
		for part in rest:
			self.finish(lines)
			lines = [Line(path, number, part)]
		return lines

	def print_command(self, scope, name, args, lines):
		"""Return the text that a command prints, or the lines after another block."""
		args = [arg.strip() for arg in args.split(',')]
		if name == 'text_ram':
			if (scope, args[0]) in SHORT:
				text = SHORT[scope, args[0]]
				return self.font.inserts.get(text, text)
			if MAIL_SENDER[0].match(scope) and args[0] == MAIL_SENDER[1]:
				return self.font.widest(contact_names())
			if (scope, args[0]) in PARTNER_ITEM_TEXTS:
				self.shown.add((scope, args[0]))
				names = re.findall(r'\bli "([^"]+)"', read('data/items/key_names.asm'))
				return self.font.widest([*names, self.other])
			return self.species if SPECIES.search(args[0]) else self.other
		if name == 'text_decimal':
			return '0' * int(args[2])
		if name == 'text_today':
			return WEEKDAY
		if name == 'text_plural':
			return self.plural
		if name in ('text_far', 'text_farend'):
			return [line.stop() for line in self.run_label(scope, args[0], [line.stop() for line in lines])]
		return ''

	def run_label(self, scope, label, lines):
		start = self.labels.get(scope + label if label.startswith('.') else label)
		return self.run(*start, lines)[1] if start else [Line()]

	def run_asm(self, path, i, lines):
		"""Follow the texts that code in the middle of a message can carry on with."""
		lines = [line.stop() for line in lines]
		routine = self.files[path][i - 1][0]
		for scope, line in self.files[path][i:]:
			if scope != routine or STRING.match(line) or COMMAND.match(line):
				return
			found = re.match(r'ld hl, (\.?\w+)$', line)
			if found and any(line.text for line in lines):
				self.finish(self.run_label(scope, found[1], lines))

	def run(self, path, i, lines):
		"""Print a message from its first line. Return the line after it and the unfinished text."""
		source, branches = self.files[path], []
		while i < len(source):
			scope, line = source[i]
			i += 1
			string, command = STRING.match(line), COMMAND.match(line)
			if string:
				lines = self.print_string(path, i, string[1], string[2], lines)
				if string[1] in ('done', 'prompt'):
					self.finish(lines)
					lines = [Line()]
					break
			elif command and command[1] == 'text_end':
				break
			elif command and command[1] == 'text_asm':
				self.run_asm(path, i, lines)
				break
			elif command and command[1] not in SILENT:
				printed = self.print_command(scope, command[1], command[2], lines)
				if isinstance(printed, str) and printed and any(
						part.wrap == 'stopped' or part.wrap and command[1] == 'text_today' for part in lines):
					problems.append(f'{path}:{i}: the `wrap` before this can\'t measure it: {line}')
				lines = [part.add(path, i, printed) for part in lines] if isinstance(printed, str) else printed
				if command[1] == 'text_farend':
					break
			elif re.match(r'if\b', line):
				branches.append((lines, []))
			elif branches and re.match(r'(else|elif)\b', line):
				start, ends = branches.pop()
				branches.append((start, ends + lines))
				lines = start
			elif branches and line.startswith('endc'):
				lines = branches.pop()[1] + lines
			elif line and not line.startswith(';') and not command:
				break
		return i, lines

	def run_file(self, path):
		i = 0
		while i < len(self.files[path]):
			line = self.files[path][i][1]
			if STRING.match(line) or COMMAND.match(line):
				i, lines = self.run(path, i, [Line()])
				self.finish(lines)
			else:
				i += 1


def check_descriptions(font):
	"""Each one is a `text` and at most one `next`."""
	for kind in 'items', 'moves', 'abilities':
		path = DESCRIPTIONS.format(kind)
		number, lines = 0, []
		for i, line in enumerate(read(path).splitlines(), 1):
			string = STRING.match(line.strip())
			if string and string[1] == 'text':
				number, lines = i, []
			if string and string[2]:
				lines += QUOTED.findall(string[2])
			if string and string[1] not in ('text', 'next', 'done'):
				problems.append(f'{path}:{i}: `{string[1]}` in a description')
			if not string or string[1] != 'done':
				continue
			if len(lines) > 2:
				problems.append(f'{path}:{number}: {len(lines)} lines')
			words = font.token.findall(font.expand(' '.join(lines)))
			if kind == 'abilities' and wrap(words, DEX_COLUMNS) > 2:
				problems.append(f'{path}:{number}: too long for the Pokédex: {" ".join(lines)}')


def check_lists(font):
	names = [(path, name, room) for path, room in LISTS for name in re.findall(r'^\tli "([^"]*)"', read(path), re.M)]
	for path, name, room in names + [('planned', name, room) for room in PLANNED for name in PLANNED[room]]:
		if font.width(name) > room:
			problems.append(f'{path}: {name} is {font.width(name)} pixels wide, but lists have {room}')


def check_labels(font):
	"""Labels in the party menu say how many cells they have."""
	path = 'engine/pokemon/party_menu.asm'
	labels = re.findall(r'^\tparty_label [^,]+, ([^,]+), "([^"]*)@"', read(path), re.M)
	if not labels:
		problems.append(f'{path}: no labels found')
	for cells, label in labels:
		cells = int(cells) if cells.isdigit() else int(re.search(rf'^DEF {cells} EQU (\d+)',
			read('constants/text_constants.asm'), re.M)[1])
		if font.width(label) - 1 > cells * 8:
			problems.append(f'{path}: {label} does not fit in {cells} cells')
	numbers = read_numbers()
	for path, pattern, cells in LABELS:
		labels = re.findall(pattern, read(path), re.M)
		if not labels:
			problems.append(f'{path}: no labels like {pattern}')
		for label in labels:
			room, label = (numbers.get(cells, cells), label) if cells else (int(label[0]), label[1])
			if font.width(label) - 1 > room * 8:
				problems.append(f'{path}: {label} does not fit in {room} cells')


def check_evo_texts(font):
	"""Both lines on the Evo page of the Digivice have room for the widest names."""
	path = 'data/pokedex_evo.asm'
	cells = int(re.search(r'^DEF EVO_TEXT_CELLS EQU (\d+)', read('engine/pokedex/evo.asm'), re.M)[1])
	length = int(re.search(r'^DEF EVO_TEXT_LENGTH EQU (\d+)', read('constants/pokedex_constants.asm'), re.M)[1])
	species = font.widest(re.findall(r'rawchar "([^"@]+)@*"', read('data/pokemon/names.asm')))
	keys = re.findall(r'\bli "([^"]+)"', read('data/items/key_names.asm'))
	items = {'.Name': font.widest([species, *keys]), '.UseCrest': font.widest([key for key in keys if key.startswith('Crest')])}
	fill = {'EVOTEXT_LEVEL': '60', 'EVOTEXT_WINS': '100', 'EVOTEXT_NAME': species, 'EVOTEXT_MEMBER': species}
	lines = re.findall(r'^(\.\w+): db (.*@")$', read(path), re.M)
	if not lines:
		problems.append(f'{path}: no texts found')
	for label, line in lines:
		fill['EVOTEXT_NAME'] = items.get(label, species)
		text = ''.join(quoted or fill[name] for quoted, name in re.findall(r'"([^"]*)"|(\w+)', line)).rstrip('@')
		if font.width(text) - 1 > cells * 8 or len(text) >= length:
			problems.append(f'{path}: {text} does not fit in {cells} cells')


def check_yes_no(font):
	"""Every style of the regular font has the same narrow words in place of some letters."""
	constants = read('constants/text_constants.asm')
	with Image.open(FONT[1]) as image:
		letters = image.convert('L')
	for word in 'Yes', 'No':
		first = int(re.search(rf'^DEF {word.upper()}_TILE +EQU \$(\w+)', constants, re.M)[1], 16) - 0x80
		wanted, x = Image.new('L', (16, 8), 255), 0
		for char in word:
			i, width = font.ids[char] - 0x80, font.width(char)
			wanted.paste(letters.crop((i % 16 * 8, i // 16 * 8, i % 16 * 8 + width, i // 16 * 8 + 8)), (x, 0))
			x += width
		wanted = wanted.point(lambda shade: 0 if shade == 0 else 255)
		for path in REGULAR_FONTS:
			with Image.open(path) as image:
				shown = image.convert('L').crop((first % 16 * 8, first // 16 * 8, first % 16 * 8 + 16, first // 16 * 8 + 8))
			if shown.tobytes() != wanted.tobytes():
				problems.append(f'{path}: {word!r} is not as in {FONT[1]}')


def check_lost_letters():
	"""The letters that "Yes" and "No" replace are only left in the narrow font, so only messages can have them."""
	constants, charmap = read('constants/text_constants.asm'), read('constants/charmap.asm')
	lost = set()
	for word in 'YES_TILE', 'NO_TILE':
		first = int(re.search(rf'^DEF {word} +EQU \$(\w+)', constants, re.M)[1], 16)
		lost |= {first, first + 1}
	found = {char for char, code in re.findall(r'^\tcharmap "(.+?)", +\$(\w\w)', charmap, re.M) if int(code, 16) in lost}
	if len(found) != len(lost):
		problems.append(f'the letters in the place of Yes and No are {found}')
	letters = re.compile('[' + ''.join(found) + ']')
	messages = 0
	for path in sorted(Path('.').glob('**/*.asm')):
		if path == Path('constants/charmap.asm'):
			continue
		for number, line in enumerate(read(path).splitlines(), 1):
			if not any(letters.search(string) for string in re.findall(r'^[^;"]*"[^"]*"|(?<=,)[^;"]*"[^"]*"|\'[^\']\'', line)):
				continue
			if path.parts[0] == 'maps' and re.match(r'\t(text|line|cont|para) "', line):
				messages += 1
			else:
				problems.append(f'{path}:{number}: {line.strip()} has letters that only messages can show')
	if not messages:
		problems.append('no messages with the letters in the place of Yes and No were found')


def check_start_menu(font):
	"""Whatever the player has, the start menu can't share tiles with the save box or a message on top of it."""
	constants, menu = read('constants/text_constants.asm'), read('engine/menus/start_menu.asm')
	values = {}
	for name, value in re.findall(r'^DEF (\w+) +EQU ([^;\n]+)', constants, re.M):
		try:
			values[name] = eval(value.replace('$', '0x'), {}, values)
		except (NameError, SyntaxError):
			pass
	items = re.findall(r'^\tconst STARTMENUITEM_(\w+)', menu, re.M)
	strings = re.findall(r'^\tdw StartMenu_\w+, +\.(\w+)', menu, re.M)
	cells = [[eval(value, {}, values) for value in row.split(',')]
		for row in re.search(r'^\.Cells:\n\ttable_width 3\n((?:\tdb .*\n)+)', menu, re.M)[1].replace('\tdb ', '').splitlines()]
	if not len(items) == len(strings) == len(cells):
		problems.append('engine/menus/start_menu.asm: the entries do not match their cells')
		return
	room = {}
	for item, string, row in zip(items, strings, cells):
		text = re.search(rf'^\.{string}: +db "([^"@]*)@"', menu, re.M)[1]
		room[item] = row
		if font.width(text) - 1 > row[0] * 8:
			problems.append(f'engine/menus/start_menu.asm: {text} does not fit in {row[0]} cells')
	line = range(values['NARROW_TEXT_TILE'], values['NARROW_TEXT_TILE'] + 36)
	labels, time = values['SAVE_BOX_LABEL_TILE'], values['SAVE_BOX_TIME_TILE']
	allowed = {*range(values['NARROW_TEXT_TILE'], values['NARROW_MAP_TILE'] + 16),
		*range(values['NARROW_MAP_TILE_2'], values['NARROW_MAP_TILE_2'] + 9)}
	for mode, pokedex, party, gear in product(('map', 'link', 'contest'), *[(False, True)] * 3):
		if not party and (pokedex and gear or mode != 'map'):
			continue
		shown = ['POKEDEX'] * pokedex + ['POKEMON'] * party + ['PACK'] * (mode == 'map') + ['POKEGEAR'] * gear + ['STATUS']
		shown += {'map': ['SAVE'], 'link': [], 'contest': ['QUIT']}[mode] + ['OPTION', 'EXIT']
		where = {}  # the place of every tile
		for row, item in zip(range(4 if mode == 'contest' else 2, 18, 2), shown):
			count, *first = room[item]
			first = first[mode == 'contest']
			if row == 10 and item in ('SAVE', 'OPTION', 'EXIT'):
				first = (labels + 8 if mode == 'link' or not pokedex else
					values['CONTEST_MENU_TILE'] + 8 if mode == 'contest' else values['START_MENU_ROW_10_TILE'])
			for i in range(count):
				if first + i in where or first + i not in allowed:
					problems.append(f'start menu: {item} has a tile that is taken, in {mode} with {shown}')
				where[first + i] = row, 12 + i, item
			if row in (14, 16) and first - 11 in (values['NARROW_TEXT_TILE'] + i for i in (0, 18, 20, 38)):
				problems.append(f'start menu: {item} looks like part of a message')
		if mode == 'link':
			continue
		box = {*range(labels, labels + (12 if pokedex else 8)), *range(time, time + 3)} if mode == 'map' else set()
		for tile, (row, col, item) in where.items():
			if row < 12 and not (mode == 'map' and row < 10 and col < 16) and (tile in line or tile in box):
				problems.append(f'start menu: {item} is in sight, but its tiles are used again, in {mode} with {shown}')


def check_menus(font):
	"""Menus with narrow entries need room in their tiles, and the entries have to end before any price."""
	constants = read('constants/text_constants.asm')
	sets = re.findall(r'^\tconst MENU_TILES_(\w+)', constants, re.M)
	table = re.search(r'^NarrowMenuTiles:\n(?:;.*\n)?\ttable_width 4\n((?:\tdb .*\n)+)', read('engine/gfx/narrow_text.asm'), re.M)[1]
	room = {name: [int(size) for size in row.split(',')[1::2]] for name, row in zip(sets, table.splitlines())}
	tiles = read_numbers()
	for name, row in zip(sets, table.splitlines()):
		line = tiles['NARROW_PC_TEXT_TILE' if name == 'BILLS_PC' else 'NARROW_TEXT_TILE']
		line = {*range(line, line + 36)}
		used = []
		for first, size in re.findall(r'(\w+), +(\d+)', row.removeprefix('\tdb ')):
			used += range(tiles.get(first, 0), tiles.get(first, 0) + int(size))
		if font.ids[' '] in used or line & {*used} or len(used) != len({*used}) or max(used) > 0xff:
			problems.append(f'the tiles of MENU_TILES_{name} are taken')

	def check(where, kind, items):
		used = [0, 0]
		for item in items:
			name = item.split('  ')[0]
			if name[:1] in '×1234567890 ':
				continue
			cells = -(-(font.width(name) - 1) // 8)
			if len(name) > SCREEN_COLUMNS - 2:
				problems.append(f'{where}: {name!r} is too long for a menu')
			if name != item and cells > len(name):
				problems.append(f'{where}: {name!r} runs into what comes after it')
			for i, size in enumerate(room[kind]):
				if used[i] + cells <= size:
					used[i] += cells
					break
			else:
				problems.append(f'{where}: no tiles left for {name!r} in a menu with {", ".join(items)}')

	rooms = set(re.findall(r'^\tmap (\w+), \w+, (?:INDOOR|GATE),', read('data/maps/maps.asm'), re.M))
	menus = r'\tdb (\d+)(?: ; items)?\n((?:\t;.*\n|\tdb "[^"]*@".*\n)+)'
	for path in [*sorted(str(path) for path in Path('maps').glob('*.asm')), *MENU_FILES]:
		text = re.sub(r'^\.(\w+)Strings:$', '', read(path), flags=re.M)
		found = re.findall(menus, text)
		if path in MENU_FILES and not found:
			problems.append(f'{path}: no menus found')
		for count, items in found:
			items = [re.sub(r'\{d:\w+\}', '9999', item) for item in re.findall(r'^\tdb "([^"]*)@"', items, re.M)]
			check(path, MENU_FILES.get(path) or ('ROOM' if Path(path).stem in rooms else 'MAP'), items[:int(count)])
	if 'PewterMuseumOfScience1F' not in rooms:
		problems.append('the fossils need a room')
	pc, player = read('engine/events/pokecenter_pc.asm'), 'W' * 7
	top = [item.replace('<PLAYER>', player) for item in re.findall(r'^\.String_\w+: +db "([^"]*)@"', pc, re.M)]
	own = re.findall(r'^\.\w+: +db "([^"]*)@"', pc.split('PlayersPCMenuPointers:')[1], re.M)
	decorations = re.findall(r'^\.\w+: +db "([^"]*)@"', read('engine/overworld/decorations.asm').split('.category_pointers:')[1], re.M)
	check('the PC', 'PC', top)
	check('the PC of the player', 'PLAYER_PC', [item for item in own if item != 'Log Off'])
	check('the decorations', 'PC', decorations[:8])
	check('the stats', 'MAP', re.findall(r'^\tdb "([^"]*)@"', read('engine/pokemon/move_mon.asm').split('.MenuHeader:')[1], re.M)[:6])
	words = re.findall(r'^\tdb "([^"]*)@"', read('maps/EarlsPokemonAcademy.asm').split('.Text:')[1], re.M)[:6]
	check('the blackboard', 'ROOM', words)
	if words[-1:] != ['Quit'] or any(font.width(word) - 1 > 4 * 8 for word in words):
		problems.append('the words of the blackboard are too long, or were not found')
	boxes = read('engine/pc/bills_pc_ui.asm')
	entries = re.findall(r'^\tconst (BOXMENU_\w+)', boxes + read('constants/pc_constants.asm'), re.M)
	names = re.findall(r'^\tdb "([^"]*)@"', boxes.split('\nBillsPC_MenuStrings:')[1].split('\n\n')[0], re.M)
	menus = [re.findall(r'BOXMENU_\w+', menu) for menu in re.findall(r'^\.\w+\n\tdb \d+\n((?:\tdb BOXMENU_\w+\n)+)\tdb -1', boxes, re.M)]
	if len(menus) != 6 or len(names) != len(entries):
		problems.append(f'the menus of the boxes were not found: {len(menus)}, {names}, {entries}')
	for menu in menus:
		check('the boxes', 'BILLS_PC', [names[entries.index(entry)] for entry in menu])
	lures = re.findall(r'^\tdb "([^"]+)@"', read('engine/menus/lure_menu.asm'), re.M)
	check('the lures', 'MAP', lures)
	if not (len(top), len(own), len(decorations), len(lures)) == (5, 7, 8, 3):
		problems.append('the entries of a menu were not found')
	options = read('data/mon_menu.asm')
	names = ['', *re.findall(r'^\tli "([^"]*)"', read('data/moves/names.asm'), re.M)]
	numbers = re.findall(r'^\tconst (\w+)', read('constants/move_constants.asm'), re.M)
	field = [names[numbers.index(move)] for move in re.findall(r'MONMENU_FIELD_MOVE, \w+, +(\w+)', options)]
	field.sort(key=font.width, reverse=True)
	check('the party', 'SCREEN', field[:4] + ['Summary', 'Switch', 'Item', 'DNA'])


def check_summary(font, species):
	"""Every text on the summary screen has room in its cells, and those of a page are all different tiles."""
	path, folder = 'constants/summary_constants.asm', 'engine/pokemon/summary/'
	constants = {'TEXTBOX_INNERW': 18, 'NUM_MOVES': 4}
	value = lambda text: eval(re.sub(r'\$(?=[0-9A-Fa-f])', '0x', text), {}, constants)
	pages, page, used = [], None, 0
	for line in read(path).splitlines():
		if match := re.match(r'DEF (SUMMARY_\w+) +EQU +([^;%]+)$', line.split(' ;')[0]):
			constants[match[1]] = value(match[2])
		elif match := re.match(r'\trsset ([^;]+)', line):
			start = '_RS' not in match[1]
			constants['_RS'] = value(match[1])
			if start:
				page = {}
				pages.append((constants['_RS'], page))
		elif match := re.match(r'\tsummary_cells (\w+), (.+)', line):
			constants[f'SUMMARY_CELLS_{match[1]}'] = page[match[1]] = value(match[2])
			constants[f'SUMMARY_TILE_{match[1]}'] = constants['_RS']
			constants['_RS'] += page[match[1]]
		elif match := re.match(r'\tend_summary_page (.+)', line):
			used += 1
			if constants['_RS'] > value(match[1]) or constants['_RS'] > 0x100:
				problems.append(f'{path}: too much text on the page with {", ".join(page)}')
	if used != len(pages) or not pages:
		problems.append(f'{path}: {len(pages)} pages start, but {used} end')
	cells = {name: count for _, page in pages for name, count in page.items()}
	files = {name: read(f'{folder}{name}_page.asm') for name in ('pink', 'blue', 'green', 'orange', 'egg')}
	# No letter may be left that isn't in one of these, because the text has taken its tile.
	taken = range(constants['SUMMARY_TILE_TEXT'], constants['SUMMARY_TILE_TEXT'] + constants['SUMMARY_TEXT_TILES'])
	for name, text in [*files.items(), ('screen', read('engine/pokemon/summary_screen.asm'))]:
		for char in re.findall(r"'([^']+)'", re.sub(r';.*', '', text)):
			if font.ids.get(char, 0) in taken:
				problems.append(f'summary, {name}: {char!r} is no longer in the font')

	def strings(page, label):
		found = re.search(rf'^\.{label}:?\n?((?:\t(?:db|next1?)? *"[^"]*"\n)+|\tdb +"[^"]*"\n)', files[page], re.M)
		if not found:
			problems.append(f'summary, {page}: no string {label}')
			return ['']
		return [string.rstrip('@') for string in QUOTED.findall(found[1])]

	names = lambda path, start='li': re.findall(rf'^(?:\w+: +)?\t? *{start} +"([^"@]*)@?"', read(path), re.M)
	one = lambda page, label: strings(page, label)[0]
	nickname = 'W' * 10
	natures = re.findall(r'^\.\w+: +db "([\w-]+)@"', read('data/natures.asm'), re.M)
	character = re.findall(r'"([^"]*?)@?"', read('data/characteristics.asm'))
	landmarks = re.findall(r'rawchar "([^"@]*)@"', read('data/maps/landmarks.asm'))
	times = re.findall(r'^(?:NITE|MORN|DAY|EVE)_String: +db "([^"]*)@"', read('engine/rtc/timeset.asm'), re.M)
	level = one('orange', 'str_level')
	texts = {
		'NUMBER_LABEL': [one('pink', 'NumberStr')],
		'NICKNAME': [nickname],
		'SPECIES': [one('pink', 'SpeciesStr') + species],
		'OT': [one('pink', 'OTStr') + nickname, one('pink', 'Rental_OT')],
		'ID_LABEL': [one('pink', 'IDStr')],
		'EXP_LABEL': [one('pink', 'ExpPointStr')],
		'LEVEL_UP_LABEL': [one('pink', 'LevelUpStr')],
		'TO_LABEL': [one('pink', 'ToStr')],
		'HP_LABEL': [one('blue', 'HPString')],
		'STAT_LABELS': strings('blue', 'StatStrings'),
		'NAME': [*names('data/abilities/names.asm', 'rawchar'), *names('data/items/names.asm'), *PLANNED[112], one('green', 'NoHeldItemString')],
		'MOVES': [*names('data/moves/names.asm'), MOVE, one('green', 'NoMoveString')],
		'NATURE_LABEL': [one('orange', 'NatureString')],
		'NATURE': natures,
		'CHARACTER_LABEL': [one('orange', 'CharacterString')],
		'CHARACTER': character,
		'MET': [time + how for time in times for how in (one('orange', 'str_hatched'), one('orange', 'str_traded'))],
		'LOCATION': [*landmarks, one('orange', 'battle_factory'), one('orange', 'event')],
		'EGG_NUMBER': [one('egg', 'NoString')],
		'EGG_NAME': [one('egg', 'EggString')],
		'EGG_OT': [one('egg', 'OTString')],
		'EGG_ID': [one('egg', 'IDString')],
		'EGG_STATUS': [line for label in ('Soon', 'Close', 'MoreTime', 'ALotMoreTime') for line in strings('egg', f'{label}String')],
	}
	for name in cells.keys() ^ {*texts, 'DESCRIPTION'}:
		problems.append(f'{path}: {name} is not checked, or has no cells')
	if min(len(character), len(landmarks), len(names('data/abilities/names.asm', 'rawchar'))) < 30 or len(natures) != 26 or len(times) != 4:
		problems.append('the names on the summary screen were not found')
	if len(texts['STAT_LABELS']) != 5 or len(texts['EGG_STATUS']) != 8:
		problems.append('the labels on the summary screen were not found')
	for name, found in texts.items():
		for text in found:
			if font.width(text) - 1 > cells.get(name, 0) * 8:
				problems.append(f'summary: {text} does not fit in the {cells.get(name)} cells of {name}')
	for time in times:  # then the level in the regular font
		if -(-font.width(time + level) // 8) + 4 > cells['MET']:
			problems.append(f'summary: no room for the level after {time + level}')


def check_move_screen(font):
	"""Moves, and the nickname above them, have room on the screen that lists them, each in tiles of their own."""
	found = re.findall(r'^DEF MOVE_SCREEN_(\w+) +EQU +([^;\n]+)', read('constants/text_constants.asm'), re.M)
	sizes = {}
	for name, value in found:
		sizes[name] = eval(value.replace('$', '0x').replace('MOVE_SCREEN_', ''), {}, sizes)
	sets = [(sizes[name], count) for name, count in
		(('TILE', 4 * sizes['CELLS']), ('TILE_2', 4 * sizes['CELLS']), ('NICKNAME_TILE', sizes['NICKNAME_CELLS']), ('PP_TILE', sizes['PP_CELLS']))]
	for (first, count), (after, _) in zip(sets, [*sets[1:], (font.ids[' '], 1)]):
		if first + count > after:
			problems.append(f'move screen: the tiles from ${first:02x} overlap those from ${after:02x}')
	if sizes['NAME_X'] + sizes['CELLS'] >= sizes['PP_X']:
		problems.append('move screen: names can touch the PP beside them')
	if sizes['PP_X'] + len('12/30') > 19:
		problems.append('move screen: the PP is on top of the border')
	moves = re.findall(r'^\tli "([^"@]*)', read('data/moves/names.asm'), re.M)
	heading = re.search(r'^String_PP:\n\tdb "([^"@]*)@"', read('engine/pokemon/mon_menu.asm'), re.M)[1]
	if len(moves) < 250:
		problems.append('the names of the moves were not found')
	for text, cells in [*((move, sizes['CELLS']) for move in [*moves, MOVE]), ('W' * 10, sizes['NICKNAME_CELLS']), (heading, sizes['PP_CELLS'])]:
		if font.width(text) - 1 > cells * 8:
			problems.append(f'move screen: {text} does not fit in {cells} cells')


def check_boxes(font, species):
	"""Everything in Bill's PC has tiles of its own, and the longest names fit."""
	path, size = "Bill's PC", lambda name: numbers['BOX_' + name]
	numbers = read_numbers()
	for text, cells in ((species, 'MON_NAME_CELLS'), ('/' + species, 'MON_NAME_CELLS'), ('W' * 10, 'MON_NAME_CELLS'),
			('W' * 8, 'NAME_CELLS'), ('W' * 8, 'LIST_CELLS'), ('Cancel', 'LIST_CELLS')):
		if font.width(text) - 1 > size(cells) * 8:
			problems.append(f'{path}: {text} does not fit in {size(cells)} cells')
	# Bank 0 has the frame of message boxes from $79 on, and the gender and shiny symbols up to $44.
	title = range(size('NAME_TILE'), size('NAME_TILE') + size('NAME_CELLS'))
	names = range(size('MON_NAME_TILE'), size('MON_NAME_TILE') + 2 * size('MON_NAME_CELLS'))
	rows = range(size('LIST_TILE'), size('LIST_TILE') + (size('LIST_ROWS') + 1) * size('LIST_CELLS'))
	for first, second in ((title, names), (title, rows), (range(0x45), title), (names, range(0x79, 0x80)), (rows, range(0x79, 0x80))):
		if {*first} & {*second}:
			problems.append(f'{path}: tiles from ${first[0]:02x} overlap those from ${second[0]:02x}')
	if numbers['MAX_NARROW_LIST_NAMES'] <= size('LIST_ROWS'):
		problems.append(f'{path}: there are not enough slots for the lists')


def check_decorations(font, species):
	"""Lists of decorations have room for any Digimon as a doll, and their tiles don't overlap."""
	numbers, text = read_numbers(), read('engine/gfx/narrow_text.asm')
	words = re.findall(r'^\tli "([^"]*)"', read('data/decorations/names.asm'), re.M)
	names = [word for word in words if word[0] != ' '] + [word + end for word in words for end in (' Bed', ' Carpet')
		if word[0] != ' ' and words.index(word) > words.index('Big ')]
	for name in [*names, f'{species} Doll', f'Big {species}']:
		if font.width(name) - 1 > numbers['DECO_LIST_CELLS'] * 8:
			problems.append(f'decorations: {name} does not fit in {numbers["DECO_LIST_CELLS"]} cells')
	slots = re.search(r'^\.DecorationTiles:\n(?:;.*\n)*\ttable_width 1\n((?:\tdb .*\n)+)', text, re.M)[1]
	slots = [int(slot, 16) for slot in re.findall(r'\$(\w+)', slots)]  # without the one in bank 0
	used = [tile for slot in slots for tile in range(slot, slot + numbers['DECO_LIST_CELLS'])]
	used += [font.ids[' '], *range(numbers['NARROW_TEXT_TILE'], numbers['NARROW_TEXT_TILE'] + 36)]
	used += [*range(numbers['DECO_MENU_TILE'], numbers['DECO_MENU_TILE'] + 10), *range(numbers['DECO_MENU_TILE_2'], numbers['DECO_MENU_TILE_2'] + 5)]
	if len(slots) != numbers['DECO_LIST_SLOTS'] - 1 or len({*used}) < len(used) or max(used) > 0xff:
		problems.append('decorations: the tiles of the names overlap each other, a menu, or a message')
	if numbers['CONTEST_VALUE_X'] + numbers['CONTEST_NAME_CELLS'] > 18:
		problems.append('contest: the name is on top of the border')
	names = re.findall(r'rawchar "([^"@]+)@*"', read('data/pokemon/names.asm'))
	for name in [species, *names]:
		if font.width(name) - 1 > numbers['CONTEST_NAME_CELLS'] * 8:
			problems.append(f'contest: {name} does not fit in {numbers["CONTEST_NAME_CELLS"]} cells')


def check_hud_names(font, species):
	"""The names beside the HP bars have room, and tiles that no text, menu or frame in a battle needs."""
	numbers, size = read_numbers(), lambda name: numbers['HUD_' + name]
	cells = size('NAME_CELLS')
	names = re.findall(r'rawchar "([^"@]+)@*"', read('data/pokemon/names.asm'))
	for name in [*names, species, 'Moon=Millenniummon', 'W' * (numbers['MON_NAME_LENGTH'] - 1)]:
		if font.width(name) - 1 > cells * 8:
			problems.append(f'battle: {name} does not fit in {cells} cells')
	first, rest = size('PLAYER_TILES'), cells - size('PLAYER_TILES')
	tiles = [*range(size('ENEMY_TILE'), size('ENEMY_TILE') + cells), *range(size('PLAYER_TILE'), size('PLAYER_TILE') + first),
		*range(size('PLAYER_TILE_2'), size('PLAYER_TILE_2') + rest)]
	chars = {font.ids[char]: char for char in font.ids if char not in ('<PLAYER>', '<RIVAL>')}
	needed = {font.ids[char] for char in 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789.-/%+×!?▶▷▼▲◀…┌─┐│┃└━┘'}
	needed |= {font.ids[char] for char in ('<LV>', '<BOLDH>', '<BOLDP>', '<BLACK>')}
	needed |= {*range(numbers['YES_TILE'], numbers['NO_TILE'] + 2)}
	if len({*tiles}) < 2 * cells or needed & {*tiles} or min(tiles) < 0x80:
		problems.append('battle: the tiles of the names overlap each other or letters that a battle needs')
	# Strings in the regular font. Everything in text commands is narrow.
	for path in sorted(glob.glob('engine/battle/**/*.asm', recursive=True)) + ['home/battle.asm']:
		for line in read(path).splitlines():
			for string in re.findall(r'^(?:\.?\w+:+)?\s*(?:db|next1?|ld (?:a|\[hl\]),) .*?["\']([^"\']+)["\']', line.split(';')[0]):
				for char in font.token.findall(string):
					if font.ids.get(char) in tiles and path != 'engine/battle/battle_transition.asm':
						problems.append(f'{path}: {char} is where the names beside the HP bars are')


def check_hall_of_fame(font, species):
	"""The names and headings in the Hall of Fame have room, and tiles that nothing else there needs."""
	path, numbers = 'engine/events/halloffame.asm', read_numbers()
	size = lambda name: numbers['FAME_' + name]
	code = read(path)
	names = re.findall(r'rawchar "([^"@]+)@*"', read('data/pokemon/names.asm'))
	strings = [(name, 'SPECIES', size('SPECIES_GAP')) for name in [*names, species, 'Moon=Millenniummon']]
	strings += [('/' + 'W' * (numbers['MON_NAME_LENGTH'] - 1), 'NICKNAME', 0), ('W' * TYPED_LENGTH, 'PLAYER', 0)]
	labels = re.findall(r'^\.(\w+):\n\tdb "([^"@]+)@"', code, re.M)
	strings += [(text, 'PLAYER' if label == 'PlayTime' else 'HEADING', 0) for label, text in labels]
	if len(labels) != 4:
		problems.append(f'{path}: {len(labels)} labels instead of 4')
	for text, place, gap in strings:
		if font.width(text) - 1 > size(place + '_CELLS') * 8 - gap:
			problems.append(f'{path}: {text} does not fit in {size(place + "_CELLS")} cells')
	needed = {font.ids[char] for char in '0123456789.:♂♀┌─┐│┃└━┘'} | {font.ids[char] for char in ('№', '<ID>', '<LV>', '▼')}
	# The page of the player is never on screen together with the others.
	for places in ('HEADING', 'SPECIES', 'NICKNAME'), ('PLAYER', 'PLAYER'):
		tiles, used = [], {}
		for place in places:
			first = size(place + '_TILE') + used.get(place, 0)
			used[place] = used.get(place, 0) + size(place + '_CELLS')
			tiles += range(first, first + size(place + '_CELLS'))
		if len({*tiles}) < len(tiles) or needed & {*tiles} or min(tiles) < 0x80:
			problems.append(f'{path}: the tiles of {", ".join(places)} overlap each other or regular letters')
	for string in re.findall(r"ld (?:a|\[hl\]), '([^']+)'", code):
		if string not in (' ', '@', '/') and font.ids[string] not in needed:
			problems.append(f'{path}: {string} may be where the names are')


def read_numbers():
	"""The numbers in the constants for text."""
	values = {'TEXTBOX_INNERW': 18}
	for name, value in re.findall(r'^DEF (\w+) +EQU ([^;\n]+)', read('constants/text_constants.asm'), re.M):
		try:
			values[name] = eval(value.replace('$', '0x'), {}, values)
		except (NameError, SyntaxError):
			pass
	return values


def check_battle_menu(font):
	"""The words in the command menus of battles have tiles that no message has, and don't touch what is next to them."""
	path, numbers = 'engine/battle/menu.asm', read_numbers()
	menus = re.findall(r'^\tbattle_menu_words (\d+), (\d+), (.+)', read(path), re.M)
	if len(menus) != 3:
		problems.append(f'{path}: {len(menus)} menus instead of 3')
	first, count = numbers['BATTLE_MENU_TILE'], numbers['BATTLE_MENU_TILES']
	if first < numbers['NARROW_PIC_TEXT_TILE'] + 36 or first < numbers['NARROW_TEXT_TILE'] + 36 or first + count > 0x100:
		problems.append(f'{path}: messages use the tiles of the menu')
	for left, right, words in menus:
		words = QUOTED.findall(words)
		cells = [-(-(font.width(word) - 1) // 8) for word in words]
		if sum(cells) > count:
			problems.append(f'{path}: {sum(cells)} tiles for {words}, but there are {count}')
		for i, (word, width) in enumerate(zip(words, cells)):
			# The cursor is in front of the second column, and a count of three cells comes after the balls.
			if int((left, right)[i % 2]) + width + 3 * (word == 'Ball') > (19, int(right) - 1)[i % 2 == 0]:
				problems.append(f'{path}: {word} is too long')


def check_options(font):
	"""Names and values of options have room in their cells, and no two of them have the same tiles."""
	numbers, edge = read_numbers(), 3
	for names, menu, kind in (('option_names', 'options_menu', ''), ('initial_option_names', 'initial_options_menu', 'INITIAL_')):
		size = lambda name: numbers[f'{kind}OPTIONS_{name}']
		names = re.findall(r'^\tdb "([^"]*)@"', read(f'data/options/{names}.asm'), re.M)
		text = read(f'engine/menus/{menu}.asm')
		count = int(re.search(r'^DEF NUM_\w*OPTIONS EQU (\d+)', text, re.M)[1])
		if len(names) != count:
			problems.append(f'{menu}: {len(names)} names for {count} options')
		for name in [*names, 'Done']:
			if font.width(name) - 1 > size('NAME_CELLS') * 8:
				problems.append(f'{menu}: {name} does not fit in {size("NAME_CELLS")} cells')
		# Other screens have empty cells in bank 1 too.
		tiles = [numbers['OPTIONS_NAME_TILE'] + i * size('NAME_CELLS') for i in range(count + 1)]
		tiles = [first + (0x80 - numbers['INITIAL_OPTIONS_NAME_TILE_2']) * (first >= numbers['INITIAL_OPTIONS_NAME_TILE_2']) for first in tiles]
		tiles = [tile for first in tiles for tile in range(first, first + size('NAME_CELLS'))]
		if max(tiles) >= numbers['NARROW_TEXT_TILE'] or font.ids[' '] in tiles or len({*tiles}) < len(tiles):
			problems.append(f'{menu}: the names use tiles of the description, or the blank one')
		if numbers['OPTIONS_VALUE_TILE'] < edge or numbers['OPTIONS_VALUE_TILE'] + count * size('VALUE_CELLS') > font.ids[' ']:
			problems.append(f'{menu}: the values use tiles of something else')
		if numbers['OPTIONS_NAME_X'] + size('NAME_CELLS') >= size('VALUE_X') or size('VALUE_X') + size('VALUE_CELLS') > 19:
			problems.append(f'{menu}: names, values and the edge touch each other')
		regular = re.search(r'^Options_Typeface:\n.*?(?=^\w)', text, re.M | re.S)
		regular = regular[0] if regular else ''
		values = re.findall(r'^\tdb "([^"{]*)@"', text.replace(regular, '') if regular else text, re.M)
		if len(values) < 5:
			problems.append(f'{menu}: the values were not found')
		for value in values:
			if font.width(value) - 1 > size('VALUE_CELLS') * 8:
				problems.append(f'{menu}: {value} does not fit in {size("VALUE_CELLS")} cells')
		styles = re.findall(r'^\tdb "([^"]*)@"', regular, re.M)
		if regular and (len(styles) != len(REGULAR_FONTS) or {len(style) for style in styles} != {19 - size('VALUE_X')}):
			problems.append(f'{menu}: the styles of the font have to fill their cells')


def check_map_tiles():
	"""No map may show the tiles that boxes on top of it use."""
	shown, has_pc, rooms = {}, set(), set()
	files, names = {}, []  # some maps look the same
	for name, file in re.findall(r'^(\w+)_BlockData:|INCBIN "(maps/\w+\.ablk)', read('data/maps/blocks.asm'), re.M):
		names += [name] if name else []
		if file:
			files.update(dict.fromkeys(names, file))
			names = []
	for name, tileset, kind in re.findall(r'^\tmap (\w+), TILESET_(\w+), (\w+)', read('data/maps/maps.asm'), re.M):
		if kind in ('INDOOR', 'GATE'):
			rooms.add(name)
		script = read(f'maps/{name}.asm')
		blocks = set(Path(files[name]).read_bytes())
		blocks |= {int(block, 16) for block in re.findall(r'changeblock .*, \$([0-9a-f]+)', script)}
		layout = [Path(f'data/tilesets/{tileset.lower()}_{part}.bin').read_bytes() for part in ('metatiles', 'attributes')]
		used = {block: {tile for tile, attr in zip(*(part[block * 16:block * 16 + 16] for part in layout)) if attr & 8}
			for block in blocks}
		if re.search(r'^\s*tilecoll .*\bPC\b', read(f'data/tilesets/{tileset.lower()}_collision.asm'), re.M):
			has_pc.add(tileset)
		shown.setdefault(tileset, {})[name] = set().union(*used.values())
	numbers = read_numbers()
	for name, count, where in MAP_TILES:
		first = numbers.get(name, name)
		for tileset in has_pc if where == 'PC' else [where] if where in shown else shown:
			for place, tiles in shown[tileset].items():
				if (where != 'ROOM' or place in rooms) and tiles & set(range(first, first + count)):
					problems.append(f'{place}: uses tiles from {name}')


def wrap(chars, columns):
	"""Count the lines that characters take when they break after spaces and hyphens."""
	lines, used, word = 1, 0, 0
	for char in chars + [' ']:
		if char not in ' -':
			word += 1
			continue
		word += char == '-'
		if used + word > columns:
			lines, used = lines + 1, 0
		used += word + (char == ' ')
		word = 0
	return lines


def find_problems(font, strict=False):
	"""Fill in the problems, and return the longest name and every line from the widest."""
	font = Font()
	species = set_inserts(font)
	checker = Checker(font, species, font.widest(all_names() + [species]) if strict else MOVE)
	paths = subprocess.check_output(['git', 'ls-files', 'data', 'engine', 'home', 'maps', '*.asm'], text=True)
	paths = sorted({path for path in paths.splitlines() if path.endswith('.asm')})
	for path in paths:
		checker.load(path)
	font.used.clear()
	for path in paths:
		if not MENUS.search(path):
			checker.run_file(path)
	for scope, buffer in sorted(PARTNER_ITEM_TEXTS - checker.shown):
		problems.append(f'{scope} no longer shows {buffer}, so update PARTNER_ITEM_TEXTS')
	check_descriptions(font)
	check_lists(font)
	check_labels(font)
	check_evo_texts(font)
	check_yes_no(font)
	check_lost_letters()
	check_start_menu(font)
	check_menus(font)
	check_summary(font, species)
	check_move_screen(font)
	check_battle_menu(font)
	check_options(font)
	check_boxes(font, species)
	check_decorations(font, species)
	check_hud_names(font, species)
	check_hall_of_fame(font, species)
	check_map_tiles()

	widest = sorted(checker.done.items(), key=lambda item: (-item[1], item[0]))
	for (path, number, text), width in widest:
		if width > MAX_WIDTH:
			problems.append(f'{path}:{number}: {width} pixels: {text}')
	return species, widest


def main():
	parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
	parser.add_argument('--top', type=int, default=0, metavar='N', help='also list the N widest lines')
	parser.add_argument('--strict', action='store_true',
		help='count every string from RAM as the widest name of any kind, instead of an 18-letter move')
	parser.add_argument('--chars', action='store_true', help='also list the characters that messages use')
	args = parser.parse_args()

	font = Font()
	species, widest = find_problems(font, args.strict)
	if args.top:
		for (path, number, text), width in widest[:args.top]:
			print(f'{path}:{number}: {width} pixels: {text}')
	if args.chars:
		print(' '.join(f'{char}:{count}' for char, count in sorted(font.used.items(), key=lambda c: font.ids[c[0]])))
	for problem in problems:
		print(problem)
	print(f'{len(widest)} lines, longest name {species}, {len(problems)} problems')
	raise SystemExit(bool(problems))


if __name__ == '__main__':
	main()
