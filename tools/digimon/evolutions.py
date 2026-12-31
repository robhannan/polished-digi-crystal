#!/usr/bin/env python3
"""Check the draft evolution list and count what it gives each Digimon.

Usage: python3 tools/digimon/evolutions.py
"""

import collections
import re

from roster import load_roster, read

LIST = 'docs/digimon/evolutions.txt'
PLANNED = {'Aquilamon': 3}  # agreed, but not in the roster yet
EGGS = {'Courage', 'Friendship', 'Love', 'Sincerity', 'Knowledge', 'Reliability', 'Hope', 'Light', 'Miracles'}
LEVEL = re.compile(r'L(\d+)((?: (?:day|night|atk|def|friend|neglect|faint|wins\d+))*)')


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
				method == 'egg Miracles' or method.startswith('dna') or stages[name] >= 5):
			problems.append(f'{name} skips a stage to {result}')
		if method.startswith('dna '):
			partner, level = method[4:].rsplit(' ', 1)
			if not any(a == partner and m == f'dna {name} {level}' for a, m, _ in links):
				problems.append(f'{partner} is missing its side of the fusion with {name}')
		elif method.startswith('egg '):
			if method[4:] not in EGGS:
				problems.append(f'{name}: unknown Digi-Egg {method}')
		elif not LEVEL.fullmatch(method):
			problems.append(f'{name}: unknown method {method}')
	for name, found in routes.items():
		if len({b for _, b in found}) < len({m for m, _ in found if not m.startswith('dna')}):
			problems.append(f'{name} reaches the same Digimon twice')
		levels = [m for m, _ in found if m.startswith('L')]
		if any(' ' not in m for m in levels[:-1]) or len(set(levels)) < len(levels):
			problems.append(f'{name} has a route that can never happen')
		if len({m.split()[0] for m in levels}) > 1:
			problems.append(f'{name} evolves at more than one level')
	return problems


def main():
	stages = {row['digimon']: int(row['stage'][0]) for row in load_roster()} | PLANNED
	links = load_evolutions()
	problems = find_problems(links, stages)
	print('\n'.join(problems) or f'{len(links)} links, 0 problems')
	if problems:
		raise SystemExit(1)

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
