	bst 250,  45,  25,  75,  20,  65,  20
	;   bst   hp  atk  def  sat  sdf  spe

	db BUG, BUG ; type
	db 190 ; catch rate
	db 52 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FAST ; gender ratio, step cycles to hatch

	abilities_for MINOMON, SHIELD_DUST, SHIELD_DUST, RUN_AWAY
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_BUG, EGG_BUG ; egg groups

	ev_yield 1 Def

	; tm/hm learnset
	tmhm
	; end
