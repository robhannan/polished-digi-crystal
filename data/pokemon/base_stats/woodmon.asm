	bst 420,  95,  85,  95,  50,  75,  20
	;   bst   hp  atk  def  sat  sdf  spe

	db GRASS, GRASS ; type
	db 75 ; catch rate
	db 151 ; base exp
	db GOLD_LEAF, NO_ITEM ; held items
	dn GENDER_F50, HATCH_MEDIUM_FAST ; gender ratio, step cycles to hatch

	abilities_for WOODMON, HARVEST, SAP_SIPPER, REGENERATOR
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_PLANT, EGG_PLANT ; egg groups

	ev_yield 1 HP, 1 Def

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SUNNY_DAY, PROTECT, GIGA_DRAIN, BULLDOZE, SOLAR_BEAM, RETURN, ROCK_SMASH, DOUBLE_TEAM, SUBSTITUTE, FACADE, REST, ATTRACT, ENERGY_BALL, FLASH, STRENGTH, BODY_SLAM, DEFENSE_CURL, ENDURE, HEADBUTT, SEED_BOMB, SLEEP_TALK, SWAGGER
	; end
