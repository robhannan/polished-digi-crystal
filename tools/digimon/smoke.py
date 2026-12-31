#!/usr/bin/env python3
"""Put every Digimon in a battle in an emulator and save contact sheets.

Usage: python3 tools/digimon/smoke.py ROM.gbc OUTDIR [--part N/M] [--ids 10,5c]

Starts a new game, then for each roster entry gives the player that Digimon and
starts a wild battle against the same one, so its back, front, name and palette
are all on screen. It fails if the battle never starts or the wrong species
turns up. --part 1/4 runs the first quarter, so parts can run side by side.

Needs Pillow and PyBoy, and the .sym file next to the ROM.
"""

import argparse
import io
import os

from PIL import Image, ImageDraw
from pyboy import PyBoy

from roster import load_roster

WIDTH, HEIGHT, PER_ROW = 160, 144, 8


class Game:
	def __init__(self, rom):
		self.sym = {}
		with open(os.path.splitext(rom)[0] + '.sym') as f:
			for line in f:
				parts = line.split()
				if len(parts) == 2 and ':' in parts[0]:
					bank, address = parts[0].split(':')
					self.sym[parts[1]] = int(bank, 16), int(address, 16)
		self.boy = PyBoy(rom, window='null', cgb=True, sound_emulated=False)
		self.boy.set_emulation_speed(0)
		self.start_new_game()

	def start_new_game(self):
		"""Mash through the intro until the overworld is running."""
		frames = []
		self.boy.hook_register(*self.sym['HandleMap'], frames.append, None)
		for i in range(2500):
			self.boy.button('start' if i % 5 == 4 else 'a', 4)
			self.boy.tick(12, True)
			if len(frames) > 3:
				break
		else:
			raise RuntimeError('never reached the overworld')
		self.boy.hook_deregister(*self.sym['HandleMap'])
		self.boy.tick(200, True)
		self.state = io.BytesIO()
		self.boy.save_state(self.state)

	def address(self, name):
		bank, address = self.sym[name]
		return (bank, address) if 0xd000 <= address < 0xe000 else address

	def get(self, name):
		return self.boy.memory[self.address(name)]

	def set(self, name, value):
		self.boy.memory[self.address(name)] = value

	def call(self, name):
		"""Call a routine in any bank from whatever is running."""
		regs = self.boy.register_file
		for _ in range(300):
			if regs.PC < 0x4000:
				break
			self.boy.tick(1, True)
		bank, address = self.sym[name]
		regs.SP -= 2
		self.boy.memory[regs.SP] = regs.PC & 0xff
		self.boy.memory[regs.SP + 1] = regs.PC >> 8
		regs.A, regs.HL, regs.PC = bank, address, self.sym['FarCall_hl'][1]

	def run_script(self, name):
		"""Queue a map script, which the game runs once the map is idle.

		Calling StartBattle directly leaves the player's map sprite on the
		battle screen, because the map is never put away.
		"""
		bank, address = self.sym[name]
		position = self.address('wMapReentryScriptAddress')
		self.set('wMapReentryScriptBank', bank)
		for offset, byte in enumerate((address & 0xff, address >> 8)):
			self.boy.memory[position[0], position[1] + offset] = byte
		self.set('wMapReentryScriptQueueFlag', 1)

	def battle(self, species):
		"""Return a screenshot and the two species that took part."""
		# The form byte also holds the ninth bit of the species.
		species, form = species & 0xff, species >> 8 << 5 | 1
		self.state.seek(0)
		self.boy.load_state(self.state)
		for name, value in (('wPartyCount', 0), ('wMonType', 0), ('wCurPartySpecies', species),
				('wCurPartyLevel', 40), ('wCurForm', form)):
			self.set(name, value)
		self.call('TryAddMonToParty')
		self.boy.tick(90, False)
		for name, value in (('wOtherTrainerClass', 0), ('wTempWildMonSpecies', species),
				('wWildMonForm', form), ('wCurPartyLevel', 40), ('wBattleType', 0)):
			self.set(name, value)
		self.run_script('WildBattleScript')
		for i in range(75):
			if i in (45, 55):
				self.boy.button('a', 3)
			self.boy.tick(10, i == 74)
		return self.boy.screen.image.convert('RGB').copy(), (self.get('wBattleMonSpecies'), self.get('wEnemyMonSpecies'))


def main():
	parser = argparse.ArgumentParser()
	parser.add_argument('rom')
	parser.add_argument('outdir')
	parser.add_argument('--part', default='1/1')
	parser.add_argument('--ids')
	args = parser.parse_args()
	part, parts = map(int, args.part.split('/'))
	roster = sorted(load_roster(), key=lambda row: int(row['id'], 16))
	if args.ids:
		roster = [row for row in roster if row['id'] in args.ids.split(',')]
	size = -(-len(roster) // parts)
	roster = roster[(part - 1) * size:part * size]

	game, shots, bad = Game(args.rom), [], 0
	for row in roster:
		species = int(row['id'], 16)
		shot, seen = game.battle(species)
		if seen != (species & 0xff,) * 2:
			bad += 1
			print(f"{row['digimon']} ({row['id']}): battle had {seen}")
		ImageDraw.Draw(shot).text((2, 60), row['id'], fill='red')
		shots.append(shot)
	sheet = Image.new('RGB', (WIDTH * PER_ROW, HEIGHT * -(-len(shots) // PER_ROW)))
	for i, shot in enumerate(shots):
		sheet.paste(shot, (i % PER_ROW * WIDTH, i // PER_ROW * HEIGHT))
	os.makedirs(args.outdir, exist_ok=True)
	path = os.path.join(args.outdir, f'battles-{part}.png')
	sheet.save(path)
	print(f'{len(shots) - bad} of {len(shots)} battles fine, saved to {path}')
	raise SystemExit(bool(bad))


if __name__ == '__main__':
	main()
