#!/usr/bin/env python3
"""Make the title screen's pictures of Digimon from their front sprites.

Usage: python3 tools/digimon/title_screen.py

The title screen is black, so a picture needs a black background, and an
outline that keeps its black parts visible. Its silhouette, which shows while
it digivolves, goes below it. Run this again after changing a front sprite, or
after adding a Digimon to gfx/title/digimon.asm.
"""

import os
import re

from PIL import Image

SIZE = 56
MARGIN = 4 # 7 tiles can't be centered on the screen, but 8 can
WHITE, LIGHT, DARK, BLACK = 255, 170, 85, 0

# Front sprites use white for the background and for white parts. Background
# that the Digimon encloses can't be told apart, so it is listed here, as one
# position in each gap. Look for new gaps after changing a front sprite.
GAPS = {
	'agumon': [(33, 17)], # below the claws of the raised arm
	'greymon_plain': [(25, 44)], # between the legs
	'wrgrowlmon': [(38, 13), (19, 30), (18, 32), (17, 33)], # inside the cable, under the arm
	'mseadramon': [(34, 50)], # inside the tail
	'mtlseadrmn_plain': [(21, 45), (32, 45), (28, 34)], # between the coils
	'numemon_plain': [(25, 26)], # between the eyes
	'cherubimon': [(18, 29), (36, 29), (27, 45), (27, 52)], # beside the body, between the legs
	'diaboromon_plain': [(45, 27), (31, 36)], # inside the arms
}
# These need the outline in their gaps too: Agumon's shoulder and Numemon's
# eyestalks would only have it on one side, and Diaboromon's black arms would
# blend in.
OUTLINED_GAPS = {'agumon', 'numemon_plain', 'diaboromon_plain'}
# The outline would fill small gaps, so it leaves out these positions.
NOT_OUTLINED = {
	'agumon': [(33, 16), (33, 17), (35, 17)], # next to the claws
}


def pictures():
	"""The pictures that the title screen uses."""
	with open('gfx/title/digimon.asm') as file:
		return re.findall(r'gfx/title/digimon/(\w+)\.2bpp', file.read())


def neighbors(x, y):
	return (x - 1, y), (x + 1, y), (x, y - 1), (x, y + 1)


def draw(front, gaps, outline_gaps, not_outlined):
	"""A 64x112 picture from a front sprite: the Digimon, then its silhouette."""
	sprite = {(x + MARGIN, y): front.getpixel((x, y)) for x in range(SIZE) for y in range(SIZE)}
	width = SIZE + 2 * MARGIN

	def fill(queue):
		"""All the white that can be reached from the positions in queue."""
		found = set()
		while queue:
			x, y = queue.pop()
			if (x, y) not in found and -1 <= x <= width and -1 <= y <= SIZE and sprite.get((x, y), WHITE) == WHITE:
				found.add((x, y))
				queue += neighbors(x, y)
		return found

	background = fill([(-1, -1)])
	holes = set()
	for x, y in gaps:
		hole = fill([(x + MARGIN, y)])
		assert hole and not hole & background, f'({x}, {y}) is not in a gap'
		holes |= hole
	if outline_gaps:
		background |= holes
		holes = {(x + MARGIN, y) for x, y in not_outlined}
	picture = Image.new('L', (width, SIZE * 2), BLACK)
	for y in range(SIZE):
		for x in range(width):
			if (x, y) in holes:
				continue
			if (x, y) not in background:
				picture.putpixel((x, y), sprite[x, y])
				picture.putpixel((x, y + SIZE), WHITE)
			elif any(sprite.get(pos) == BLACK for pos in neighbors(x, y)):
				picture.putpixel((x, y), DARK)
				picture.putpixel((x, y + SIZE), WHITE)
	return picture


def main():
	os.makedirs('gfx/title/digimon', exist_ok=True)
	for name in pictures():
		front = Image.open(f'gfx/pokemon/{name}/front.png').convert('L').crop((0, 0, SIZE, SIZE))
		# Save grays with 2 bits per pixel, like the other graphics.
		gray = draw(front, GAPS.get(name, ()), name in OUTLINED_GAPS, NOT_OUTLINED.get(name, ()))
		picture = Image.new('P', gray.size)
		picture.putpalette([v for level in (BLACK, DARK, LIGHT, WHITE) for v in (level,) * 3])
		picture.putdata([level // 85 for level in gray.tobytes()])
		picture.save(f'gfx/title/digimon/{name}.png', bits=2, optimize=True)


if __name__ == '__main__':
	main()
