	bst 190,  25,  25,  20,  45,  20,  55
	;   bst   hp  atk  def  sat  sdf  spe

	db POISON, POISON ; type
	db 255 ; catch rate
	db 38 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F0, HATCH_MEDIUM_SLOW ; gender ratio, step cycles to hatch

	abilities_for KURAMON, RUN_AWAY, POISON_POINT, DOWNLOAD
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_NONE, EGG_NONE ; egg groups

	ev_yield 1 Spe

	; tm/hm learnset
	tmhm CURSE, TOXIC, VENOSHOCK, HIDDEN_POWER, PROTECT, RETURN, SHADOW_BALL, DOUBLE_TEAM, SLUDGE_BOMB, SUBSTITUTE, FACADE, REST, ATTRACT, POISON_JAB, ENDURE, HEADBUTT, SLEEP_TALK, SWAGGER
	; end
