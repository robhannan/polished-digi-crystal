	bst 330,  45,  45,  45,  70,  55,  70
	;   bst   hp  atk  def  sat  sdf  spe

	db FLYING, FLYING ; type
	db 120 ; catch rate
	db 99 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_MEDIUM_FAST ; gender ratio, step cycles to hatch

	abilities_for BIYOMON, KEEN_EYE, CUTE_CHARM, FLASH_FIRE
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_FAIRY, EGG_PLANT ; egg groups

	ev_yield 1 SAt

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, HONE_CLAWS, PROTECT, RETURN, DOUBLE_TEAM, FLAMETHROWER, SWIFT, AERIAL_ACE, SUBSTITUTE, FACADE, REST, ATTRACT, STEEL_WING, ROOST, FALSE_SWIPE, ACROBATICS, SHADOW_CLAW, CUT, FLY, AGILITY, ENDURE, HEADBUTT, SLEEP_TALK, SWAGGER
	; end
