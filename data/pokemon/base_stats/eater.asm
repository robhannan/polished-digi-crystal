	; If you change the BST, update data/pokemon/base_exp_exceptions.asm
	bst 670, 140, 120,  85, 140,  85, 100
	;   bst   hp  atk  def  sat  sdf  spe

	db UNKNOWN_T, UNKNOWN_T ; type
	db 3 ; catch rate
	db 255 ; base exp
	db OVAL_STONE, LUCKY_EGG ; held items
	dn GENDER_F100, HATCH_SLOWEST ; gender ratio, step cycles to hatch

	abilities_for EATER, UNAWARE, REGENERATOR, SHADOW_TAG
	db GROWTH_FAST ; growth rate
	dn EGG_FAIRY, EGG_FAIRY ; egg groups

	ev_yield 2 HP, 1 SAt

	; tm/hm learnset
	tmhm CURSE, CALM_MIND, TOXIC, HIDDEN_POWER, HYPER_BEAM, LIGHT_SCREEN, PROTECT, BULLDOZE, RETURN, PSYCHIC, SHADOW_BALL, ROCK_SMASH, DOUBLE_TEAM, REFLECT, FLASH_CANNON, SUBSTITUTE, FACADE, REST, ATTRACT, DARK_PULSE, DRAGON_PULSE, GIGA_IMPACT, FLASH, VOLT_SWITCH, STRENGTH, BODY_SLAM, DEFENSE_CURL, ENDURE, HEADBUTT, SKILL_SWAP, SLEEP_TALK, SWAGGER, TRICK, ZAP_CANNON
	; end
