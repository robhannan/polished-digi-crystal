	bst 200,  40,  25,  30,  40,  40,  25
	;   bst   hp  atk  def  sat  sdf  spe

	db GRASS, GRASS ; type
	db 255 ; catch rate
	db 40 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F12_5, HATCH_MEDIUM_FAST ; gender ratio, step cycles to hatch

	abilities_for NYOKOMON, CHLOROPHYLL, LEAF_GUARD, OVERCOAT
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_MONSTER, EGG_PLANT ; egg groups

	ev_yield 1 HP

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SUNNY_DAY, PROTECT, GIGA_DRAIN, RETURN, DOUBLE_TEAM, SUBSTITUTE, FACADE, REST, ATTRACT, ENERGY_BALL, FLASH, CHARM, ENDURE, HEADBUTT, ROLLOUT, SEED_BOMB, SLEEP_TALK, SWAGGER
	; end
