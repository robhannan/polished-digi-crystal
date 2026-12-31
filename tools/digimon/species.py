#!/usr/bin/env python3
"""Copy species data from the roster into the game.

Usage: python3 tools/digimon/species.py types|stats [NAME...]

NAME limits it to those Digimon. Where the faithful build has its own version
of a value, both builds get the roster's.
"""

import os
import re
import sys

from roster import load_roster, read, write

STATS = ('hp', 'atk', 'def', 'sat', 'sdf', 'spe')
STAT_LINE = r'\tbst .*\n'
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


def set_line(text, pattern, line):
	"""Replace a line in every build, then merge the builds that now match."""
	text, count = re.subn(pattern, lambda m: line, text)
	if not count:
		raise ValueError(f'nowhere to put {line!r}')
	return re.sub(r'if DEF\(FAITHFUL\)\n((?:\t.*\n)+)else\n\1endc\n', r'\1', text)


def main():
	pattern, new_line = {
		'types': (TYPE_LINE, type_line),
		'stats': (STAT_LINE, stat_line),
	}.get(''.join(sys.argv[1:2]), (None, None))
	if not pattern:
		raise SystemExit(__doc__)
	for row in load_roster():
		if not sys.argv[2:] or row['digimon'] in sys.argv[2:]:
			path = stats_file(row)
			write(path, set_line(read(path), pattern, new_line(row)))


if __name__ == '__main__':
	main()
