	bst 260,  45,  45,  40,  40,  35,  55
	;   bst   hp  atk  def  sat  sdf  spe

	db DRAGON, DRAGON ; type
	db 45 ; catch rate
	db 55 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F12_5, HATCH_FASTER ; gender ratio, step cycles to hatch

	abilities_for DEMIVEEMON, CUTE_CHARM, HUSTLE, GUTS
	db GROWTH_FAST ; growth rate
	dn EGG_NONE, EGG_NONE ; egg groups

	ev_yield 1 Spe

	; tm/hm learnset
	tmhm DRAGON_CLAW, CURSE, ROAR, TOXIC, HIDDEN_POWER, PROTECT, IRON_TAIL, RETURN, DOUBLE_TEAM, FLAMETHROWER, SUBSTITUTE, FACADE, REST, ATTRACT, DRAGON_PULSE, CHARM, ENDURE, HEADBUTT, ROLLOUT, SLEEP_TALK, SWAGGER
	; end
