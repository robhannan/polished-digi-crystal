#!/usr/bin/env python3
"""Move every species to the Digimon that docs/digimon/roster.csv gives its slot.

All names change in one pass, because slots shuffle: Caterpie's slot becomes
Minomon while Metapod's becomes Wormmon. Running it again does nothing.

- Species data (tables, labels, art folders) takes the slot's Digimon.
- World data (wild, trainers, maps, dialogue) takes the same Digimon, unless the
  roster marks the row slot-only. Those use the row's stand_in instead.
- Internal names that only contain a species name (cries, event flags, sprites,
  map labels) and place names are left alone.

Usage: python3 tools/digimon/rename.py
"""

import os
import re
import subprocess

import text_width
from roster import (LINE_WIDTH, CONSTANTS, label, load_roster, read, species_by_id, width, write)

WORLD = ('maps/', 'data/wild/', 'data/trainers/', 'data/battle_tower/', 'data/events/',
	'data/radio/', 'data/phone/', 'data/decorations/', 'engine/phone/')
SPECIES_DATA = ('data/pokemon/', 'gfx/pokemon/', 'gfx/pokemon.asm', 'gfx/minis_icons.asm')
ART = r'gfx/pokemon/|gfx/minis/|gfx/icons/|gfx/footprints/|data/pokemon/base_stats/'
# Song titles, credits and hidden NPC palette names keep their names.
SKIP = ('audio', 'data/music_player/', 'data/credits_script.asm', 'constants/sprite_data_constants.asm')
# Places keep their names, and so does the Edward Scissorhands pun.
KEEP = re.compile(r"Slowpoke Well|Diglett's(?:¯| )Cave|Edward Scizor")
# Shorter wording for Pokédex entries that a longer name pushes over six rows.
TRIM = {"one another's stashes": 'each other', 'It is said that': 'They say',
	'opponents as if they had been': 'foes as if'}
SPOKEN = {'NIDORAN_F': 'Nidoran♀', 'NIDORAN_M': 'Nidoran♂', 'FARFETCH_D': "Farfetch'd",
	'HO_OH': 'Ho-Oh', 'EXVEEMON': 'Ex-Veemon'}
FILE_REF = re.compile(r'.*\b(INCBIN|INCLUDE|SECTION|farbank)\b')
SPECIES_FORM = re.compile(r'\b(?!NO_FORM|PLAIN_FORM)[A-Z0-9_]+_FORM\b')
TEXT = re.compile(r'(\t+)(text|line|cont|para|page|next) +"(.*)"$')


def alternation(names):
	return '|'.join(map(re.escape, sorted(names, key=len, reverse=True)))


class Renamer:
	def __init__(self):
		self.roster = load_roster()
		by_digimon = {row['digimon']: row for row in self.roster}
		self.current = current = species_by_id()
		self.new, self.world = {}, {}
		for row in self.roster:
			old = current[int(row['id'], 16)]
			target = by_digimon[row['stand_in']] if row['stand_in'] else row
			if old != row['constant']:
				self.new[old] = row
				self.world[old] = target
		if not self.new:
			raise SystemExit('Every species already matches the roster.')
		names = alternation(self.new)
		self.const = re.compile(rf'(?<![A-Za-z0-9_])({names})(?![A-Za-z0-9_])')
		self.regional = re.compile(rf'(?<=abilities_for )({names})(?=_(?:ALOLAN|GALARIAN|HISUIAN)\b)')
		self.ability = re.compile(rf'\bABIL_({names})_(?!Z_)([A-Z_0-9]+)\b')
		self.labels = {label(name): name for name in self.new}
		self.label = re.compile(rf'(?<!Cry_)(?<![A-Za-z])({alternation(self.labels)})(?![a-z0-9]|_?Z)')
		self.spoken = {SPOKEN.get(name, label(name)): name for name in self.new}
		if 'NIDORAN_M' in self.new:
			self.spoken['Nidoran'] = 'NIDORAN_M'  # or NIDORAN_F, see convert
		self.speech = re.compile(rf'(?<![A-Za-z])({alternation(self.spoken)})(s?)(?=Tail|(?![A-Za-z]|-Z))')
		self.evolve = re.compile(rf'\b(EVOLVE_)({names})\b')
		self.path = re.compile(rf'({ART})({alternation(n.lower() for n in self.new)})(?=[_./])(?!_z\b)')
		self.abilities = self.load_abilities()
		# Labels defined with the species data can also be used elsewhere.
		self.shared = {}
		for path in tracked():
			if path.startswith(SPECIES_DATA) and path.endswith('.asm'):
				for name in re.findall(r'^(\w+)::?', read(path), re.M):
					new = self.species_label(name)
					if new != name:
						self.shared[name] = new

	def load_abilities(self):
		"""Constant (with any form suffix) -> its ability sets, one per build."""
		found = {}
		for path in tracked('data/pokemon/base_stats'):
			for name, slots in re.findall(r'\tabilities_for (\w+), *(.+)', read(path)):
				found.setdefault(name, []).append([s.strip() for s in slots.split(';')[0].split(',')])
		return found

	def matching_ability(self, old, ability, target_row):
		"""The stand-in's ability in the same slot, since it has a different set."""
		current = self.current[int(target_row['id'], 16)]
		targets = self.abilities[current]
		usable = [a for a in targets[0] if all(a in slots for slots in targets)]
		for slots in self.ability_sets(old):
			if ability in slots:
				match = targets[0][slots.index(ability)]
				return match if match in usable else usable[0]
		raise KeyError((old, ability))

	def ability_sets(self, name):
		return [slots for k, sets in self.abilities.items()
			if k == name or k.startswith(name + '_') for slots in sets]

	def species_label(self, text):
		return self.label.sub(lambda m: label(self.new[self.labels[m[1]]]['constant']), text)

	def path_name(self, m):
		return m[1] + self.new[m[2].upper()]['constant'].lower()

	# Species data

	def species_line(self, line, path):
		line = self.path.sub(self.path_name, line)
		line = self.ability.sub(lambda m: f"ABIL_{self.new[m[1]]['constant']}_{m[2]}", line)
		line = self.const.sub(lambda m: self.new[m[1]]['constant'], line)
		if path.startswith('data/pokemon/base_stats/'):
			line = self.regional.sub(lambda m: self.new[m[1]]['constant'], line)
		if path.startswith(SPECIES_DATA):
			code, comment = re.match(r'([^;]*)(.*)', line).groups()
			code = self.label.sub(lambda m: label(self.new[self.labels[m[1]]]['constant'])
				if not in_string(code, m.start()) or 'SECTION' in code else m[0], code)
			line = code + self.comment(comment)
		return line

	def comment(self, text):
		"""Comments use either spelling: Farfetch'd or FarfetchD."""
		names = {**self.labels, **self.spoken}
		pattern = rf'(?<![A-Za-z])({alternation(names)})(?![a-z]|[-_]?Z)'
		return re.sub(pattern, lambda m: label(self.new[names[m[1]]]['constant']), text)

	def species_name(self, line):
		m = re.match(r'(\s*rawchar ")([^"]*)(".*)', line)
		old = m and self.spoken.get(m[2].rstrip('@'))
		return m[1] + self.new[old]['ingame_name'].ljust(10, '@') + m[3] if old else line

	# World data

	def world_line(self, line, state):
		swapped = [m[1] for m in self.const.finditer(line.split(';')[0])]
		line = self.const.sub(lambda m: self.world[m[1]]['constant'], line)
		if swapped:
			state['mon'] = swapped[0]
			if self.new[swapped[0]]['stand_in']:
				line = SPECIES_FORM.sub('PLAIN_FORM', line)
		elif re.match(r'\t(tr_mon|dp) ', line):
			state['mon'] = None
		mon = state.get('mon')
		if mon and self.new[mon]['stand_in'] and line.lstrip().startswith('tr_extra '):
			known = {ability for slots in self.ability_sets(mon) for ability in slots}
			line = re.sub(r'\w+', lambda m: self.matching_ability(mon, m[0], self.world[mon])
				if m[0] in known else m[0], line)

		def ability(m):
			row = self.world[m[1]]
			if not self.new[m[1]]['stand_in']:
				return f"ABIL_{row['constant']}_{m[2]}"
			name = re.sub('^(ALOLAN|GALARIAN|HISUIAN|PALDEAN|PLAIN)_', '', m[2])
			return f"ABIL_{row['constant']}_{self.matching_ability(m[1], name, row)}"
		return self.ability.sub(ability, line)

	# Text

	def speak(self, line, names):
		"""Rename species inside quotes, fixing a/an and keeping menu columns."""
		def swap(m):
			if not in_string(line, m.start()) or any(p.start() <= m.start() < p.end() for p in KEEP.finditer(line)):
				return m[0]
			return names[self.spoken[m[1]]]['ingame_name'] + m[2]
		if FILE_REF.match(line):
			return line
		out = self.speech.sub(swap, line)
		if out == line:
			return line
		out = re.sub(r"\b([Aa])n? (?=([A-Z][\w-]*mon)\b)", lambda m: m[1] + article(m[2]) + ' ', out)
		column = re.match(r'(\tdb "\S+)( {2,}| (?=¥))(.*)', line)
		if column:
			new = re.match(r'(\tdb "\S+)( {2,}| (?=¥))(.*)', out)
			pad = len(column[1]) + len(column[2]) - len(new[1])
			out = new[1] + ' ' * max(1, pad) + new[3]
		return out

	def join_split_names(self, lines):
		"""Undo "Charman-" / "der", so the whole name can be replaced."""
		for i in range(len(lines) - 1):
			a, b = TEXT.match(lines[i]), TEXT.match(lines[i + 1])
			if a and b and (m := re.search(r' ?\b([A-Z][a-z]+)-$', a[3])):
				rest = re.match(r'[a-z]+', b[3])
				if rest and m[1] + rest[0] in self.spoken:
					lines[i] = lines[i].replace(m[0] + '"', '"')
					lines[i + 1] = lines[i + 1].replace('"', '"' + m[1], 1)
		return lines

	def text_file(self, text, names):
		lines = self.join_split_names(text.split('\n'))
		changed = {i for i, line in enumerate(lines) if '"' in line and self.speak(line, names) != line}
		if not changed:
			return text
		new = [self.speak(line, names) if i in changed else line for i, line in enumerate(lines)]
		for i in changed:
			# An article at the end of the line before belongs to this name.
			m, prev = TEXT.match(new[i]), TEXT.match(new[i - 1]) if i else None
			first = re.match(r'[A-Z][\w-]*mon\b', m[3]) if m else None
			if first and prev and re.search(r'\b[Aa]n?$', prev[3]):
				new[i - 1] = re.sub(r'\b([Aa])n?"$', lambda a: a[1] + article(first[0]) + '"', new[i - 1])
				changed = changed | {i - 1}
		return '\n'.join(rewrap(new, changed))

	def convert(self, path, text):
		text = self.evolve.sub(lambda m: m[1] + self.new[m[2]]['constant'], text)
		if not path.startswith(SPECIES_DATA):
			text = re.sub(r'\b[A-Z]\w+\b', lambda m: self.shared.get(m[0], m[0]), text)
		world = path.startswith(WORLD)
		if 'Nidoran' in self.spoken:
			self.spoken['Nidoran'] = 'NIDORAN_F' if 'NIDORAN_F' in text else 'NIDORAN_M'
		old = text.split('\n')
		state = {}
		lines = [self.world_line(line, state) if world else self.species_line(line, path)
			for line in old]
		lines = [b if a == b else realign(a, b, columns(old[max(0, i - 4):i + 5]))
			for i, (a, b) in enumerate(zip(old, lines))]
		if path.endswith('pokemon/names.asm'):
			return '\n'.join(map(self.species_name, lines))
		return self.text_file('\n'.join(lines), self.new if path.startswith(SPECIES_DATA) else self.world)

	def run(self):
		moves = []
		for path in tracked():
			new_path = self.path.sub(self.path_name, path)
			if new_path != path:
				moves.append((path, new_path))
			if path.endswith('.asm') and not path.startswith(SKIP):
				text = read(path)
				new_text = self.convert(path, text)
				if new_text != text:
					write(path, new_text)
		# Two steps, since one species' new name can be another's old one.
		for i, (old, _) in enumerate(moves):
			os.rename(old, f'{old}.{i}.moving')
		for i, (old, new) in enumerate(moves):
			os.makedirs(os.path.dirname(new), exist_ok=True)
			os.rename(f'{old}.{i}.moving', new)
		self.sort_dex()
		print(f'Renamed {len(self.new)} species and moved {len(moves)} files.')

	def sort_dex(self):
		"""Put the alphabetical Pokédex back in order."""
		path = 'data/pokemon/dex_order_alpha.asm'
		names = re.findall(r'rawchar "([^"]*)"', read('data/pokemon/names.asm'))
		order = {}
		for i, name in species_by_id().items():
			order[name] = re.sub(r'[^a-z0-9]', '', names[i].rstrip('@').lower())
		renamed = {row['constant'] for row in self.new.values()}
		name_of = lambda line: line.split()[1] if line.startswith('\tdp ') else None
		lines = read(path).split('\n')
		moving = sorted((line for line in lines if name_of(line) in renamed), key=lambda x: order[name_of(x)])
		lines = [line for line in lines if name_of(line) not in renamed]
		for entry in moving:
			at = [i for i, line in enumerate(lines) if name_of(line)]
			after = [i for i in at if order[name_of(lines[i])] > order[name_of(entry)]]
			lines.insert(after[0] if after else at[-1] + 1, entry)
		write(path, '\n'.join(lines))


def tracked(path='.'):
	out = subprocess.check_output(['git', 'ls-files', '-z', path], text=True)
	return [f for f in out.split('\0') if f and not f.startswith(('tools/', 'docs/', 'utils/'))]


def in_string(line, at):
	return line[:at].count('"') % 2 == 1


def article(name):
	return 'n' if name[0] in 'AEIOU' else ''


def realign(old, new, near):
	"""Keep columns lined up where a renamed token changed length."""
	if old == new or '"' in old.split(';')[0]:
		return new
	a, b = re.split(r'( +)', old), re.split(r'( +)', new)
	if len(a) != len(b):
		return new
	out, column = b[0], len(a[0])
	for i in range(1, len(a), 2):
		column += len(a[i])
		is_column = len(a[i]) > 1 or a[i + 1].startswith(';') or column in near
		out += (' ' * max(1, column - len(out)) if is_column else ' ') + b[i + 1]
		column += len(a[i + 1])
	return out


def columns(lines):
	"""Where a run of two or more spaces ends, in any of these lines."""
	return {m.end() for line in lines for m in re.finditer(r'\S {2,}', line)}


def fits(text, dex, font=text_width.Font()):
	"""Pokédex entries use the regular font, and messages the narrow one."""
	if dex:
		return width(text) <= LINE_WIDTH
	if not font.inserts:
		text_width.set_inserts(font)
	return font.width(text) <= text_width.MAX_WIDTH


def rewrap(lines, changed):
	"""Reflow paragraphs where a changed line no longer fits the text box."""
	out, i = [], 0
	while i < len(lines):
		m = TEXT.match(lines[i])
		if not m:
			out.append(lines[i])
			i += 1
			continue
		# A Pokédex entry is one run of text over two pages of three rows.
		dex = i + 1 < len(lines) and '\tnext ' in lines[i + 1]
		more = ('next', 'page') if dex else ('line', 'cont')
		end = i + 1
		while end < len(lines) and (n := TEXT.match(lines[end])) and n[2] in more:
			end += 1
		block = [TEXT.match(line) for line in lines[i:end]]
		too_wide = any('{' not in b[3] and i + k in changed and not fits(b[3], dex)
			for k, b in enumerate(block))
		if not too_wide:
			out += lines[i:end]
		else:
			out += reflow(block, dex)
		i = end
	return out


def fill(words, dex):
	rows = [words[0]]
	for word in words[1:]:
		if fits(rows[-1] + ' ' + word, dex):
			rows[-1] += ' ' + word
		else:
			rows.append(word)
	return rows


def reflow(block, dex):
	words = []
	for b in block:
		parts = b[3].split(' ')
		if words and re.search(r'[a-z]-$', words[-1]) and parts[0][:1].islower():
			words[-1] = words[-1][:-1] + parts.pop(0)
		elif words and words[-1].endswith('mon-') and parts[0].startswith('Tail'):
			words[-1] = words[-1][:-1] + parts.pop(0)
		words += parts
	rows = fill(words, dex)
	if dex:
		if len(rows) > 6:
			text = ' '.join(words)
			for long, short in TRIM.items():
				text = text.replace(long, short)
			rows = fill(text.split(' '), dex)
		if len(rows) > 6:
			raise ValueError(f'Pokédex entry is too long: {rows}')
		commands = [block[0][2], 'next', 'next', 'page', 'next', 'next']
	else:
		commands = [block[0][2], 'line'] + ['cont'] * len(rows)
	if block[0][2] in ('line', 'cont'):
		commands = [block[0][2]] + ['cont'] * len(rows)
	return [f'{block[0][1]}{command} "{row}"' for command, row in zip(commands, rows)]


if __name__ == '__main__':
	Renamer().run()
