	bst 330,  55,  45,  45,  65,  65,  55
	;   bst   hp  atk  def  sat  sdf  spe

	db NORMAL, FLYING ; type
	db 120 ; catch rate
	db 99 ; base exp
	db NO_ITEM, SHARP_BEAK ; held items
	dn GENDER_F50, HATCH_FAST ; gender ratio, step cycles to hatch

	abilities_for PATAMON, WIND_RIDER, SERENE_GRACE, SCRAPPY
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_FLYING, EGG_FLYING ; egg groups

	ev_yield 1 SAt

	; tm/hm learnset
	tmhm CURSE, ROAR, TOXIC, HIDDEN_POWER, PROTECT, RETURN, DOUBLE_TEAM, SWIFT, AERIAL_ACE, SUBSTITUTE, FACADE, REST, ATTRACT, STEEL_WING, ROOST, ACROBATICS, FLY, AGILITY, BATON_PASS, BODY_SLAM, CHARM, DOUBLE_EDGE, ENDURE, HEADBUTT, HYPER_VOICE, SLEEP_TALK, SWAGGER
	; end
