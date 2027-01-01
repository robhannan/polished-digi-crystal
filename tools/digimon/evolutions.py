#!/usr/bin/env python3
"""Check the evolution list and count what it gives each Digimon.

Usage: python3 tools/digimon/evolutions.py [apply]

apply copies it into the game: the evolutions, which baby each Digimon hatches
as, and the levels Wonder Trade offers it at. DNA routes are not copied, since
they live in data/pokemon/dna_fusions.asm.
"""

import collections
import re
import sys

from roster import label, load_roster, read, write

LIST = 'docs/digimon/evolutions.txt'
DIGIMENTALS = {'Courage', 'Friendship', 'Love', 'Sincerity', 'Knowledge', 'Reliability', 'Hope', 'Light', 'Miracles', 'Fate'}
# These lead straight to a Mega.
GOLDEN = {'digimental Miracles', 'digimental Fate'}
# Crest -> the Mega that a Rookie, Champion or Ultimate warps to.
CRESTS = {'Courage': 'Wargreymon', 'Friendship': 'Metalgarurumon', 'Love': 'Phoenixmon',
	'Knowledge': 'HerculesKabuterimon', 'Sincerity': 'Rosemon', 'Reliability': 'Vikemon', 'Hope': 'Seraphimon', 'Light': 'Ophanimon'}
LEVEL = re.compile(r'L(\d+)((?: (?:day|night|atk|def|friend|neglect|faint|wins\d+))*)')
CONDITIONS = {'day': 'EVO_DAY', 'night': 'EVO_NIGHT', 'friend': 'EVO_FRIENDLY', 'neglect': 'EVO_NEGLECTED'}
# Holy beast -> the item that only wild ones carry.
CORES = {'Zhuqiaomon': 'ZHUQIAO_CORE', 'Azulongmon': 'AZULONG_CORE', 'Baihumon': 'BAIHU_CORE',
	'Ebonwumon': 'EBONWU_CORE'}
STATS = {'atk': ['ATK_GT_DEF'], 'def': ['ATK_LT_DEF', 'ATK_EQ_DEF']}

EVOS = 'data/pokemon/evos_attacks.asm'
EGG_POINTERS = 'data/pokemon/egg_move_pointers.asm'
EGG_MOVES = 'data/pokemon/egg_moves.asm'
VALID_LEVELS = 'data/pokemon/valid_levels.asm'


def load_evolutions():
	"""Return [(Digimon, method, result)], with a DNA row for every partner."""
	links = []
	for line in read(LIST).splitlines():
		if not line or line.startswith('#'):
			continue
		name, routes = line.split(': ', 1)
		for route in routes.split('; '):
			method, result = route.split(' > ')
			if method.startswith('dna '):
				partners, level = method[4:].rsplit(' ', 1)
				links += [(name, f'dna {partner} {level}', result) for partner in partners.split('/')]
			else:
				links.append((name, method, result))
	return links


def find_problems(links, stages):
	problems = [f'unknown Digimon {n}' for n in {n for a, _, b in links for n in (a, b)} - stages.keys()]
	if problems:
		return problems
	routes = collections.defaultdict(list)
	for name, method, result in links:
		routes[name].append((method, result))
		if stages[result] != stages[name] + 1 and not (
				method in GOLDEN or method.startswith(('dna', 'crest')) or stages[name] >= 5):
			problems.append(f'{name} skips a stage to {result}')
		if method.startswith('dna '):
			partner, level = method[4:].rsplit(' ', 1)
			group = {name, *partner.split('+')}
			for other in group - {name}:
				if not any(a == other and m.startswith('dna ') and m.endswith(f' {level}')
						and {a, *m[4:].rsplit(' ', 1)[0].split('+')} == group for a, m, _ in links):
					problems.append(f'{other} is missing its side of the fusion with {name}')
		elif method.startswith('digimental '):
			if method[11:] not in DIGIMENTALS:
				problems.append(f'{name}: unknown Digimental {method}')
		elif method.startswith('crest '):
			if CRESTS.get(method[6:]) != result or stages[name] not in (2, 3, 4):
				problems.append(f'{name}: {method} does not lead to {result}')
		elif method == 'hold core':
			if result not in CORES:
				problems.append(f'{name}: {result} has no core')
		elif not LEVEL.fullmatch(method):
			problems.append(f'{name}: unknown method {method}')
		elif (wins := re.search(r'wins(\d+)', method)) and int(wins[1]) not in range(10, 151, 10):
			problems.append(f'{name}: {wins[0]} is not a multiple of 10 up to 150')
	for name, found in routes.items():
		found = [(m, b) for m, b in found if not m.startswith('crest')]  # a crest can lead to the usual Mega
		if len({b for _, b in found}) < len({m for m, _ in found if not m.startswith('dna')}):
			problems.append(f'{name} reaches the same Digimon twice')
		levels = [m for m, _ in found if m.startswith('L')]
		if any(' ' not in m for m in levels[:-1]) or len(set(levels)) < len(levels):
			problems.append(f'{name} has a route that can never happen')
		if len({m.split()[0] for m in levels}) > 1:
			problems.append(f'{name} evolves at more than one level')
	return problems


def evo_lines(links, constants):
	"""Digimon -> its evo_data lines."""
	lines = collections.defaultdict(list)
	for name, method, result in links:
		beast, result = result, constants[result]
		kind, *rest = method.split(' ')
		if kind == 'dna':
			continue
		if kind == 'digimental':
			lines[name].append(f'EVOLVE_ITEM, DIGIMENTAL_{rest[0].upper()}, {result}')
		elif kind == 'crest':
			lines[name].append(f'EVOLVE_ITEM, CREST_{rest[0].upper()}, {result}')
		elif kind == 'hold':
			lines[name].append(f'EVOLVE_HOLDING, {CORES[beast]}, TR_ANYTIME, {result}')
		elif not rest:
			lines[name].append(f'EVOLVE_LEVEL, {kind[1:]}, {result}')
		elif rest == ['faint']:
			lines[name].append(f'EVOLVE_FAINTED, {kind[1:]}, {result}')
		elif rest[0] in STATS:
			lines[name] += [f'EVOLVE_STAT, {kind[1:]}, {stat}, {result}' for stat in STATS[rest[0]]]
		else:
			condition = ' | '.join(f'EVO_TEN_WINS * {int(word[4:]) // 10}' if word.startswith('wins') else CONDITIONS[word] for word in rest)
			lines[name].append(f'EVOLVE_LEVEL_IF, {kind[1:]}, {condition}, {result}')
	return {name: ''.join(f'\tevo_data {line}\n' for line in found) for name, found in lines.items()}


def babies(links, stages):
	"""Digimon -> the one that hatches from its Egg.

	That is the In-Training Digimon with the plainest route to it. Digimon that
	nothing evolves into hatch as themselves.
	"""
	costs = {name: (0, name) for name in stages if stages[name] <= 1}
	for _ in stages:
		for name, method, result in links:
			if method.startswith('crest'):
				continue  # the plain route is the same family
			if name in costs and stages[name] >= 1:
				cost = 1 if ' ' not in method else 5 if method.startswith('dna') else 2
				route = (costs[name][0] + cost, costs[name][1])
				if result not in costs or route < costs[result]:
					costs[result] = route
	return {name: costs[name][1] if name in costs else name for name in stages}


# The lowest level of each stage, and the highest that is not a Mega's.
FLOORS = (1, 7, 12, 20, 38, 50, 65)


def levels(links, stages):
	"""Digimon -> the lowest and highest level Wonder Trade offers it at."""
	lowest, highest = {}, {name: 100 for name in stages}
	for name, method, result in links:
		if method.startswith('crest'):
			continue  # Wonder Trade keeps to the usual level
		found = re.match(r'(?:L|dna .* )(\d+)(.*)', method)
		level = max(int(found[1]) if found else 0, FLOORS[stages[result]])
		lowest[result] = min(level, lowest.get(result, 100))
		if found and method[0] == 'L' and found[2] in ('', ' def'):
			highest[name] = int(found[1]) + 9
	return {name: (lowest.get(name, FLOORS[stage]), highest[name]) for name, stage in stages.items()}


def generate(links, stages, constants):
	"""Path -> what the list says that file should contain."""
	labels = {label(constant): name for name, constant in constants.items()}
	owner = lambda text: labels.get(re.sub('Plain$', '', text))

	lines = evo_lines(links, constants)
	blocks = re.split(r'(?=^\tevos_attacks \w+$)', read(EVOS), flags=re.M)
	for i, block in enumerate(blocks[1:], 1):
		name = owner(block.split('\n', 1)[0].split()[1])
		if name:
			head, body = re.sub(r'^\tevo_data .*\n', '', block, flags=re.M).split('\n', 1)
			blocks[i] = f'{head}\n{lines.get(name, "")}{body}'
		else:  # Pokémon no longer evolve into Digimon
			blocks[i] = re.sub(r'^\tevo_data .*\b(?:%s)\n' % '|'.join(constants.values()), '', block, flags=re.M)

	parents = babies(links, stages)
	lists = set(re.findall(r'^(\w+)EggSpeciesMoves:', read(EGG_MOVES), re.M))

	def egg(m):
		name = owner(m[2])
		if not name or m[1] == 'NoEggSpeciesMoves':
			return m[0]
		baby = label(constants[parents[name]])
		baby = next((b for b in (baby, baby + 'Plain') if b in lists), 'No')  # as with Azulongmon
		return f'\tdw {baby + "EggSpeciesMoves":<32} ; {m[2]}'
	eggs = re.sub(r'^\tdw (\w+) +; (\w+)$', egg, read(EGG_POINTERS), flags=re.M)

	ranges = levels(links, stages)
	valid = re.sub(r'^\tdb .*; (\w+)$', lambda m: m[0] if not owner(m[1]) else
		'\tdb %3d, %3d ; %s' % (*ranges[owner(m[1])], m[1]), read(VALID_LEVELS), flags=re.M)
	return {EVOS: ''.join(blocks), EGG_POINTERS: eggs, VALID_LEVELS: valid}


def main():
	stages = {row['digimon']: int(row['stage'][0]) for row in load_roster()}
	links = load_evolutions()
	problems = find_problems(links, stages)
	print('\n'.join(problems) or f'{len(links)} links, 0 problems')
	if problems:
		raise SystemExit(1)
	if sys.argv[1:] == ['apply']:
		for path, text in generate(links, stages, {row['digimon']: row['constant'] for row in load_roster()}).items():
			write(path, text)
		return

	options = collections.defaultdict(set)
	for name, _, result in links:
		options[name].add(result)
	for stage, label in enumerate(('Fresh', 'In-Training', 'Rookie', 'Champion', 'Ultimate', 'Mega')):
		names = [name for name in stages if stages[name] == stage]
		few = [f'{name} ({len(options[name])})' for name in names if len(options[name]) < 2]
		print(f'{label}: {len(names) - len(few)} of {len(names)} have two or more options'
			+ (f'; fewer: {", ".join(few)}' if few and stage < 5 else ''))
	reached = {result for _, _, result in links}
	print('Not evolved into:', ', '.join(name for name in stages if stages[name] and name not in reached))
	kinds = collections.Counter(re.sub(r'\d+', '', m.split()[-1] if m[0] == 'L' and ' ' in m else m.split()[0]) for _, m, _ in links)
	print('Methods:', ', '.join(f'{kind.replace("L", "level")} {count}' for kind, count in kinds.most_common()))


if __name__ == '__main__':
	main()
