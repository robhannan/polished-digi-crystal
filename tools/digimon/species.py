#!/usr/bin/env python3
"""Copy species data from the roster into the game.

Usage: python3 tools/digimon/species.py types [NAME...]

NAME limits it to those Digimon. Where the faithful build has its own version
of a value, both builds get the roster's.
"""

import os
import re
import sys

from roster import load_roster, read, write

TYPE_LINE = r'\tdb \w+, \w+ ; type\n'


def stats_file(row):
	path = f"data/pokemon/base_stats/{row['constant'].lower()}"
	return next(name for name in (path + '.asm', path + '_plain.asm') if os.path.exists(name))


def types(row):
	names = [row['type1'], row['type2'] or row['type1']]
	return ['UNKNOWN_T' if name == 'UNKNOWN' else name.upper() for name in names]


def set_line(text, pattern, line):
	"""Replace a line in every build, then merge the builds that now match."""
	text, count = re.subn(pattern, lambda m: line, text)
	if not count:
		raise ValueError(f'nowhere to put {line!r}')
	return re.sub(r'if DEF\(FAITHFUL\)\n((?:\t.*\n)+)else\n\1endc\n', r'\1', text)


def main():
	if sys.argv[1:2] != ['types']:
		raise SystemExit(__doc__)
	for row in load_roster():
		if sys.argv[2:] and row['digimon'] not in sys.argv[2:]:
			continue
		path = stats_file(row)
		write(path, set_line(read(path), TYPE_LINE, '\tdb %s, %s ; type\n' % tuple(types(row))))


if __name__ == '__main__':
	main()
