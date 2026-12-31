	bst 260,  40,  50,  30,  50,  30,  60
	;   bst   hp  atk  def  sat  sdf  spe

	db DARK, DARK ; type
	db 190 ; catch rate
	db 55 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FAST ; gender ratio, step cycles to hatch

	abilities_for PAGUMON, PICKUP, RUN_AWAY, PRANKSTER
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_FLYING, EGG_FLYING ; egg groups

	ev_yield 1 Spe

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, PROTECT, RETURN, SHADOW_BALL, DOUBLE_TEAM, SUBSTITUTE, FACADE, REST, ATTRACT, THIEF, DARK_PULSE, ENDURE, HEADBUTT, KNOCK_OFF, PAY_DAY, SLEEP_TALK, SUCKER_PUNCH, SWAGGER
	; end
