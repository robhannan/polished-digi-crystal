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


def pictures():
	"""The pictures that the title screen uses."""
	with open('gfx/title/digimon.asm') as file:
		return re.findall(r'gfx/title/digimon/(\w+)\.2bpp', file.read())


def neighbors(x, y):
	return (x - 1, y), (x + 1, y), (x, y - 1), (x, y + 1)


def draw(front):
	"""A 64x112 picture from a front sprite: the Digimon, then its silhouette."""
	sprite = {(x + MARGIN, y): front.getpixel((x, y)) for x in range(SIZE) for y in range(SIZE)}
	width = SIZE + 2 * MARGIN
	# The background is all the white that can be reached from the edges.
	background = set()
	queue = [(x, y) for x in range(-1, width + 1) for y in range(-1, SIZE + 1)
		if x in (-1, width) or y in (-1, SIZE)]
	while queue:
		x, y = queue.pop()
		if (x, y) in background or not (-1 <= x <= width and -1 <= y <= SIZE):
			continue
		if sprite.get((x, y), WHITE) == WHITE:
			background.add((x, y))
			queue += neighbors(x, y)
	picture = Image.new('L', (width, SIZE * 2), BLACK)
	for y in range(SIZE):
		for x in range(width):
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
		gray = draw(front)
		picture = Image.new('P', gray.size)
		picture.putpalette([v for level in (BLACK, DARK, LIGHT, WHITE) for v in (level,) * 3])
		picture.putdata([level // 85 for level in gray.tobytes()])
		picture.save(f'gfx/title/digimon/{name}.png', bits=2, optimize=True)


if __name__ == '__main__':
	main()
