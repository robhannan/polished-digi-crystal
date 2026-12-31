#!/usr/bin/env python3
"""Check the roster and the game data built from it. Exits 1 on any problem.

Usage: python3 tools/digimon/validate.py
"""

import os
import re
import struct
import subprocess
from collections import Counter

from roster import LINE_WIDTH, label, load_roster, read, species_by_id, width
from species import stat_line, stats, stats_file, types

# Stat total of each stage, give or take 20
STAGE_TOTALS = {0: 200, 1: 260, 2: 330, 3: 430, 4: 510, 5: 590, 6: 670}

problems = []


def check(ok, message):
	if not ok:
		problems.append(message)


def check_roster(roster):
	for column in ('id', 'digimon', 'constant', 'ingame_name'):
		for value, count in Counter(row[column] for row in roster).items():
			check(count == 1, f'roster: {column} {value} is used {count} times')
	direct = {row['digimon'] for row in roster if row['swap'] == 'direct'}
	for row in roster:
		name = row['digimon']
		check(len(row['ingame_name']) <= 10, f'roster: {name} has a name over 10 letters')
		check(row['swap'] in ('direct', 'slot-only'), f'roster: {name} has swap {row["swap"]}')
		check((row['swap'] == 'slot-only') == bool(row['stand_in']), f'roster: {name} stand-in does not match its swap')
		check(not row['stand_in'] or row['stand_in'] in direct, f'roster: {name} stand-in is not a direct swap')


def check_names(roster, species):
	"""Every species is either done or untouched, with the matching name."""
	names = re.findall(r'rawchar "([^"]*)"', read('data/pokemon/names.asm'))
	done = [row for row in roster if species[int(row['id'], 16)] == row['constant']]
	for row in done:
		check(names[int(row['id'], 16)].rstrip('@') == row['ingame_name'],
			f"names.asm: {row['constant']} is called {names[int(row['id'], 16)]}")
	if len(done) == len(roster):
		old = {row['slot'] for row in roster} - set(species.values())
		pattern = re.compile(r'(?<!\w)(' + '|'.join(map(re.escape, old)) + r')(?!\w)')
		for path in tracked('data/pokemon', 'data/wild', 'data/trainers', 'data/battle_tower', 'data/events', 'maps', 'engine'):
			for name in set(pattern.findall(re.sub(r';.*', '', read(path)))):
				check(False, f'{path}: still uses {name}')
	return len(done)


def check_text():
	pattern = re.compile(r'^\t+(?:text|line|cont|para) +"(.*)"$', re.M)
	for path in tracked('maps', 'data/phone', 'data/text'):
		for line in pattern.findall(read(path)):
			check('{' in line or width(line) <= LINE_WIDTH, f'{path}: line too wide: {line}')


def check_families(species):
	"""Changing growth rate on evolving would change a Digimon's level."""
	growth, eggs = {}, {}
	for name in species.values():
		for path in (f'data/pokemon/base_stats/{name.lower()}{form}.asm' for form in ('', '_plain')):
			if os.path.exists(path):
				growth[name] = re.search(r'db (GROWTH_\w+)', read(path))[1]
	pointers = re.findall(r'^\tdw (\w+)EggSpeciesMoves +; (\w+)', read('data/pokemon/egg_move_pointers.asm'), re.M)
	for parent, name in pointers:
		eggs.setdefault(name, parent)
	labels = {label(name): name for name in species.values()}
	source = None
	links = 0
	for line in read('data/pokemon/evos_attacks.asm').split('\n'):
		if m := re.match(r'\tevos_attacks (\w+)', line):
			source = labels.get(re.sub('Plain$', '', m[1]))
		elif (m := re.match(r'\tevo_data (.+)', line)) and source:
			target = next((w for w in reversed(re.findall(r'\w+', m[1])) if w in growth), None)
			if not target:
				continue
			links += 1
			check(growth[source] == growth[target], f'evolution: {source} is {growth[source]} but {target} is {growth[target]}')
			check(eggs.get(label(source)) == eggs.get(label(target)), f'evolution: {source} and {target} hatch from different eggs')
	return links


def check_types(roster):
	for row in roster:
		found = set(re.findall(r'\tdb (\w+), (\w+) ; type', read(stats_file(row))))
		check(found == {tuple(types(row))}, f"types: {row['digimon']} is {found}, not {types(row)}")


def check_stats(roster):
	for row in roster:
		name, total = row['digimon'], STAGE_TOTALS[int(row['stage'][0])]
		check(abs(sum(stats(row)) - total) <= 20, f'stats: {name} adds up to {sum(stats(row))}, not about {total}')
		found = set(re.findall(r'\tbst .*\n', read(stats_file(row))))
		check(found == {stat_line(row)}, f'stats: {name} does not match the roster')


def check_art():
	for path in tracked('gfx/pokemon'):
		if path.endswith('/back.png'):
			with open(path, 'rb') as f:
				size = struct.unpack('>II', f.read(24)[16:])
			check(size == (48, 48), f'{path}: is {size[0]}x{size[1]}, not 48x48')


def tracked(*paths):
	out = subprocess.check_output(['git', 'ls-files', '-z', *paths], text=True)
	return [f for f in out.split('\0') if f.endswith(('.asm', '.png')) and os.path.exists(f)]


if __name__ == '__main__':
	roster, species = load_roster(), species_by_id()
	check_roster(roster)
	done = check_names(roster, species)
	check_text()
	links = check_families(species)
	check_types(roster)
	check_stats(roster)
	check_art()
	for problem in problems:
		print(problem)
	print(f'{done} of {len(roster)} Digimon in place, {links} evolutions, {len(problems)} problems')
	raise SystemExit(bool(problems))
