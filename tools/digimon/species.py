#!/usr/bin/env python3
"""Copy species data from the roster into the game.

Usage: python3 tools/digimon/species.py types|stats|rewards|abilities [NAME...]

NAME limits it to those Digimon. Where the faithful build has its own version
of a value, both builds get the roster's. Trainers that asked for an ability a
Digimon no longer has get its new ability from the same slot.
"""

import os
import re
import sys

from roster import load_roster, read, write

PARTIES = ('data/trainers/parties.asm', 'data/trainers/psychic_inver.asm')
TOWER_PARTIES = 'data/battle_tower/parties.asm'

STATS = ('hp', 'atk', 'def', 'sat', 'sdf', 'spe')
STAT_LINE = r'\tbst .*\n'
ABILITY_LINE = r'\tabilities_for .*\n'
TYPE_LINE = r'\tdb \w+, \w+ ; type\n'


def stats_file(row):
	path = f"data/pokemon/base_stats/{row['constant'].lower()}"
	return next(name for name in (path + '.asm', path + '_plain.asm') if os.path.exists(name))


def types(row):
	names = [row['type1'], row['type2'] or row['type1']]
	return ['UNKNOWN_T' if name == 'UNKNOWN' else name.upper() for name in names]


def stats(row):
	return [int(row[name]) for name in STATS]


def type_line(row):
	return '\tdb %s, %s ; type\n' % tuple(types(row))


def stat_line(row):
	return f'\tbst {sum(stats(row)):3},' + ','.join(f'{value:4}' for value in stats(row)) + '\n'


def reward_line(row, column):
	if column == 'ev':
		return '\tev_yield ' + re.sub(r'(?<=[a-zA-Z]) ', ', ', row['ev']) + '\n'
	return f"\tdb {row[column]} ; {'catch rate' if column == 'catch' else 'base exp'}\n"


def abilities(row):
	return [row['ability1'], row['ability2'], row['hidden_ability']]


def ability_line(row):
	return f"\tabilities_for {row['constant']}, {', '.join(abilities(row))}\n"


def ability_swaps(row):
	"""Abilities the Digimon is about to lose -> what takes their place."""
	swaps = {}
	for line in re.findall(ABILITY_LINE, read(stats_file(row))):
		for old, new in zip(line.strip().split(', ')[1:], abilities(row)):
			if old not in abilities(row):
				swaps.setdefault(old, new)
	return swaps


def update_trainers(swaps):
	"""Swap abilities in trainers' parties; swaps is constant -> ability_swaps."""
	for path in PARTIES:
		constant = None
		lines = read(path).split('\n')
		for i, line in enumerate(lines):
			if mon := re.match(r'\s*tr_mon .*?, (?:"[^"]*", )?(\w+)', line):
				constant = mon[1]
			elif re.match(r'\s*tr_extra ', line):
				lines[i] = re.sub(r'\w+', lambda m: swaps.get(constant, {}).get(m[0], m[0]), line)
		write(path, '\n'.join(lines))
	text = read(TOWER_PARTIES)
	for constant, swap in swaps.items():
		text = re.sub(rf'\bABIL_{constant}_(\w+)', lambda m: f'ABIL_{constant}_{swap.get(m[1], m[1])}', text)
	write(TOWER_PARTIES, text)


def set_line(text, pattern, line):
	"""Replace a line in every build, then merge the builds that now match."""
	text, count = re.subn(pattern, lambda m: line, text)
	if not count:
		raise ValueError(f'nowhere to put {line!r}')
	return re.sub(r'if DEF\(FAITHFUL\)\n((?:\t.*\n)+)else\n\1endc\n', r'\1', text)


# What can be copied: the lines to replace, and what makes their replacement
FIELDS = {
	'types': [(TYPE_LINE, type_line)],
	'stats': [(STAT_LINE, stat_line)],
	'abilities': [(ABILITY_LINE, ability_line)],
	'rewards': [
		(r'\tdb \d+ ; catch rate\n', lambda row: reward_line(row, 'catch')),
		(r'\tdb \d+ ; base exp\n', lambda row: reward_line(row, 'exp')),
		(r'\tev_yield .*\n', lambda row: reward_line(row, 'ev')),
	],
}


def main():
	fields = FIELDS.get(''.join(sys.argv[1:2]))
	if not fields:
		raise SystemExit(__doc__)
	rows = [row for row in load_roster() if not sys.argv[2:] or row['digimon'] in sys.argv[2:]]
	if sys.argv[1] == 'abilities':
		update_trainers({row['constant']: ability_swaps(row) for row in rows})
	for row in rows:
		path = stats_file(row)
		text = read(path)
		for pattern, new_line in fields:
			text = set_line(text, pattern, new_line(row))
		write(path, text)


if __name__ == '__main__':
	main()
