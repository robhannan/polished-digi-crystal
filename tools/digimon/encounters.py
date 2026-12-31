#!/usr/bin/env python3
"""Check the wild encounters: every Digimon fits the level it is met at, water
holds water Digimon, and special Digimon stay special.

Usage: python3 tools/digimon/encounters.py    (lists where each Digimon is wild)
"""

import glob
import re
from collections import Counter, defaultdict

from evolutions import CORES, load_evolutions
from roster import load_roster, read

# Lowest and highest wild level of each stage. Digimon in the wild may lag
# behind their evolution level, as Pokemon do.
BANDS = {0: (1, 6), 1: (2, 20), 2: (5, 40), 3: (20, 68), 4: (40, 100), 5: (62, 100), 6: (65, 100)}

# The level to expect where wild levels follow the number of badges
BADGE_LEVELS = {
	'VIOLET_OUTSKIRTS': 12, 'YELLOW_FOREST': 24, 'CHERRYGROVE_BAY': 24, 'ROUTE_32_COAST': 24,
	'ROUTE_34_COAST': 24, 'ROUTE_35_COAST_NORTH': 24, 'ROUTE_35_COAST_SOUTH': 24, 'ROUTE_35_COAST': 24,
	'GOLDENROD_HARBOR': 24, 'CLIFF_EDGE_GATE': 24, 'ECRUTEAK_SHRINE_OUTSIDE': 24, 'MAGNET_TUNNEL_INSIDE': 24,
	'STORMY_BEACH': 28, 'MURKY_SWAMP': 28, 'ROUTE_47': 28, 'ROUTE_48': 28, 'CLIFF_CAVE': 28,
	'QUIET_CAVE_1F': 28, 'QUIET_CAVE_B1F': 28, 'QUIET_CAVE_B2F': 28, 'QUIET_CAVE_B3F': 28,
	'RUGGED_ROAD_SOUTH': 36, 'RUGGED_ROAD_NORTH': 36, 'SNOWTOP_MOUNTAIN_INSIDE': 36, 'SINJOH_RUINS': 36,
	'LUCKY_ISLAND': 52,
}
LATE = 58  # everywhere else: the Orange Islands

# Only ever made by the player
CRAFTED = {'Magnamon', 'Rapidmon Armor', 'Imperialdramon DM', 'Imperialdramon FM',
	'Moon=Millenniummon', 'ZeedMilleniummon'}
# The one holy beast that is met in the grass, deep in Silver Cave
HOLY_BEASTS = {'Ebonwumon': 'SILVER_CAVE_ROOM_3'}

GRASS = ['data/wild/johto_grass.asm', 'data/wild/kanto_grass.asm', 'data/wild/orange_grass.asm', 'data/wild/swarm_grass.asm']
WATER = ['data/wild/johto_water.asm', 'data/wild/kanto_water.asm', 'data/wild/orange_water.asm']
FISH, TREES = 'data/wild/fish.asm', 'data/wild/treemons.asm'
CONTEST, GROTTOES = 'data/wild/bug_contest_mons.asm', 'data/events/hidden_grottoes/grottoes.asm'

PLACE = re.compile(r'^\tdef_\w+_wildmons (\w+)|^; HIDDENGROTTO_(\w+)|^\.?(\w+):')
ENTRY = re.compile(r'^\t(?:wildmon ([^,]+), (\w+)|(?:fishentry|tree_mon) [^,]+, *(\w+),(?: *\w+_FORM,)? *([^,]+?)'
	r'|contest_mon +\d+, (\w+), +(\d+), (\d+)|dp (\w+))(?:, \w+_FORM)?$')
GROTTO_LEVEL = re.compile(r'^\tdb \d+, \w+, (.+)$')

# Water that Numemon and Raremon like
SEWERS = {'CELADON_CITY'}


def level(text, place):
	text = text.strip()
	if not text.startswith('LEVEL_FROM_BADGES'):
		return int(text)
	return BADGE_LEVELS.get(place, LATE) + int(text[len('LEVEL_FROM_BADGES'):].replace(' ', '') or 0)


def encounters(path):
	"""(line number, place, constant, lowest level, highest level) for each entry."""
	place = grotto = None
	for number, line in enumerate(read(path).split('\n')):
		line = re.sub(r'(?<=\S)\s*;.*', '', line)
		if m := PLACE.match(line):
			place = m[1] or m[2] or m[3]
		elif path == GROTTOES and (m := GROTTO_LEVEL.match(line)):
			grotto = m[1]
		elif m := ENTRY.match(line):
			if m[2]:
				yield number, place, m[2], level(m[1], place), level(m[1], place)
			elif m[3]:
				yield number, place, m[3], level(m[4], place), level(m[4], place)
			elif m[5]:
				yield number, place, m[5], int(m[6]), int(m[7])
			elif grotto:
				yield number, place, m[8], level(grotto, place), level(grotto, place)


def fusions(links):
	return {result for _, method, result in links if method.startswith('dna ')}


def special(links):
	return fusions(links) | CRAFTED | set(CORES)


def script_sources():
	"""Species that maps and events give, trade or start a battle with."""
	found = set()
	for path in glob.glob('maps/*.asm') + glob.glob('engine/events/*.asm'):
		found |= set(re.findall(r'^\t(?:loadwildmon|givepoke|giveegg) (\w+)', read(path), re.M))
	found |= set(re.findall(r'^\tdp (\w+), \w+ *; gives', read('data/events/npc_trades.asm'), re.M))
	return found


def find_problems(roster, links):
	names = {row['constant']: row['digimon'] for row in roster}
	stages = {row['digimon']: int(row['stage'][0]) for row in roster}
	water = {row['digimon'] for row in roster if 'Water' in (row['type1'], row['type2'])}
	banned = special(links)
	have = {names[c] for c in script_sources() if c in names}
	for path in GRASS + WATER + [FISH, TREES, CONTEST, GROTTOES]:
		slots = Counter()
		for number, place, constant, low, high in encounters(path):
			slot = slots[place] % 7
			slots[place] += 1
			if constant not in names:
				continue
			name = names[constant]
			have.add(name)
			first, last = BANDS[stages[name]]
			if not first <= low <= high <= last:
				yield f'{path}:{number + 1}: {name} is wild at level {low}-{high}, not {first}-{last}'
			if name in banned and HOLY_BEASTS.get(name) != place:
				yield f'{path}:{number + 1}: {name} should not be wild'
			if path in GRASS and slot < 3 and stages[name] >= 5 and name not in HOLY_BEASTS:
				yield f'{path}:{number + 1}: {name} is too common for a Mega'
			if (path in WATER or path == FISH) and name not in water and place not in SEWERS:
				yield f'{path}:{number + 1}: {name} does not live in water'

	# Follow the evolutions, and breeding back to the first stage
	parents = defaultdict(set)
	for name, _, result in links:
		parents[result].add(name)
	size = 0
	while size != len(have):
		size = len(have)
		for name, method, result in links:
			partners = re.sub(r'^dna | \d+$', '', method).split('+') if method.startswith('dna ') else []
			if have.issuperset([name, *partners]):
				have.add(result)
		for name in list(have):
			if name not in banned:
				have |= {p for p in parents[name] if stages[p] < stages[name] and stages[name] <= 2}
	for name in stages:
		if name not in have:
			yield f'wild: there is no way to get {name}'


if __name__ == '__main__':
	roster = load_roster()
	where = defaultdict(set)
	for path in GRASS + WATER + [FISH, TREES, CONTEST, GROTTOES]:
		for _, place, constant, _, _ in encounters(path):
			where[constant].add(place)
	for row in roster:
		print(f"{row['digimon']}: {', '.join(sorted(where[row['constant']])) or '-'}")
