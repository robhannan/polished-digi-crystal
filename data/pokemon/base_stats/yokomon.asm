	bst 260,  45,  30,  40,  55,  55,  35
	;   bst   hp  atk  def  sat  sdf  spe

	db GRASS, GRASS ; type
	db 190 ; catch rate
	db 55 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_MEDIUM_FAST ; gender ratio, step cycles to hatch

	abilities_for YOKOMON, CHLOROPHYLL, NATURAL_CURE, LEAF_GUARD
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_FAIRY, EGG_PLANT ; egg groups

	ev_yield 1 SAt

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SUNNY_DAY, PROTECT, GIGA_DRAIN, RETURN, DOUBLE_TEAM, SUBSTITUTE, FACADE, REST, ATTRACT, ENERGY_BALL, FLASH, ENDURE, HEADBUTT, ROLLOUT, SEED_BOMB, SLEEP_TALK, SWAGGER
	; end
