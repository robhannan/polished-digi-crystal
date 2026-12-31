	bst 330,  35,  70,  50,  45,  45,  85
	;   bst   hp  atk  def  sat  sdf  spe

	db BUG, BUG ; type
	db 120 ; catch rate
	db 99 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_MEDIUM_FAST ; gender ratio, step cycles to hatch

	abilities_for FANBEEMON, SWARM, HONEY_GATHER, SNIPER
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_BUG, EGG_BUG ; egg groups

	ev_yield 1 Spe

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SUNNY_DAY, HONE_CLAWS, PROTECT, GIGA_DRAIN, RETURN, DOUBLE_TEAM, AERIAL_ACE, SUBSTITUTE, FACADE, REST, ATTRACT, STEEL_WING, LEECH_LIFE, FALSE_SWIPE, X_SCISSOR, ACROBATICS, SHADOW_CLAW, POISON_JAB, U_TURN, SWORDS_DANCE, CUT, FLY, AGILITY, ENDURE, HEADBUTT, SLEEP_TALK, SWAGGER
	; end
