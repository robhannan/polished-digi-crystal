	bst 330,  45,  45,  70,  55,  70,  45
	;   bst   hp  atk  def  sat  sdf  spe

	db BUG, BUG ; type
	db 120 ; catch rate
	db 99 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FAST ; gender ratio, step cycles to hatch

	abilities_for WORMMON, SHED_SKIN, SWARM, STICKY_HOLD
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_BUG, EGG_BUG ; egg groups

	ev_yield 1 Def

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SUNNY_DAY, HONE_CLAWS, PROTECT, GIGA_DRAIN, BULLDOZE, RETURN, ROCK_SMASH, DOUBLE_TEAM, AERIAL_ACE, SUBSTITUTE, FACADE, REST, ATTRACT, LEECH_LIFE, FALSE_SWIPE, X_SCISSOR, SHADOW_CLAW, POISON_JAB, U_TURN, CUT, STRENGTH, BODY_SLAM, DEFENSE_CURL, ENDURE, HEADBUTT, ROLLOUT, SLEEP_TALK, SWAGGER
	; end
