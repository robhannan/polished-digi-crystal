	bst 260,  30,  40,  30,  65,  30,  65
	;   bst   hp  atk  def  sat  sdf  spe

	db GHOST, POISON ; type
	db 190 ; catch rate
	db 55 ; base exp
	db NO_ITEM, SPELL_TAG ; held items
	dn GENDER_F50, HATCH_MEDIUM_FAST ; gender ratio, step cycles to hatch

	abilities_for TSUMEMON, LEVITATE, DOWNLOAD, ADAPTABILITY
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_INDETERMINATE, EGG_INDETERMINATE ; egg groups

	ev_yield 1 SAt

	; tm/hm learnset
	tmhm CURSE, TOXIC, VENOSHOCK, HIDDEN_POWER, PROTECT, RETURN, SHADOW_BALL, DOUBLE_TEAM, SLUDGE_BOMB, SUBSTITUTE, FACADE, REST, ATTRACT, DARK_PULSE, WILL_O_WISP, SHADOW_CLAW, POISON_JAB, DREAM_EATER, ENDURE, HEADBUTT, SLEEP_TALK, SWAGGER, TRICK
	; end
