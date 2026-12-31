	bst 250,  45,  25,  75,  20,  65,  20
	;   bst   hp  atk  def  sat  sdf  spe

	db BUG, BUG ; type
	db 190 ; catch rate
	db 52 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FAST ; gender ratio, step cycles to hatch

	abilities_for MINOMON, SHED_SKIN, SWARM, OVERCOAT
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_BUG, EGG_BUG ; egg groups

	ev_yield 1 Def

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SUNNY_DAY, PROTECT, GIGA_DRAIN, RETURN, DOUBLE_TEAM, SUBSTITUTE, FACADE, REST, ATTRACT, LEECH_LIFE, X_SCISSOR, U_TURN, DEFENSE_CURL, ENDURE, HEADBUTT, ROLLOUT, SEED_BOMB, SLEEP_TALK, SWAGGER
	; end
