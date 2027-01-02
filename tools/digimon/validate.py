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


def move_finder(roster, learnsets, on_evolving):
	"""Return a function that tells when a Digimon raised from a lower stage has a move, as a level, or None."""
	stages = {row['constant']: int(row['stage'][0]) for row in roster}
	# In-Training Digimon are also given to the player and hatched. The others are for digivolutions that need no level.
	usual = [1, 1, 14, 28, 40, 54, 60]
	before, ends = {}, {}
	for name, text in learnsets.items():
		for method, first, result in re.findall(r'^\tevo_data EVOLVE_(\w+), (\w+),.*?(\w+)$', text, re.M):
			if result in stages:
				level = int(first) if first.isdigit() else None
				before.setdefault(result, []).append((name, level))
				ends[name] = max(level or 0, ends.get(name, 0))
	def start(species):
		levels = [level for _, level in before.get(species, []) if level]
		return min(levels) if levels and stages[species] > 1 else usual[stages[species]]
	def find(species, move, seen=()):
		first, last = start(species), ends.get(species) or 101
		found = [int(level) for level in re.findall(rf'^\tlearnset (\d+), {move}\b', learnsets[species], re.M) if first <= int(level) < last]
		if on_evolving.get(species) == move:
			found.append(first)
		for name, level in before.get(species, []):
			if name not in seen and stages[name] <= stages[species]:
				had = find(name, move, (*seen, species))
				if had and had < (level or first + 1):
					found.append(first)
		return min(found, default=None)
	return find


def check_signature_moves(roster):
	"""Every signature move belongs to a Digimon that learns it, and its name fits."""
	sizes = dict(re.findall(r'^DEF (\w*MOVE_NAME_LENGTH) +EQU (\d+)', read('constants/text_constants.asm'), re.M))
	for name in re.findall(r'^\tli "([^"]*)"', read('data/moves/names.asm'), re.M):
		check(len(name) < int(sizes['REGULAR_MOVE_NAME_LENGTH']), f'names.asm: {name} is too long for a regular move')
	labels = {row['constant']: label(row['constant']) for row in roster}
	learnsets = dict(re.findall(r'^\tevos_attacks (\w+)\n(.*?)(?=^\tevos_attacks |\Z)', read('data/pokemon/evos_attacks.asm'), re.M | re.S))
	on_evolving = {species: move for move, species in re.findall(r'^\tdb (\w+) +; (\w+)$', read('data/pokemon/evolution_moves.asm'), re.M)}
	in_time = move_finder(roster, {name: learnsets.get(text) or learnsets.get(text + 'Plain', '') for name, text in labels.items()}, on_evolving)
	font = text_width.Font()
	rows = re.findall(r'^\tsignature_move (\w+), +(\w+), +\w+, +"([^"]*)"', read('data/moves/signature_moves.asm'), re.M)
	check(rows, 'signature_moves.asm: no moves found')
	lines = len(re.findall(r'^\tsignature_move\b', read('data/moves/signature_moves.asm'), re.M))
	check(len(rows) == lines, f'signature_moves.asm: only {len(rows)} of {lines} rows can be read')
	for (species, move), count in Counter(row[:2] for row in rows).items():
		check(count == 1, f'signature_moves.asm: {species} has {count} names for {move}')
	for species, move, name in rows:
		if species not in labels:
			check(False, f'signature_moves.asm: {species} is not a Digimon')
			continue
		check(in_time(species, move), f'signature_moves.asm: {species} cannot learn {move} between getting to its stage and digivolving')
		# The other checks assume that no move has a wider name
		check(font.width(name) <= font.width(text_width.MOVE), f'signature_moves.asm: {name} is wider than {text_width.MOVE}')
	return len(rows)


def check_signature_animations():
	"""Signature animations load the graphics of all the objects that they use."""
	objects = re.findall(r'^\tconst (ANIM_OBJ_\w+)', read('constants/battle_anim_constants.asm'), re.M)
	graphics = dict(zip(objects, re.findall(r'^\tbattleanimobj .*?\b(ANIM_GFX_\w+)', read('data/battle_anims/objects.asm'), re.M)))
	parts = dict(re.findall(r'^(BattleAnim\w+):\n(.*?)(?=^BattleAnim\w+:|\Z)', read('data/moves/signature_animations.asm'), re.M | re.S))
	def used(name):
		found = set(re.findall(r'^\tanim_obj (\w+)', parts[name], re.M))
		return found.union(*(used(part) for part in re.findall(r'^\tanim_(?:call|jump) (\w+)', parts[name], re.M)))
	for name in parts:
		if not name.startswith('BattleAnimSub_'):
			loaded = re.findall(r'ANIM_GFX_\w+', parts[name])
			for item in sorted(used(name)):
				check(graphics[item] in loaded, f'signature_animations.asm: {name} uses {item} without loading {graphics[item]}')


def check_title_screen():
	"""Each Digivolution on the title screen must be possible in the game."""
	links = {(old.upper(), new.upper()) for old, _, new in evolutions.load_evolutions()}
	digimon = {label(row['constant']).upper(): row['digimon'].upper() for row in load_roster()}
	table = read('engine/movie/title.asm').split('TitleDigivolutions:')[1].split('assert_table_length')[0]
	routes = re.findall(r'^\tdb (TITLE_.*)', table, re.M)
	check(routes, 'title screen: no Digivolutions found')
	for route in routes:
		stages = [digimon.get(name.replace('TITLE_', ''), name) for name in route.split(', ')]
		for old, new in zip(stages, stages[1:]):
			check((old, new) in links, f'title screen: {old} can not digivolve to {new}')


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
	signatures = check_signature_moves(roster)
	check_signature_animations()
	check_art()
	check_title_screen()
	for problem in problems:
		print(problem)
	print(f'{done} of {len(roster)} Digimon in place, {links} evolutions, {signatures} signature moves, {len(problems)} problems')
	raise SystemExit(bool(problems))
