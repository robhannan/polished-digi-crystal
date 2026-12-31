#!/usr/bin/env python3
"""Import Digimon art from Digidex.xlsx into gfx/pokemon.

The game stores a sprite as four grays plus a palette holding the two middle
colours. Digimon fronts are a single still frame.

Usage: python3 tools/digimon/sprites.py Digidex.xlsx [--backs] [NAME...]

Writes the fronts and their palettes, or with --backs the 48x48 back sprites.
A back missing from the sheet is made by cropping the front. A front missing
from the sheet becomes a question mark. NAME limits it to those Digimon.

Needs Pillow and openpyxl.
"""

import io
import re
import sys

from PIL import Image

from roster import load_roster, read, write

COLUMNS = {'F': 'front', 'I': 'back'}
STILL = '\tendanim\n'
WHITE, BLACK = (255, 255, 255), (0, 0, 0)

QUESTION_MARK = (
	'..####..',
	'.######.',
	'##....##',
	'......##',
	'.....##.',
	'....##..',
	'...##...',
	'...##...',
	'........',
	'...##...',
	'...##...',
)


def sheet_images(path):
	"""(Digimon number, 'front' or 'back') -> image."""
	from openpyxl import load_workbook
	images = {}
	for image in load_workbook(path)['Sheet1']._images:
		start = image.anchor._from
		column = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'[start.col]
		if column in COLUMNS:
			images[start.row, COLUMNS[column]] = flatten(Image.open(io.BytesIO(image._data())))
	return images


def flatten(image):
	image = image.convert('RGBA')
	white = Image.new('RGBA', image.size, 'white')
	white.alpha_composite(image)
	return white.convert('RGB')


def luma(color):
	return .299 * color[0] + .587 * color[1] + .114 * color[2]


def distance(a, b):
	return sum((x - y) ** 2 for x, y in zip(a, b))


def to_grays(image):
	"""Return the image in four grays and its two middle colours, light then dark."""
	counts = {color: n for n, color in image.getcolors(1 << 16)}
	middle = [c for c in counts if c not in (WHITE, BLACK)]
	mapped = {c: c for c in counts}
	# Stray colours, usually a few pixels, take the nearest of the others.
	while len(middle) > 2:
		rare = min(middle, key=counts.get)
		middle.remove(rare)
		nearest = min(middle + [WHITE, BLACK], key=lambda c: distance(c, rare))
		mapped = {c: nearest if to == rare else to for c, to in mapped.items()}
		counts[nearest] = counts.get(nearest, 0) + counts[rare]
	middle.sort(key=luma, reverse=True)
	gray = {WHITE: 255, BLACK: 0}
	if middle:
		gray[middle[0]] = 170 if len(middle) == 2 else 85
		gray[middle[-1]] = 85
	out = Image.new('L', image.size)
	out.putdata([gray[mapped[p]] for p in list(image.getdata())])
	return out, [middle[0], middle[-1]] if middle else [(168,) * 3, (80,) * 3]


def crop_back(front):
	"""Fit a sprite in 48x48: centred, standing on the edge or cut off at the legs."""
	left, top, right, bottom = front.point(lambda p: 255 - p).getbbox()
	x = (48 - (right - left)) // 2 - left
	y = 48 - bottom if bottom - top <= 48 else -top
	back = Image.new('L', (48, 48), 255)
	back.paste(front, (x, y))
	return back


def question_mark():
	image = Image.new('RGB', (56, 56), WHITE)
	for y, row in enumerate(QUESTION_MARK):
		for x, dot in enumerate(row):
			if dot == '#':
				image.paste(BLACK, (12 + x * 4, 6 + y * 4, 16 + x * 4, 10 + y * 4))
	return image


def palette(colors):
	rows = ''.join('\tRGB %02d, %02d, %02d\n' % tuple(v >> 3 for v in color) for color in colors)
	return f'\n{rows}\n'


def art_paths():
	"""Species index -> the front, back and palette folders and animation files it uses."""
	pics = re.findall(r'^\tpics (\w+)', read('data/pokemon/pic_pointers.asm'), re.M)
	graphics = read('gfx/pokemon.asm')
	folders = re.findall(r'^INCLUDE "(.+)/normal\.pal"', read('data/pokemon/palettes.asm'), re.M)
	scripts = [read(f'gfx/pokemon/{name}.asm') for name in ('anims', 'extras')]
	paths = {}
	for i, (name, palette_folder) in enumerate(zip(pics, folders), 1):
		front = re.search(rf'^{name}Frontpic:\s+INCBIN "(.+)/front\.', graphics, re.M)
		back = re.search(rf'^{name}Backpic:(?:\n\w+Backpic:)*\s+INCBIN "(.+)/back\.', graphics, re.M)
		anims = [re.search(rf'^{name}Animation(?:Extra)?:+(?:\s*\n\w+:+)*\s+INCLUDE "(.+)"', text, re.M) for text in scripts]
		if front and back and all(anims):
			paths[i] = front[1], back[1], palette_folder, [anim[1] for anim in anims]
	return paths


def main():
	args = [a for a in sys.argv[1:] if a != '--backs']
	if not args:
		raise SystemExit(__doc__)
	images, paths = sheet_images(args[0]), art_paths()
	for row in load_roster():
		if args[1:] and row['digimon'] not in args[1:]:
			continue
		front_dir, back_dir, palette_dir, anims = paths[int(row['id'], 16)]
		number = int(row['dex'])
		art = images.get((number, 'front')) or question_mark()
		front, colors = to_grays(art)
		if '--backs' in sys.argv:
			own = images.get((number, 'back'))
			(to_grays(own)[0] if own else crop_back(front)).save(f'{back_dir}/back.png')
		else:
			front.save(f'{front_dir}/front.png')
			write(f'{palette_dir}/normal.pal', palette(colors))
			for path in anims:
				write(path, STILL)


if __name__ == '__main__':
	main()
