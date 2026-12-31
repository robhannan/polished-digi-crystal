	bst 330,  50,  45,  45,  60,  45,  85
	;   bst   hp  atk  def  sat  sdf  spe

	db WATER, WATER ; type
	db 120 ; catch rate
	db 99 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for SWIMMON, SWIFT_SWIM, WATER_VEIL, RATTLED
	db GROWTH_SLOW ; growth rate
	dn EGG_WATER_2, EGG_DRAGON ; egg groups

	ev_yield 1 Spe

	; tm/hm learnset
	tmhm
	; end
