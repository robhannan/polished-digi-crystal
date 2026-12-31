; Orange Pokémon in water

	def_water_wildmons SHAMOUTI_ISLAND
	db 6 percent ; encounter rate
	wildmon LEVEL_FROM_BADGES - 2, COELAMON
	wildmon LEVEL_FROM_BADGES + 0, SHELLMON
	wildmon LEVEL_FROM_BADGES + 2, WHAMON
	end_water_wildmons

	def_water_wildmons BEAUTIFUL_BEACH
	db 6 percent ; encounter rate
	wildmon LEVEL_FROM_BADGES - 2, GESOMON
	wildmon LEVEL_FROM_BADGES + 0, IKKAKUMON
	wildmon LEVEL_FROM_BADGES + 2, MSEADRAMON
	end_water_wildmons

	def_water_wildmons WARM_BEACH
	db 6 percent ; encounter rate
	wildmon LEVEL_FROM_BADGES - 2, SEADRA
	wildmon LEVEL_FROM_BADGES + 0, SEADRA
	wildmon LEVEL_FROM_BADGES + 2, ZUDOMON
	end_water_wildmons

	def_water_wildmons SHAMOUTI_COAST
	db 6 percent ; encounter rate
	wildmon LEVEL_FROM_BADGES + 2, IKKAKUMON
	wildmon LEVEL_FROM_BADGES + 0, MANTINE
	wildmon LEVEL_FROM_BADGES - 2, REMORAID
	end_water_wildmons

	def_water_wildmons ROCKY_BEACH
	db 6 percent ; encounter rate
	wildmon LEVEL_FROM_BADGES - 2, COELAMON
	wildmon LEVEL_FROM_BADGES + 0, SHELLMON
	wildmon LEVEL_FROM_BADGES + 2, WHAMON
	end_water_wildmons

	def_water_wildmons SHAMOUTI_SHRINE_RUINS
	db 6 percent ; encounter rate
	wildmon LEVEL_FROM_BADGES - 2, GESOMON
	wildmon LEVEL_FROM_BADGES + 0, IKKAKUMON
	wildmon LEVEL_FROM_BADGES + 2, MSEADRAMON
	end_water_wildmons

	def_water_wildmons NAVEL_ROCK_OUTSIDE
	db 6 percent ; encounter rate
	wildmon 80, WHAMON
	wildmon 80, STARMIE
	wildmon 80, PLESIOMON
	end_water_wildmons

	db -1 ; end
