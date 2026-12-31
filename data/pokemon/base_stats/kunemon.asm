	bst 320,  50,  50,  45,  70,  45,  60
	;   bst   hp  atk  def  sat  sdf  spe

	db BUG, ELECTRIC ; type
	db 120 ; catch rate
	db 96 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_MEDIUM_FAST ; gender ratio, step cycles to hatch

	abilities_for KUNEMON, STATIC, SWARM, COMPOUND_EYES
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_BUG, EGG_BUG ; egg groups

	ev_yield 1 SAt

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SUNNY_DAY, HYPER_BEAM, PROTECT, RAIN_DANCE, GIGA_DRAIN, THUNDERBOLT, THUNDER, RETURN, DOUBLE_TEAM, FLASH_CANNON, SUBSTITUTE, FACADE, REST, ATTRACT, LEECH_LIFE, X_SCISSOR, WILD_CHARGE, U_TURN, FLASH, VOLT_SWITCH, THUNDER_WAVE, ENDURE, HEADBUTT, SLEEP_TALK, SWAGGER, ZAP_CANNON
	; end
