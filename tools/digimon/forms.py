#!/usr/bin/env python3
"""Give every form of a converted species the art and data of its plain form.

Usage: python3 tools/digimon/forms.py

Rewrites the form rows at the end of each species table so that they repeat the
plain form's row. Only species in the roster are touched. The forms themselves
stay, because encounters still use them. Trainers switch to the plain form,
because their abilities are named after the form's own data.
"""

import os
import re

from roster import load_roster, read, write

NUM_SPECIES = 291
TABLES = {
	# path: (how a row starts, lines per row, rows before species 1, whether cosmetic forms have rows)
	'data/pokemon/pic_pointers.asm': (('\tpics ', '\tdbas EggPic'), 1, 0, True),
	'data/pokemon/pic_sizes.asm': ('INCLUDE ', 1, 0, True),
	'data/pokemon/mini_icon_pointers.asm': ('\tmini_icon ', 1, 0, True),
	'data/pokemon/overworld_icon_pals.asm': ('\ticonpal ', 1, 0, True),
	'gfx/pokemon/anim_pointers.asm': ('\tdw ', 1, 0, True),
	'gfx/pokemon/bitmask_pointers.asm': ('\tdw ', 1, 0, True),
	'gfx/pokemon/extra_pointers.asm': ('\tdw ', 1, 0, True),
	'data/pokemon/base_stats.asm': ('INCLUDE ', 1, 0, False),
	'data/pokemon/palettes.asm': (('INCLUDE ', '\tRGB '), 2, 1, False),
	'data/pokemon/evos_attacks_pointers.asm': ('\tdw ', 1, 0, False),
	'data/pokemon/egg_move_pointers.asm': ('\tdw ', 1, 0, False),
	'data/pokemon/dex_entry_pointers.asm': ('\tdba ', 1, 0, False),
	'data/pokemon/footprint_pointers.asm': ('\tfardw ', 1, 0, False),
	'data/pokemon/body_data.asm': ('\tbody_data ', 1, 0, False),
	'data/pokemon/evolution_moves.asm': ('\tdb ', 1, 0, False),
}


def forms():
	"""Return the species constants of the cosmetic and of the variant rows."""
	cosmetic, variant = read('data/pokemon/variant_forms.asm').split('VariantSpeciesAndFormTable:')
	return [re.findall(r'^\tdp (\w+),', part, re.M) for part in (cosmetic, variant)]


def find_rows(lines, start, rows):
	"""Return the line number of every row, repeating those inside rept blocks."""
	found, repeat, skip = [], False, False
	for i, line in enumerate(lines):
		if line.startswith('rept NUM_') and '- 1' in line:
			repeat = True
		elif line == 'endr':
			repeat = False
		elif line in ('else', 'endc'):
			# Count one branch of a conditional row
			skip = line == 'else' and bool(found) and lines[i - 2].startswith('if ')
		elif line.startswith(start) and not skip:
			species = rows[len(found) - NUM_SPECIES] if repeat else None
			found += [i] * (rows.count(species) if repeat else 1)
	return found


def ability_sets(name):
	"""Return a species' ability sets, one per build."""
	text = read(f'data/pokemon/base_stats/{name}.asm')
	return [re.split(', *', found) for found in re.findall(r'\tabilities_for \w+, *([A-Z_, ]+[A-Z])', text)]


def same_slot(species, form, ability):
	"""Return the plain form's ability in the same slot, valid in every build."""
	folder = 'data/pokemon/base_stats/'
	plain = species.lower() + ('_plain' if os.path.exists(f'{folder}{species.lower()}_plain.asm') else '')
	targets = ability_sets(plain)
	usable = [name for name in targets[0] if all(name in slots for slots in targets)]
	for slots in ability_sets(f'{species}_{form}'.lower()):
		if ability in slots:
			match = targets[0][slots.index(ability)]
			return match if match in usable else usable[0]
	raise KeyError((species, form, ability))


def trainers(index):
	regional = '(ALOLAN|GALARIAN|HISUIAN|PALDEAN)'
	path = 'data/battle_tower/parties.asm'
	text = read(path)
	text = re.sub(rf'\bABIL_({"|".join(index)})_{regional}_(\w+)',
		lambda m: f'ABIL_{m[1]}_{same_slot(*m.groups())}', text)
	text = re.sub(rf'(\tdp ({"|".join(index)}), .*){regional}_FORM', r'\1PLAIN_FORM', text)
	write(path, text)

	path = 'data/trainers/parties.asm'
	lines, form = read(path).split('\n'), None
	for i, line in enumerate(lines):
		if line.startswith('\ttr_mon '):
			form = re.search(rf'\b({"|".join(index)})\b.*\b{regional}_FORM', line)
			if form:
				lines[i] = re.sub(rf'{regional}_FORM', 'PLAIN_FORM', line)
		elif form and (m := re.match(r'(\t+tr_extra )([A-Z_0-9]+)(.*)', line)):
			lines[i] = m[1] + same_slot(form[1], form[2], m[2]) + m[3]
	write(path, '\n'.join(lines))


def main():
	index = {row['constant']: int(row['id'], 16) for row in load_roster()}
	cosmetic, variant = forms()
	for path, (start, size, before, has_cosmetic) in TABLES.items():
		lines = read(path).split('\n')
		rows = (cosmetic if has_cosmetic else []) + variant
		found = find_rows(lines, start, cosmetic)
		if len(found) != (before + NUM_SPECIES + len(rows)) * size:
			raise SystemExit(f'{path}: expected {before + NUM_SPECIES + len(rows)} rows of {size}, found {len(found)} lines')
		changed = 0
		for i, species in enumerate(rows):
			if species not in index:
				continue
			for part in range(size):
				plain = lines[found[(before + index[species] - 1) * size + part]]
				target = found[(before + NUM_SPECIES + i) * size + part]
				plain = plain.split(';')[0].rstrip()
				if ';' in lines[target]:
					column = lines[target].index(';')
					plain = plain.ljust(column - 1) + ' ' + lines[target][column:]
				changed += lines[target] != plain
				lines[target] = plain
		write(path, '\n'.join(lines))
		print(f'{path}: {changed} rows changed')
	trainers(index)


if __name__ == '__main__':
	main()
