	bst 410, 110,  50,  65,  65,  95,  25
	;   bst   hp  atk  def  sat  sdf  spe

	db POISON, POISON ; type
	db 75 ; catch rate
	db 148 ; base exp
	db BLACK_SLUDGE, NUGGET ; held items
	dn GENDER_F50, HATCH_MEDIUM_FAST ; gender ratio, step cycles to hatch

	abilities_for NUMEMON, STENCH, STICKY_HOLD, GLUTTONY
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_INDETERMINATE, EGG_INDETERMINATE ; egg groups

	ev_yield 2 HP

	; tm/hm learnset
	tmhm CURSE, TOXIC, VENOSHOCK, HIDDEN_POWER, PROTECT, BULLDOZE, RETURN, ROCK_SMASH, DOUBLE_TEAM, SLUDGE_BOMB, SUBSTITUTE, FACADE, REST, ATTRACT, POISON_JAB, STRENGTH, BODY_SLAM, DEFENSE_CURL, ENDURE, HEADBUTT, PAY_DAY, SLEEP_TALK, SWAGGER
	; end
