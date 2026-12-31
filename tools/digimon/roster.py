"""Shared helpers for the Digimon tools: the roster, species names and text."""

import csv
import re

ROSTER = 'docs/digimon/roster.csv'
CONSTANTS = 'constants/pokemon_constants.asm'
LINE_WIDTH = 18

SPECIES_CONST = re.compile(r'^\tconst ([A-Z][A-Z0-9_]*) +; ([0-9a-f]{2,3})\b', re.M)


def read(path):
	with open(path, encoding='utf8', newline='') as f:
		return f.read()


def write(path, text):
	with open(path, 'w', encoding='utf8', newline='') as f:
		f.write(text)


def load_roster():
	with open(ROSTER, encoding='utf8', newline='') as f:
		return list(csv.DictReader(f))


def species_by_id():
	"""Species index -> the constant currently occupying it."""
	return {int(i, 16): name for name, i in SPECIES_CONST.findall(read(CONSTANTS))}


def label(constant):
	"""NIDORAN_F -> NidoranF, the form used in asm labels."""
	return ''.join(part.capitalize() for part in constant.split('_'))


# Strings that take up more or less room on screen than they do in the source.
WIDE = {
	'<PLAYER>': 7, '<RIVAL>': 7, '<TRENDY>': 9, '<TARGET>': 10, '<USER>': 10,
	'<ENEMY>': 10, '#mon': 7, '#': 4,
}
WIDE_RE = re.compile('|'.join(map(re.escape, WIDE)))
LIGATURE = re.compile(r"'[dlmrstv]")


def width(text):
	"""Width of a string on screen, in tiles."""
	text = text.replace('@', '')
	total = sum(WIDE[m] for m in WIDE_RE.findall(text))
	return total + len(LIGATURE.sub('.', re.sub(r'<[A-Z_0-9]+>', '.', WIDE_RE.sub('', text))))
