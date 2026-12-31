	bst 260,  40,  40,  30,  45,  40,  65
	;   bst   hp  atk  def  sat  sdf  spe

	db FLYING, FLYING ; type
	db 190 ; catch rate
	db 55 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FAST ; gender ratio, step cycles to hatch

	abilities_for POROMON, KEEN_EYE, RUN_AWAY, EARLY_BIRD
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_FLYING, EGG_FLYING ; egg groups

	ev_yield 1 Spe

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, PROTECT, RETURN, DOUBLE_TEAM, SWIFT, AERIAL_ACE, SUBSTITUTE, FACADE, REST, ATTRACT, ROOST, ACROBATICS, AGILITY, ENDURE, HEADBUTT, SLEEP_TALK, SWAGGER
	; end
