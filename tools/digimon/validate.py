#!/usr/bin/env python3
"""Check the roster and the game data built from it. Exits 1 on any problem.

Usage: python3 tools/digimon/validate.py
"""

import os
import re
import struct
import subprocess
from collections import Counter

import encounters
import evolutions
import text_width
from roster import label, load_roster, read, species_by_id
from species import FIELDS, stats, stats_file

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
	"""Every message fits its box, even with the longest names."""
	text_width.find_problems(text_width.Font(), strict=True)
	for problem in text_width.problems:
		check(False, f'text: {problem}')


def check_evolutions(roster):
	"""The game has the evolutions, eggs and levels that the list asks for."""
	stages = {row['digimon']: int(row['stage'][0]) for row in roster}
	links = evolutions.load_evolutions()
	for problem in evolutions.find_problems(links, stages):
		check(False, f'{evolutions.LIST}: {problem}')
	constants = {row['digimon']: row['constant'] for row in roster}
	for path, text in evolutions.generate(links, stages, constants).items():
		check(read(path) == text, f'{path}: does not match the list; run evolutions.py apply')
	# Millenniummon is met once; its later forms are only for players who evolve it
	for path in tracked('maps'):
		for name in re.findall(r'^\t(?:loadwildmon|givepoke|giveegg) (MMILENIUMN|ZMILENIUMN)\b', read(path), re.M):
			check(False, f'{path}: {name} should only come from evolving')
	pointers = read(evolutions.EGG_POINTERS)
	for row in roster:
		no_eggs = 'EGG_NONE, EGG_NONE' in read(stats_file(row))
		no_list = re.search(rf"dw NoEggSpeciesMoves +; {label(row['constant'])}$", pointers, re.M)
		check(no_eggs or not no_list, f"egg: {row['digimon']} can breed but has no baby")
	return len(links)


def check_species_data(roster):
	for row in roster:
		name, total = row['digimon'], STAGE_TOTALS[int(row['stage'][0])]
		check(abs(sum(stats(row)) - total) <= 20, f'stats: {name} adds up to {sum(stats(row))}, not about {total}')
		text = read(stats_file(row))
		for field, lines in FIELDS.items():
			check(all(set(re.findall(pattern, text)) == {line(row)} for pattern, line in lines),
				f'{field}: {name} does not match the roster')


def check_stages(roster, species):
	"""The stages that the Digivice shows are those of the roster."""
	names = ['FRESH', 'IN_TRAINING', 'ROOKIE', 'CHAMPION', 'ULTIMATE', 'MEGA', 'ULTRA']
	stages = {species[int(row['id'], 16)]: names[int(row['stage'][0])] for row in roster}
	table = re.findall(r'^\tdb STAGE_(\w+) +; (\w+)$', read('data/pokemon/stages.asm'), re.M)
	order = [name for i, name in sorted(species.items()) if i and name in {name for _, name in table}]
	check([name for _, name in table] == order, 'stages.asm: species are missing or out of order')
	for stage, name in table:
		check(stage == stages.get(name, 'NONE'), f'stages.asm: {name} has stage {stage}')
	for name in stages.keys() - set(order):
		check(False, f'stages.asm: {name} is missing')


def check_evo_texts():
	"""The Digivice has a text for every way to evolve."""
	texts = {re.sub(r'\s', '', key) for key in re.findall(r'^\tevo_text ([^,]+),', read('data/pokedex_evo.asm'), re.M)}
	conditions = ['EVO_FRIENDLY', 'EVO_NEGLECTED', 'EVO_DAY', 'EVO_NIGHT', 'EVO_TEN_WINS']
	routes = re.findall(r'^\tevo_data (\w+), *([^,\n]+), *([^,\n]+)(?:, *(\w+))?', read('data/pokemon/evos_attacks.asm'), re.M)
	check(routes, 'evos_attacks.asm: no evolutions found')
	for i, (method, value, condition, result) in enumerate(routes):
		key = method
		if method == 'EVOLVE_LEVEL_IF':
			key = '+'.join(['EVOTEXT_IF'] + [name for name in conditions if name in condition])
		elif method == 'EVOLVE_HAPPINESS':
			key = f'EVOTEXT_HAPPINESS+{value}'
		elif method == 'EVOLVE_STAT' and condition == 'ATK_EQ_DEF':
			# The Digivice leaves these out
			check(routes[i - 1] == (method, value, 'ATK_LT_DEF', result), f'evos_attacks.asm: {result} needs ATK_LT_DEF before ATK_EQ_DEF')
			continue
		elif method == 'EVOLVE_STAT':
			key = f'EVOTEXT_STAT+{condition}'
		elif method == 'EVOLVE_ITEM':
			check(value.startswith(('DIGIMENTAL_', 'CREST_')), f'pokedex_evo.asm: {value} is not a Digimental or a crest')
			if value.startswith('CREST_'):
				key = 'EVOTEXT_CREST'
		check(key in texts, f'pokedex_evo.asm: no text for {method}, {value}, {condition}')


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
	links = check_evolutions(roster)
	for problem in encounters.find_problems(roster, evolutions.load_evolutions()):
		check(False, problem)
	check_species_data(roster)
	check_stages(roster, species)
	check_evo_texts()
	check_art()
	for problem in problems:
		print(problem)
	print(f'{done} of {len(roster)} Digimon in place, {links} evolutions, {len(problems)} problems')
	raise SystemExit(bool(problems))
