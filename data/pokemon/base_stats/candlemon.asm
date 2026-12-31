	bst 330,  50,  25,  50,  85,  75,  45
	;   bst   hp  atk  def  sat  sdf  spe

	db FIRE, FIRE ; type
	db 120 ; catch rate
	db 99 ; base exp
	db ORAN_BERRY, ORAN_BERRY ; held items
	dn GENDER_F75, HATCH_FASTER ; gender ratio, step cycles to hatch

	abilities_for CANDLEMON, FLAME_BODY, FLASH_FIRE, OWN_TEMPO
	db GROWTH_FAST ; growth rate
	dn EGG_FAIRY, EGG_FAIRY ; egg groups

	ev_yield 1 SAt

	; tm/hm learnset
	tmhm CURSE, CALM_MIND, TOXIC, HIDDEN_POWER, SUNNY_DAY, LIGHT_SCREEN, PROTECT, RETURN, SHADOW_BALL, DOUBLE_TEAM, REFLECT, FLAMETHROWER, FIRE_BLAST, SUBSTITUTE, FACADE, FLAME_CHARGE, REST, ATTRACT, WILL_O_WISP, FLASH, ENDURE, FIRE_PUNCH, HEADBUTT, SKILL_SWAP, SLEEP_TALK, SWAGGER, TRICK
	; end
