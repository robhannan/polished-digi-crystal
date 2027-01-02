DEF EVOS_ATTACKS_STATE EQU -1
DEF EVOS_ATTACKS_LAST_LEVEL EQU -1
DEF EVOS_ATTACKS_CURRENT_MON EQUS ""
DEF EVOS_ATTACKS_FIRST EQU 1

MACRO evo_data
	if EVOS_ATTACKS_STATE == 0
		if !EVOS_ATTACKS_FIRST
			db -1 ; end of previous mon's moves
		endc
		REDEF EVOS_ATTACKS_FIRST EQU 0
		{EVOS_ATTACKS_CURRENT_MON}EvosAttacks:
	endc
	assert EVOS_ATTACKS_STATE != 2, "{EVOS_ATTACKS_CURRENT_MON} has evo_data after its learnset!"
	REDEF EVOS_ATTACKS_STATE EQU 1
	db \1 ; evolution type
	if \1 == EVOLVE_PARTY
		dp \2, PLAIN_FORM ; parameter
	else
		db \2 ; parameter
	endc
	if \1 == EVOLVE_STAT || \1 == EVOLVE_HOLDING || \1 == EVOLVE_LEVEL_IF
		db \3 ; ATK_*_DEF | time of day | EVO_*
		shift
	endc
	if _NARG > 3
		dp \3, \4
	else
		dp \3, PLAIN_FORM
	endc
ENDM

MACRO evos_attacks
	REDEF EVOS_ATTACKS_CURRENT_MON EQUS "\1"
	assert EVOS_ATTACKS_STATE != 0, "Empty learnset preceding {EVOS_ATTACKS_CURRENT_MON}!"
	REDEF EVOS_ATTACKS_STATE EQU 0
	REDEF EVOS_ATTACKS_LAST_LEVEL EQU -1
ENDM

; For split banks, adds a terminator and resets tracking
MACRO end_evos_attacks
	assert EVOS_ATTACKS_STATE != 0, "Empty learnset for {EVOS_ATTACKS_CURRENT_MON}!"
	db -1
	REDEF EVOS_ATTACKS_STATE EQU -1
	REDEF EVOS_ATTACKS_FIRST EQU 1
ENDM

MACRO learnset
	REDEF EVOS_ATTACKS_FIRST EQU 0
	if \1 < EVOS_ATTACKS_LAST_LEVEL
		warn "{EVOS_ATTACKS_CURRENT_MON} learns \2 at a lower level than previous move!"
	endc
	if EVOS_ATTACKS_LAST_LEVEL == -1 && \1 != 1
		warn "{EVOS_ATTACKS_CURRENT_MON} learns its first move at level \1 instead of level 1!"
	endc
	if \1 < 1 || \1 > 100
		warn "{EVOS_ATTACKS_CURRENT_MON} learns a move at level \1, which should be impossible!"
	endc
	REDEF EVOS_ATTACKS_LAST_LEVEL EQU \1
	if EVOS_ATTACKS_STATE != 2
		if EVOS_ATTACKS_STATE == 0
			{EVOS_ATTACKS_CURRENT_MON}EvosAttacks:
		endc
		db -1 ; end of evolutions and, if there were no evos, previous mon's moves
	endc
	REDEF EVOS_ATTACKS_STATE EQU 2
	db \1 ; level
	db \2 ; move
ENDM


SECTION "Evolutions and Attacks", ROMX

INCLUDE "data/pokemon/evolution_moves.asm"

INCLUDE "data/pokemon/evos_attacks_pointers.asm"

EvosAttacks::

	evos_attacks Nyokomon
	evo_data EVOLVE_LEVEL_IF, 7, EVO_NEGLECTED, MINOMON
	evo_data EVOLVE_LEVEL_IF, 7, EVO_FRIENDLY, POROMON
	evo_data EVOLVE_LEVEL_IF, 7, EVO_NIGHT, TANEMON
	evo_data EVOLVE_LEVEL, 7, YOKOMON
	learnset 1, ABSORB
	learnset 1, GROWL
	learnset 5, GROWTH
	learnset 9, MEGA_DRAIN
	learnset 13, STUN_SPORE
	learnset 17, RAZOR_LEAF
	learnset 22, CHARM
	learnset 27, LEECH_SEED
	learnset 32, GIGA_DRAIN

	evos_attacks Punimon
	evo_data EVOLVE_LEVEL_IF, 7, EVO_NEGLECTED, PAGUMON
	evo_data EVOLVE_LEVEL_IF, 7, EVO_FRIENDLY, MOTIMON
	evo_data EVOLVE_LEVEL_IF, 7, EVO_TEN_WINS * 1, NYAROMON
	evo_data EVOLVE_LEVEL_IF, 7, EVO_NIGHT, BUKAMON
	evo_data EVOLVE_LEVEL, 7, TSUNOMON
	learnset 1, TACKLE
	learnset 1, GROWL
	learnset 5, MINIMIZE
	learnset 9, HEADBUTT
	learnset 13, CHARM
	learnset 17, SWIFT
	learnset 22, TAKE_DOWN
	learnset 27, REST
	learnset 32, HYPER_VOICE

	evos_attacks Botamon
	evo_data EVOLVE_LEVEL_IF, 7, EVO_FRIENDLY | EVO_DAY, GUMMYMON
	evo_data EVOLVE_LEVEL_IF, 7, EVO_FRIENDLY | EVO_NIGHT, KOKOMON
	evo_data EVOLVE_LEVEL_IF, 7, EVO_TEN_WINS * 1, DEMIVEEMON
	evo_data EVOLVE_LEVEL_IF, 7, EVO_NIGHT, TOKOMON
	evo_data EVOLVE_LEVEL, 7, KOROMON
	learnset 1, TACKLE
	learnset 1, SPLASH
	learnset 5, DEFENSE_CURL
	learnset 9, HEADBUTT
	learnset 13, CHARM
	learnset 17, BODY_SLAM
	learnset 22, REST
	learnset 27, ENCORE
	learnset 32, DOUBLE_EDGE

	evos_attacks Guilmon
	evo_data EVOLVE_LEVEL_IF, 28, EVO_NEGLECTED, TYRANNOMON
	evo_data EVOLVE_LEVEL_IF, 28, EVO_TEN_WINS * 4, STRKDRAMON
	evo_data EVOLVE_LEVEL, 28, GROWLMON
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 5, EMBER
	learnset 9, BITE
	learnset 13, METAL_CLAW
	learnset 17, FLAME_CHARGE
	learnset 22, SLASH
	learnset 27, FIRE_PUNCH
	learnset 32, DRAGON_CLAW
	learnset 37, FLAMETHROWER
	learnset 43, CRUNCH
	learnset 49, FLARE_BLITZ

	evos_attacks Growlmon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_NEGLECTED, SKLGREYMON
	evo_data EVOLVE_LEVEL_IF, 40, EVO_TEN_WINS * 6, MEGADRAMON
	evo_data EVOLVE_LEVEL, 40, WRGROWLMON
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, EMBER
	learnset 11, BITE
	learnset 16, METAL_CLAW
	learnset 21, FLAME_CHARGE
	learnset 26, FIRE_PUNCH
	learnset 32, SLASH
	learnset 38, DRAGON_CLAW
	learnset 44, FLAMETHROWER
	learnset 50, CRUNCH
	learnset 57, FLARE_BLITZ

	evos_attacks Tyrannomon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_NEGLECTED, SKLGREYMON
	evo_data EVOLVE_LEVEL_IF, 40, EVO_TEN_WINS * 6, MEGADRAMON
	evo_data EVOLVE_LEVEL, 40, MTLTYRNMON
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, DRAGON_RAGE
	learnset 11, BITE
	learnset 16, EMBER
	learnset 21, SCARY_FACE
	learnset 26, DRAGON_CLAW
	learnset 32, SLASH
	learnset 38, FLAMETHROWER
	learnset 44, IRON_TAIL
	learnset 50, DRAGON_DANCE
	learnset 57, OUTRAGE

	evos_attacks Garurumon
	evo_data EVOLVE_ITEM, CREST_FRIENDSHIP, MTLGARURMN
	evo_data EVOLVE_LEVEL_IF, 40, EVO_FRIENDLY, MAMMOTHMON
	evo_data EVOLVE_LEVEL, 40, WRGARURMON
	learnset 1, TACKLE
	learnset 1, LEER
	learnset 6, ICE_SHARD
	learnset 11, BITE
	learnset 16, QUICK_ATTACK
	learnset 21, ICY_WIND
	learnset 26, ICE_PUNCH
	learnset 32, SLASH
	learnset 38, AGILITY
	learnset 44, CRUNCH
	learnset 50, ICE_BEAM
	learnset 57, ICICLE_CRASH

	evos_attacks Wrgarurmon
	evo_data EVOLVE_ITEM, CREST_FRIENDSHIP, MTLGARURMN
	evo_data EVOLVE_LEVEL_IF, 54, EVO_FRIENDLY, SERAPHIMON
	evo_data EVOLVE_LEVEL, 54, MTLGARURMN
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, ICE_SHARD
	learnset 11, BITE
	learnset 16, DOUBLE_KICK
	learnset 21, ICY_WIND
	learnset 26, ICE_PUNCH
	learnset 32, NIGHT_SLASH
	learnset 38, ROCK_SMASH
	learnset 44, CRUNCH
	learnset 50, BULK_UP
	learnset 57, ICICLE_CRASH

	evos_attacks Shellmon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_TEN_WINS * 6, ZUDOMON
	evo_data EVOLVE_LEVEL, 40, WHAMON
	learnset 1, WATER_GUN
	learnset 1, DEFENSE_CURL
	learnset 6, TACKLE
	learnset 11, ACID
	learnset 16, BUBBLE_BEAM
	learnset 21, HEADBUTT
	learnset 26, WATER_PULSE
	learnset 32, BODY_SLAM
	learnset 38, PROTECT
	learnset 44, SCALD
	learnset 50, IRON_TAIL
	learnset 57, HYDRO_PUMP

	evos_attacks Minomon
	evo_data EVOLVE_LEVEL_IF, 14, EVO_FRIENDLY, TENTOMON
	evo_data EVOLVE_LEVEL_IF, 14, EVO_NIGHT, KUNEMON
	evo_data EVOLVE_LEVEL, 14, WORMMON
	learnset 1, TACKLE
	learnset 1, STRING_SHOT
	learnset 5, DEFENSE_CURL
	learnset 9, BUG_BITE
	learnset 13, SEED_BOMB
	learnset 17, PROTECT
	learnset 22, U_TURN
	learnset 27, SCREECH
	learnset 32, BUG_BUZZ

	evos_attacks Wormmon
	evo_data EVOLVE_ITEM, DIGIMENTAL_COURAGE, SHADRAMON
	evo_data EVOLVE_LEVEL_IF, 26, EVO_NIGHT, KUWAGAMON
	evo_data EVOLVE_LEVEL, 26, STINGMON
	learnset 1, TACKLE
	learnset 1, STRING_SHOT
	learnset 5, BUG_BITE
	learnset 9, SONIC_BOOM
	learnset 13, DEFENSE_CURL
	learnset 17, SCREECH
	learnset 22, U_TURN
	learnset 27, POISON_JAB
	learnset 32, X_SCISSOR
	learnset 37, BUG_BUZZ

	evos_attacks Stingmon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_FRIENDLY, MKABUTRMON
	evo_data EVOLVE_LEVEL, 40, OKUWAMON
	learnset 1, POISON_STING
	learnset 1, LEER
	learnset 6, BUG_BITE
	learnset 11, METAL_CLAW
	learnset 16, FOCUS_ENERGY
	learnset 21, U_TURN
	learnset 26, AGILITY
	learnset 32, POISON_JAB
	learnset 38, IRON_HEAD
	learnset 44, X_SCISSOR
	learnset 50, SWORDS_DANCE
	learnset 57, MEGAHORN

	evos_attacks Nyaromon
	evo_data EVOLVE_LEVEL_IF, 14, EVO_FRIENDLY, KUDAMON
	evo_data EVOLVE_LEVEL_IF, 14, EVO_NIGHT, RENAMON
	evo_data EVOLVE_LEVEL, 14, SALAMON
	learnset 1, TACKLE
	learnset 1, CHARM
	learnset 5, QUICK_ATTACK
	learnset 9, SWIFT
	learnset 13, BITE
	learnset 17, BATON_PASS
	learnset 22, SLASH
	learnset 27, HYPER_VOICE
	learnset 32, IRON_TAIL

	evos_attacks Tentomon
	evo_data EVOLVE_ITEM, CREST_KNOWLEDGE, HKABUTRMON
	evo_data EVOLVE_LEVEL_IF, 26, EVO_FRIENDLY, WASPMON
	evo_data EVOLVE_LEVEL_IF, 26, EVO_NIGHT, KUWAGAMON
	evo_data EVOLVE_LEVEL, 26, KABUTRIMON
	learnset 1, TACKLE
	learnset 1, THUNDERSHOCK
	learnset 5, BUG_BITE
	learnset 9, DEFENSE_CURL
	learnset 14, SPARK
	learnset 17, LEECH_LIFE
	learnset 22, U_TURN
	learnset 27, THUNDERBOLT
	learnset 32, BUG_BUZZ
	learnset 37, ROOST

	evos_attacks Kabutrimon
	evo_data EVOLVE_ITEM, CREST_KNOWLEDGE, HKABUTRMON
	evo_data EVOLVE_LEVEL_IF, 40, EVO_NEGLECTED, SKLGREYMON
	evo_data EVOLVE_LEVEL_IF, 40, EVO_NIGHT, CHERRYMON
	evo_data EVOLVE_LEVEL, 40, MKABUTRMON
	learnset 1, TACKLE
	learnset 1, THUNDERSHOCK
	learnset 6, BUG_BITE
	learnset 11, LEER
	learnset 16, SPARK
	learnset 21, HORN_ATTACK
	learnset 26, THUNDERPUNCH
	learnset 32, LEECH_LIFE
	learnset 38, THUNDERBOLT
	learnset 44, X_SCISSOR
	learnset 50, WILD_CHARGE
	learnset 57, MEGAHORN

	evos_attacks Mkabutrmon
	evo_data EVOLVE_ITEM, CREST_KNOWLEDGE, HKABUTRMON
	evo_data EVOLVE_LEVEL_IF, 54, EVO_NIGHT, GKUWAGAMON
	evo_data EVOLVE_LEVEL, 54, HKABUTRMON
	learnset 1, TACKLE
	learnset 1, THUNDERSHOCK
	learnset 6, BUG_BITE
	learnset 11, SPARK
	learnset 16, HORN_ATTACK
	learnset 21, DEFENSE_CURL
	learnset 26, LEECH_LIFE
	learnset 32, THUNDERBOLT
	learnset 38, BODY_SLAM
	learnset 44, X_SCISSOR
	learnset 50, WILD_CHARGE
	learnset 57, MEGAHORN

	evos_attacks Angemon
	evo_data EVOLVE_ITEM, CREST_HOPE, SERAPHIMON
	evo_data EVOLVE_LEVEL_IF, 42, EVO_NEGLECTED, MYOTISMON
	evo_data EVOLVE_LEVEL_IF, 42, EVO_FRIENDLY, ANGEWOMON
	evo_data EVOLVE_LEVEL, 42, MGNANGEMON
	learnset 1, GUST
	learnset 1, CONFUSION
	learnset 6, SWIFT
	learnset 11, KARATE_CHOP
	learnset 16, LIGHT_SCREEN
	learnset 21, PSYBEAM
	learnset 26, AIR_SLASH
	learnset 32, EXTRASENSORY
	learnset 38, DAZZLINGLEAM
	learnset 44, AURA_SPHERE
	learnset 50, PSYCHIC_M
	learnset 57, HURRICANE

	evos_attacks Pegasusmon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_FRIENDLY, GARUDAMON
	evo_data EVOLVE_LEVEL, 40, MGNANGEMON
	learnset 1, TACKLE
	learnset 1, CHARM
	learnset 6, GUST
	learnset 11, METAL_CLAW
	learnset 16, SWIFT
	learnset 21, DOUBLE_KICK
	learnset 26, STEEL_WING
	learnset 32, AIR_SLASH
	learnset 38, AGILITY
	learnset 44, SAFEGUARD
	learnset 50, FLASH_CANNON
	learnset 57, BRAVE_BIRD

	evos_attacks MotimonPlain
	evo_data EVOLVE_LEVEL_IF, 14, EVO_FRIENDLY, FANBEEMON
	evo_data EVOLVE_LEVEL_IF, 14, EVO_TEN_WINS * 2, GOTSUMON
	evo_data EVOLVE_LEVEL_IF, 14, EVO_NIGHT, HAGURUMON
	evo_data EVOLVE_LEVEL, 14, TENTOMON
	learnset 1, TACKLE
	learnset 1, GROWL
	learnset 5, DEFENSE_CURL
	learnset 9, SWIFT
	learnset 13, SWEET_KISS
	learnset 17, BODY_SLAM
	learnset 22, REST
	learnset 27, AMNESIA
	learnset 32, HYPER_VOICE

	evos_attacks MotimonAlolan
	learnset 1, TACKLE
	learnset 1, LEER ; Tail Whip → similar move
	learnset 4, QUICK_ATTACK
	learnset 7, FOCUS_ENERGY
	learnset 10, BITE
	learnset 13, PURSUIT
	learnset 16, HYPER_FANG
	learnset 19, SUCKER_PUNCH
	learnset 22, CRUNCH
	learnset 25, FEINT_ATTACK ; Assurance → similar move
	learnset 28, SUPER_FANG
	learnset 31, DOUBLE_EDGE
	learnset 34, COUNTER ; Endeavor → egg move

	evos_attacks GabumonPlain
	evo_data EVOLVE_ITEM, CREST_FRIENDSHIP, MTLGARURMN
	evo_data EVOLVE_LEVEL_IF, 28, EVO_NEGLECTED, NUMEMON
	evo_data EVOLVE_LEVEL_IF, 28, EVO_FRIENDLY, FRIGIMON
	evo_data EVOLVE_LEVEL, 28, GARURUMON
	learnset 1, SCRATCH
	learnset 1, GROWL
	learnset 5, ICE_SHARD
	learnset 9, BITE
	learnset 13, HORN_ATTACK
	learnset 17, ICY_WIND
	learnset 22, SLASH
	learnset 27, ICE_PUNCH
	learnset 32, TAKE_DOWN
	learnset 37, ICE_BEAM
	learnset 43, DOUBLE_EDGE

	evos_attacks Tokomon
	evo_data EVOLVE_LEVEL_IF, 14, EVO_NEGLECTED, KUNEMON
	evo_data EVOLVE_LEVEL_IF, 14, EVO_FRIENDLY, ARMDILOMON
	evo_data EVOLVE_LEVEL_IF, 14, EVO_NIGHT, TAPIRMON
	evo_data EVOLVE_LEVEL, 14, PATAMON
	learnset 1, TACKLE
	learnset 1, CHARM
	learnset 5, BITE
	learnset 9, SWEET_KISS
	learnset 13, SWIFT
	learnset 17, HEADBUTT
	learnset 22, BATON_PASS
	learnset 27, CRUNCH
	learnset 32, HYPER_FANG

	evos_attacks Patamon
	evo_data EVOLVE_ITEM, CREST_HOPE, SERAPHIMON
	evo_data EVOLVE_ITEM, DIGIMENTAL_HOPE, PEGASUSMON
	evo_data EVOLVE_LEVEL_IF, 28, EVO_NEGLECTED, DEVIMON
	evo_data EVOLVE_LEVEL, 28, ANGEMON
	learnset 1, TACKLE
	learnset 1, CHARM
	learnset 5, GUST
	learnset 9, SWIFT
	learnset 13, QUICK_ATTACK
	learnset 17, WING_ATTACK
	learnset 22, SWEET_KISS
	learnset 27, AIR_SLASH
	learnset 32, BODY_SLAM
	learnset 37, HYPER_VOICE
	learnset 43, ROOST

	evos_attacks Gazimon
	evo_data EVOLVE_LEVEL_IF, 26, EVO_NEGLECTED, RAREMON
	evo_data EVOLVE_LEVEL_IF, 26, EVO_FRIENDLY, LEOMON
	evo_data EVOLVE_LEVEL_IF, 26, EVO_NIGHT, DEVIMON
	evo_data EVOLVE_LEVEL, 26, TYRANNOMON
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 5, PURSUIT
	learnset 9, BITE
	learnset 13, GLARE
	learnset 17, THIEF
	learnset 22, NIGHT_SLASH
	learnset 27, DIG
	learnset 32, SUCKER_PUNCH
	learnset 37, CRUNCH
	learnset 43, SLASH

	evos_attacks Etemon
	evo_data EVOLVE_LEVEL_IF, 52, EVO_FRIENDLY, MGARGOMON
	evo_data EVOLVE_LEVEL, 52, MTLETEMON
	learnset 1, SCRATCH
	learnset 1, SWAGGER
	learnset 6, KARATE_CHOP
	learnset 11, PURSUIT
	learnset 16, ENCORE
	learnset 21, LOW_KICK
	learnset 26, ROCK_SMASH
	learnset 32, FEINT_ATTACK
	learnset 38, DARK_PULSE
	learnset 44, HYPER_VOICE
	learnset 50, BULK_UP
	learnset 57, CLOSE_COMBAT

	evos_attacks Gatomon
	evo_data EVOLVE_ITEM, CREST_LIGHT, OPHANIMON
	evo_data EVOLVE_LEVEL_IF, 40, EVO_NIGHT, LADYDVIMON
	evo_data EVOLVE_LEVEL, 40, ANGEWOMON
	learnset 1, SCRATCH
	learnset 1, CHARM
	learnset 6, QUICK_ATTACK
	learnset 11, BITE
	learnset 16, FOCUS_ENERGY
	learnset 21, SWIFT
	learnset 26, SLASH
	learnset 32, HYPNOSIS
	learnset 38, NIGHT_SLASH
	learnset 44, MACH_PUNCH
	learnset 50, BATON_PASS
	learnset 57, PLAY_ROUGH

	evos_attacks AngewomonPlain
	evo_data EVOLVE_ITEM, CREST_LIGHT, OPHANIMON
	evo_data EVOLVE_LEVEL_IF, 54, EVO_FRIENDLY, HOLYDRAMON
	evo_data EVOLVE_LEVEL, 54, OPHANIMON
	learnset 1, GUST
	learnset 1, CONFUSION
	learnset 6, CHARM
	learnset 11, SWIFT
	learnset 16, PSYBEAM
	learnset 21, LIGHT_SCREEN
	learnset 26, EXTRASENSORY
	learnset 32, AIR_SLASH
	learnset 38, DAZZLINGLEAM
	learnset 44, RECOVER
	learnset 50, PSYCHIC_M
	learnset 57, MOONBLAST
	learnset 64, HURRICANE

	evos_attacks AngewomonAlolan
	learnset 1, THUNDERSHOCK
	learnset 1, LEER ; Tail Whip → similar move
	learnset 1, QUICK_ATTACK
	learnset 1, THUNDERBOLT
	learnset 1, PSYCHIC_M ; evolution move
	learnset 1, REVERSAL ; Sw/Sh move

	evos_attacks NefertimonPlain
	evo_data EVOLVE_LEVEL_IF, 40, EVO_FRIENDLY, TAOMON
	evo_data EVOLVE_LEVEL, 40, ANGEWOMON
	learnset 1, GUST
	learnset 1, CONFUSION
	learnset 6, CHARM
	learnset 11, SWIFT
	learnset 16, ANCIENTPOWER
	learnset 21, PSYBEAM
	learnset 26, EXTRASENSORY
	learnset 32, AIR_SLASH
	learnset 38, SAFEGUARD
	learnset 44, DAZZLINGLEAM
	learnset 50, PSYCHIC_M
	learnset 57, HURRICANE

	evos_attacks NefertimonAlolan
	learnset 1, SCRATCH
	learnset 1, DEFENSE_CURL
	learnset 3, FOCUS_ENERGY ; Bide → new move
	learnset 5, ICY_WIND ; Powder Snow → similar move
	learnset 7, DEFENSE_CURL ; Ice Ball → TM move
	learnset 9, RAPID_SPIN
	learnset 11, PIN_MISSILE ; Fury Cutter → new move
	learnset 14, METAL_CLAW
	learnset 17, SWIFT
	learnset 20, FURY_STRIKES ; Fury Swipes → similar move
	learnset 23, ROLLOUT ; Iron Defense → TM move
	learnset 26, SLASH
	learnset 30, IRON_HEAD
	learnset 34, GYRO_BALL
	learnset 38, SWORDS_DANCE
	learnset 42, HAIL
	learnset 46, BLIZZARD

	evos_attacks MammothmonPlain
	evo_data EVOLVE_LEVEL_IF, 54, EVO_NIGHT, MTLGARURMN
	evo_data EVOLVE_LEVEL, 54, VIKEMON
	learnset 1, TACKLE
	learnset 1, LEER
	learnset 6, ICE_SHARD
	learnset 11, MUD_SLAP
	learnset 16, CONFUSION
	learnset 21, ICY_WIND
	learnset 26, AVALANCHE
	learnset 32, BODY_SLAM
	learnset 38, ZEN_HEADBUTT
	learnset 44, ICE_BEAM
	learnset 50, EARTHQUAKE
	learnset 57, ICICLE_CRASH

	evos_attacks MammothmonAlolan
	learnset 1, ICICLE_SPEAR ; evolution move
	learnset 1, COUNTER ; Metal Burst → similar move
	learnset 1, MIRROR_COAT ; Metal Burst → similar move
	learnset 1, ICICLE_CRASH ; evolution move
	learnset 1, SLASH
	learnset 1, DEFENSE_CURL
	learnset 1, ROLLOUT ; Ice Ball → TM move
	learnset 1, METAL_CLAW
	learnset 48, HAIL
	learnset 53, BLIZZARD

	evos_attacks Megadramon
	evo_data EVOLVE_LEVEL_IF, 54, EVO_NEGLECTED, MEGIDRAMON
	evo_data EVOLVE_LEVEL, 54, MCHNDRAMON
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, DRAGON_RAGE
	learnset 11, METAL_CLAW
	learnset 16, DRAGONBREATH
	learnset 21, BITE
	learnset 26, DRAGON_CLAW
	learnset 32, FLASH_CANNON
	learnset 38, CRUNCH
	learnset 44, DRAGON_PULSE
	learnset 50, FLAMETHROWER
	learnset 57, OUTRAGE

	evos_attacks Rapidmon
	evo_data EVOLVE_LEVEL_IF, 54, EVO_FRIENDLY, CHERUBIMON
	evo_data EVOLVE_LEVEL, 54, MGARGOMON
	learnset 1, TACKLE
	learnset 1, LEER
	learnset 6, PIN_MISSILE
	learnset 11, QUICK_ATTACK
	learnset 16, SWIFT
	learnset 21, BULLET_PUNCH
	learnset 26, TRI_ATTACK
	learnset 32, AGILITY
	learnset 38, FLASH_CANNON
	learnset 44, THUNDERBOLT
	learnset 50, HYPER_VOICE
	learnset 57, EXTREMESPEED

	evos_attacks Antylamon
	evo_data EVOLVE_HOLDING, AZULONG_CORE, TR_ANYTIME, AZULONGMON
	evo_data EVOLVE_LEVEL_IF, 54, EVO_FRIENDLY, OPHANIMON
	evo_data EVOLVE_LEVEL_IF, 54, EVO_NIGHT, DIABOROMON
	evo_data EVOLVE_LEVEL, 54, CHERUBIMON
	learnset 1, SCRATCH
	learnset 1, CHARM
	learnset 6, CONFUSION
	learnset 11, PURSUIT
	learnset 16, DOUBLE_KICK
	learnset 21, QUICK_ATTACK
	learnset 26, NIGHT_SLASH
	learnset 32, ZEN_HEADBUTT
	learnset 38, BODY_SLAM
	learnset 44, SWORDS_DANCE
	learnset 50, PSYCHIC_M
	learnset 57, CLOSE_COMBAT

	evos_attacks Mgnangemon
	evo_data EVOLVE_ITEM, CREST_HOPE, SERAPHIMON
	evo_data EVOLVE_LEVEL_IF, 54, EVO_FRIENDLY, HOLYDRAMON
	evo_data EVOLVE_LEVEL, 54, SERAPHIMON
	learnset 1, GUST
	learnset 1, CONFUSION
	learnset 6, SWIFT
	learnset 11, KARATE_CHOP
	learnset 16, LIGHT_SCREEN
	learnset 21, PSYBEAM
	learnset 26, AIR_SLASH
	learnset 32, EXTRASENSORY
	learnset 38, X_SCISSOR
	learnset 44, AURA_SPHERE
	learnset 50, PSYCHIC_M
	learnset 57, HURRICANE

	evos_attacks Okuwamon
	evo_data EVOLVE_LEVEL_IF, 54, EVO_FRIENDLY, HKABUTRMON
	evo_data EVOLVE_LEVEL, 54, GKUWAGAMON
	learnset 1, GUST
	learnset 1, LEER
	learnset 6, BUG_BITE
	learnset 11, WING_ATTACK
	learnset 16, FOCUS_ENERGY
	learnset 21, SLASH
	learnset 26, X_SCISSOR
	learnset 32, AERIAL_ACE
	learnset 38, NIGHT_SLASH
	learnset 44, SWORDS_DANCE
	learnset 50, ACROBATICS
	learnset 57, MEGAHORN

	evos_attacks Wrgrowlmon
	evo_data EVOLVE_LEVEL_IF, 54, EVO_NEGLECTED, MEGIDRAMON
	evo_data EVOLVE_LEVEL, 54, GALLANTMON
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, EMBER
	learnset 11, METAL_CLAW
	learnset 16, BITE
	learnset 21, FLAME_CHARGE
	learnset 26, FLASH_CANNON
	learnset 32, SLASH
	learnset 38, DRAGON_CLAW
	learnset 44, FLAMETHROWER
	learnset 50, IRON_HEAD
	learnset 57, FIRE_BLAST

	evos_attacks Mchndramon
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, DRAGON_RAGE
	learnset 11, METAL_CLAW
	learnset 16, BITE
	learnset 21, DRAGONBREATH
	learnset 26, FLASH_CANNON
	learnset 32, DRAGON_CLAW
	learnset 38, IRON_HEAD
	learnset 44, CRUNCH
	learnset 50, DRAGON_PULSE
	learnset 57, OUTRAGE
	learnset 64, HYPER_BEAM

	evos_attacks Mtltyrnmon
	evo_data EVOLVE_LEVEL_IF, 54, EVO_NEGLECTED, MEGIDRAMON
	evo_data EVOLVE_LEVEL_IF, 54, EVO_FRIENDLY, WARGREYMON
	evo_data EVOLVE_LEVEL, 54, MCHNDRAMON
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, DRAGON_RAGE
	learnset 11, METAL_CLAW
	learnset 16, BITE
	learnset 21, DRAGONBREATH
	learnset 26, FLASH_CANNON
	learnset 32, DRAGON_CLAW
	learnset 38, CRUNCH
	learnset 44, DRAGON_PULSE
	learnset 50, IRON_HEAD
	learnset 57, OUTRAGE

	evos_attacks GkuwagamonPlain
	learnset 1, GUST
	learnset 1, DRAGON_RAGE
	learnset 6, BUG_BITE
	learnset 11, FOCUS_ENERGY
	learnset 16, DRAGONBREATH
	learnset 21, WING_ATTACK
	learnset 26, X_SCISSOR
	learnset 32, DRAGON_CLAW
	learnset 38, NIGHT_SLASH
	learnset 44, SWORDS_DANCE
	learnset 50, OUTRAGE
	learnset 57, MEGAHORN

	evos_attacks GkuwagamonAlolan
	learnset 1, ICY_WIND ; Powder Snow → similar move
	learnset 4, GROWL ; Tail Whip → new move
	learnset 7, ROAR
	learnset 9, CHARM ; Baby-Doll Eyes → similar move
	learnset 10, ICE_SHARD
	learnset 12, CONFUSE_RAY
	learnset 15, DISARM_VOICE ; Icy Wind → new move
	learnset 18, NIGHT_SHADE ; Payback → new move
	learnset 20, HAIL ; Mist → TM move
	learnset 23, FEINT_ATTACK
	learnset 26, HEX
	learnset 28, AURORA_BEAM
	learnset 31, EXTRASENSORY
	learnset 34, SAFEGUARD
	learnset 36, ICE_BEAM
	learnset 39, HYPNOSIS ; Imprison → egg move
	learnset 42, BLIZZARD
	learnset 44, SHADOW_BALL ; Grudge → TM move
	learnset 47, DISABLE ; Captivate → egg move
	learnset 50, MOONBLAST ; Sheer Cold → egg move
	learnset 53, HEALINGLIGHT ; new move

	evos_attacks ValkyrimonPlain
	learnset 1, GUST
	learnset 1, LEER
	learnset 6, CONFUSION
	learnset 11, QUICK_ATTACK
	learnset 16, AERIAL_ACE
	learnset 21, PSYBEAM
	learnset 26, AIR_SLASH
	learnset 32, ZEN_HEADBUTT
	learnset 38, NIGHT_SLASH
	learnset 44, SWORDS_DANCE
	learnset 50, PSYCHIC_M
	learnset 57, BRAVE_BIRD

	evos_attacks ValkyrimonAlolan
	learnset 1, DAZZLINGLEAM ; evolution move
	learnset 1, NASTY_PLOT
	learnset 1, ICE_BEAM
	learnset 1, ICE_SHARD
	learnset 1, CONFUSE_RAY
	learnset 1, SAFEGUARD

	evos_attacks Candlemon
	evo_data EVOLVE_LEVEL_IF, 26, EVO_NIGHT, WIZARDMON
	evo_data EVOLVE_LEVEL, 26, MERAMON
	learnset 1, EMBER
	learnset 1, SMOKESCREEN
	learnset 5, ASTONISH
	learnset 9, WILL_O_WISP
	learnset 13, FIRE_SPIN
	learnset 17, CONFUSE_RAY
	learnset 22, HEX
	learnset 27, FLAMETHROWER
	learnset 32, SHADOW_BALL
	learnset 37, MINIMIZE
	learnset 43, FIRE_BLAST

	evos_attacks Meramon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_FRIENDLY, WRGARURMON
	evo_data EVOLVE_LEVEL_IF, 40, EVO_NIGHT, PHANTOMON
	evo_data EVOLVE_LEVEL, 40, ANDROMON
	learnset 1, EMBER
	learnset 1, LEER
	learnset 6, SMOKESCREEN
	learnset 11, FIRE_SPIN
	learnset 16, PURSUIT
	learnset 21, WILL_O_WISP
	learnset 26, FIRE_PUNCH
	learnset 32, FEINT_ATTACK
	learnset 38, FLAMETHROWER
	learnset 44, SUCKER_PUNCH
	learnset 50, DARK_PULSE
	learnset 57, FIRE_BLAST

	evos_attacks Pagumon
	evo_data EVOLVE_LEVEL_IF, 14, EVO_NEGLECTED, GOBLIMON
	evo_data EVOLVE_LEVEL_IF, 14, EVO_FRIENDLY, IMPMON
	evo_data EVOLVE_LEVEL_IF, 14, EVO_TEN_WINS * 2, GIZAMON
	evo_data EVOLVE_LEVEL_IF, 14, EVO_NIGHT, DMIDEVIMON
	evo_data EVOLVE_LEVEL, 14, GAZIMON
	learnset 1, TACKLE
	learnset 1, GROWL
	learnset 5, PURSUIT
	learnset 9, ASTONISH
	learnset 13, THIEF
	learnset 17, BITE
	learnset 22, SWAGGER
	learnset 27, FEINT_ATTACK
	learnset 32, CRUNCH
	learnset 37, SCREECH

	evos_attacks Dmidevimon
	evo_data EVOLVE_LEVEL_IF, 26, EVO_NEGLECTED, RAREMON
	evo_data EVOLVE_LEVEL_IF, 26, EVO_FRIENDLY, WIZARDMON
	evo_data EVOLVE_LEVEL, 26, DEVIMON
	learnset 1, PECK
	learnset 1, SUPERSONIC
	learnset 5, GUST
	learnset 9, BITE
	learnset 13, POISON_STING
	learnset 17, FEINT_ATTACK
	learnset 22, HYPNOSIS
	learnset 27, WING_ATTACK
	learnset 32, NIGHT_SLASH
	learnset 37, DARK_PULSE
	learnset 43, NASTY_PLOT

	evos_attacks Goblimon
	evo_data EVOLVE_LEVEL_IF, 26, EVO_FRIENDLY, GROWLMON
	evo_data EVOLVE_LEVEL, 26, OGREMON
	learnset 1, TACKLE
	learnset 1, LEER
	learnset 5, PURSUIT
	learnset 9, VINE_WHIP
	learnset 13, KARATE_CHOP
	learnset 17, FEINT_ATTACK
	learnset 22, SEED_BOMB
	learnset 27, ROCK_SMASH
	learnset 32, NIGHT_SLASH
	learnset 37, BULK_UP
	learnset 43, POWER_WHIP

	evos_attacks Ogremon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_FRIENDLY, ANDROMON
	evo_data EVOLVE_LEVEL, 40, ETEMON
	learnset 1, TACKLE
	learnset 1, LEER
	learnset 6, PURSUIT
	learnset 11, VINE_WHIP
	learnset 16, KARATE_CHOP
	learnset 21, FEINT_ATTACK
	learnset 26, NIGHT_SLASH
	learnset 32, SEED_BOMB
	learnset 38, ROCK_SMASH
	learnset 44, BULK_UP
	learnset 50, POWER_WHIP
	learnset 57, CRUNCH

	evos_attacks Hkabutrmon
	learnset 1, TACKLE
	learnset 1, LEER
	learnset 6, BUG_BITE
	learnset 11, KARATE_CHOP
	learnset 16, THUNDERSHOCK
	learnset 21, HORN_ATTACK
	learnset 26, X_SCISSOR
	learnset 32, ROCK_SMASH
	learnset 38, THUNDERBOLT
	learnset 44, BULK_UP
	learnset 50, CLOSE_COMBAT
	learnset 57, MEGAHORN

	evos_attacks Mushroomon
	evo_data EVOLVE_LEVEL_IF, 26, EVO_NEGLECTED, SUKEMON
	evo_data EVOLVE_LEVEL, 26, WOODMON
	learnset 1, ABSORB
	learnset 1, POISONPOWDER
	learnset 5, BUG_BITE
	learnset 9, STUN_SPORE
	learnset 13, MEGA_DRAIN
	learnset 17, SPORE
	learnset 22, LEECH_LIFE
	learnset 27, SEED_BOMB
	learnset 32, GIGA_DRAIN
	learnset 37, EXPLOSION

	evos_attacks Phoenixmon
	evo_data EVOLVE_HOLDING, ZHUQIAO_CORE, TR_ANYTIME, ZHUQIAOMON
	learnset 1, EMBER
	learnset 1, GROWL
	learnset 6, GUST
	learnset 11, FIRE_SPIN
	learnset 16, WING_ATTACK
	learnset 21, CONFUSION
	learnset 26, FLAMETHROWER
	learnset 32, AIR_SLASH
	learnset 38, RECOVER
	learnset 44, DAZZLINGLEAM
	learnset 50, HURRICANE
	learnset 57, SACRED_FIRE

	evos_attacks Kunemon
	evo_data EVOLVE_LEVEL_IF, 26, EVO_NEGLECTED, SUKEMON
	evo_data EVOLVE_LEVEL_IF, 26, EVO_FRIENDLY, KABUTRIMON
	evo_data EVOLVE_LEVEL, 26, KUWAGAMON
	learnset 1, STRING_SHOT
	learnset 1, THUNDERSHOCK
	learnset 5, BUG_BITE
	learnset 9, THUNDER_WAVE
	learnset 13, POISON_STING
	learnset 17, SPARK
	learnset 22, U_TURN
	learnset 27, THUNDERBOLT
	learnset 32, BUG_BUZZ
	learnset 37, THUNDER

	evos_attacks Vikemon
	learnset 1, ICE_SHARD
	learnset 1, LEER
	learnset 6, METAL_CLAW
	learnset 11, ICY_WIND
	learnset 16, HEADBUTT
	learnset 21, DEFENSE_CURL
	learnset 26, ICE_PUNCH
	learnset 32, IRON_HEAD
	learnset 38, BODY_SLAM
	learnset 44, ROCK_SMASH
	learnset 50, ICICLE_CRASH
	learnset 57, BLIZZARD

	evos_attacks RosemonPlain
	learnset 1, ABSORB
	learnset 1, POISON_STING
	learnset 6, VINE_WHIP
	learnset 11, ACID
	learnset 16, SWEET_KISS
	learnset 21, RAZOR_LEAF
	learnset 26, PETAL_DANCE
	learnset 32, SLUDGE_BOMB
	learnset 38, CHARM
	learnset 44, GIGA_DRAIN
	learnset 50, POWER_WHIP
	learnset 57, SOLAR_BEAM

	evos_attacks RosemonAlolan
	learnset 1, MUD_SLAP ; Sand Attack → Mud-Slap
	learnset 1, METAL_CLAW
	learnset 1, CHARM ; XD move
	learnset 4, GROWL
	learnset 7, ASTONISH
	learnset 10, AGILITY ; Mud-Slap → LGPE move
	learnset 14, MAGNITUDE
	learnset 18, BULLDOZE
	learnset 22, SUCKER_PUNCH
	learnset 25, ANCIENTPOWER ; Mud Bomb → egg move
	learnset 28, EARTH_POWER
	learnset 31, DIG
	learnset 35, IRON_HEAD
	learnset 39, EARTHQUAKE
	learnset 43, NIGHT_SLASH ; Fissure → Wargreymon move

	evos_attacks WargreymonPlain
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, EMBER
	learnset 11, METAL_CLAW
	learnset 16, FLAME_CHARGE
	learnset 21, BITE
	learnset 26, FIRE_PUNCH
	learnset 32, IRON_HEAD
	learnset 38, DRAGON_CLAW
	learnset 44, ROCK_SMASH
	learnset 50, SWORDS_DANCE
	learnset 57, FLARE_BLITZ

	evos_attacks WargreymonAlolan
	learnset 1, TRI_ATTACK ; Sand Tomb → Tri Attack ; evolution move
	learnset 1, NIGHT_SLASH
	learnset 1, MUD_SLAP ; Sand Attack → Mud-Slap
	learnset 1, METAL_CLAW
	learnset 1, CHARM ; XD move
	learnset 4, GROWL
	learnset 7, ASTONISH
	learnset 10, AGILITY ; Mud-Slap → LGPE move
	learnset 14, MAGNITUDE
	learnset 18, BULLDOZE
	learnset 22, SUCKER_PUNCH
	learnset 25, ANCIENTPOWER ; Mud Bomb → egg move
	learnset 30, EARTH_POWER
	learnset 35, DIG
	learnset 41, IRON_HEAD
	learnset 47, EARTHQUAKE
	learnset 53, NIGHT_SLASH ; Fissure → Night Slash

	evos_attacks MtlgarurmnPlain
	learnset 1, ICE_SHARD
	learnset 1, LEER
	learnset 6, METAL_CLAW
	learnset 11, BITE
	learnset 16, ICY_WIND
	learnset 21, QUICK_ATTACK
	learnset 26, ICE_BEAM
	learnset 32, FLASH_CANNON
	learnset 38, AGILITY
	learnset 44, CRUNCH
	learnset 50, IRON_HEAD
	learnset 57, BLIZZARD

	evos_attacks MtlgarurmnAlolan
	learnset 1, SCRATCH
	learnset 1, GROWL
	learnset 6, BITE
	learnset 9, ASTONISH ; Fake Out → new move
	learnset 14, FURY_STRIKES ; Fury Swipes → similar move
	learnset 17, SCREECH
	learnset 22, FEINT_ATTACK
	learnset 25, PURSUIT ; Taunt → egg move
	learnset 30, PAY_DAY
	learnset 33, SLASH
	learnset 38, NASTY_PLOT
	learnset 41, THIEF ; Assurance → TM move
	learnset 46, CHARM ; Captivate → egg move
	learnset 49, NIGHT_SLASH
	learnset 55, DARK_PULSE

	evos_attacks MtlgarurmnGalarian
	learnset 1, ASTONISH ; Fake Out → new move
	learnset 1, GROWL
	learnset 4, HONE_CLAWS
	learnset 8, SCRATCH
	learnset 12, PAY_DAY
	learnset 16, METAL_CLAW
	learnset 20, PURSUIT ; Taunt → new move
	learnset 24, SWAGGER
	learnset 29, FURY_STRIKES ; Fury Swipes → similar move
	learnset 32, SCREECH
	learnset 36, SLASH
	learnset 40, CRUNCH ; Metal Sound → TR move
	learnset 44, THRASH

	evos_attacks OmnimonPlain
	learnset 1, EMBER
	learnset 1, ICE_SHARD
	learnset 6, METAL_CLAW
	learnset 11, FLAME_CHARGE
	learnset 16, ICY_WIND
	learnset 21, SWIFT
	learnset 26, FIRE_PUNCH
	learnset 32, ICE_BEAM
	learnset 38, SLASH
	learnset 44, SWORDS_DANCE
	learnset 50, FLARE_BLITZ
	learnset 57, ICICLE_CRASH
	learnset 64, HYPER_BEAM

	evos_attacks OmnimonAlolan
	learnset 1, BUBBLE_BEAM ; RBY TM move
	learnset 1, PLAY_ROUGH
	learnset 1, SWIFT ; evolution move
	learnset 1, SCRATCH
	learnset 1, GROWL
	learnset 6, BITE
	learnset 9, ASTONISH ; Fake Out → new move
	learnset 14, FURY_STRIKES ; Fury Swipes → similar move
	learnset 17, SCREECH
	learnset 22, FEINT_ATTACK
	learnset 25, PURSUIT ; Taunt → egg move
	learnset 32, POWER_GEM
	learnset 37, SLASH
	learnset 44, NASTY_PLOT
	learnset 49, THIEF ; Assurance → TM move
	learnset 56, CHARM ; Captivate → egg move
	learnset 61, NIGHT_SLASH
	learnset 65, DARK_PULSE

	evos_attacks Seraphimon
	learnset 1, GUST
	learnset 1, CONFUSION
	learnset 6, SWIFT
	learnset 11, KARATE_CHOP
	learnset 16, PSYBEAM
	learnset 21, LIGHT_SCREEN
	learnset 26, EXTRASENSORY
	learnset 32, AIR_SLASH
	learnset 38, AURA_SPHERE
	learnset 44, DAZZLINGLEAM
	learnset 50, PSYCHIC_M
	learnset 57, HURRICANE
	learnset 64, HYPER_BEAM

	evos_attacks Holydramon
	learnset 1, CONFUSION
	learnset 1, DRAGON_RAGE
	learnset 6, CHARM
	learnset 11, DRAGONBREATH
	learnset 16, PSYBEAM
	learnset 21, SWIFT
	learnset 26, DRAGON_PULSE
	learnset 32, EXTRASENSORY
	learnset 38, RECOVER
	learnset 44, DAZZLINGLEAM
	learnset 50, PSYCHIC_M
	learnset 57, OUTRAGE

	evos_attacks Ophanimon
	learnset 1, GUST
	learnset 1, CONFUSION
	learnset 6, CHARM
	learnset 11, SWIFT
	learnset 16, PSYBEAM
	learnset 21, LIGHT_SCREEN
	learnset 26, EXTRASENSORY
	learnset 32, AIR_SLASH
	learnset 38, DAZZLINGLEAM
	learnset 44, RECOVER
	learnset 50, PSYCHIC_M
	learnset 57, MOONBLAST
	learnset 64, HURRICANE

	evos_attacks Gallantmon
	learnset 1, EMBER
	learnset 1, LEER
	learnset 6, METAL_CLAW
	learnset 11, FOCUS_ENERGY
	learnset 16, FLAME_CHARGE
	learnset 21, DEFENSE_CURL
	learnset 26, IRON_HEAD
	learnset 32, FIRE_PUNCH
	learnset 38, SAFEGUARD
	learnset 44, FLAMETHROWER
	learnset 50, SWORDS_DANCE
	learnset 57, MEGAHORN
	learnset 64, FLARE_BLITZ

	evos_attacks RenamonPlain
	evo_data EVOLVE_LEVEL_IF, 28, EVO_NIGHT, GARURUMON
	evo_data EVOLVE_LEVEL, 28, KYUBIMON
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 5, RAZOR_LEAF
	learnset 9, CONFUSION
	learnset 13, QUICK_ATTACK
	learnset 17, AGILITY
	learnset 22, PSYBEAM
	learnset 27, DOUBLE_KICK
	learnset 32, SEED_BOMB
	learnset 37, ZEN_HEADBUTT
	learnset 43, SWORDS_DANCE
	learnset 49, PSYCHIC_M

	evos_attacks KyubimonPlain
	evo_data EVOLVE_LEVEL_IF, 40, EVO_FRIENDLY, MONZAEMON
	evo_data EVOLVE_LEVEL_IF, 40, EVO_NIGHT, LADYDVIMON
	evo_data EVOLVE_LEVEL, 40, TAOMON
	learnset 1, RAZOR_LEAF
	learnset 1, CONFUSION
	learnset 6, EMBER
	learnset 11, QUICK_ATTACK
	learnset 16, WILL_O_WISP
	learnset 21, PSYBEAM
	learnset 26, EXTRASENSORY
	learnset 32, CONFUSE_RAY
	learnset 38, ENERGY_BALL
	learnset 44, FLAMETHROWER
	learnset 50, CALM_MIND
	learnset 57, PSYCHIC_M

	evos_attacks RenamonHisuian
	learnset 1, GROWL
	learnset 1, BITE
	learnset 1, ROAR
	learnset 6, EMBER
	learnset 8, LEER
	learnset 10, SAFEGUARD ; Odor Sleuth → egg move
	learnset 12, BATON_PASS ; Helping Hand → new move
	learnset 17, FIRE_SPIN ; Flame Wheel → egg move
	learnset 19, REVERSAL
	learnset 21, ROCK_BLAST ; Fire Fang → new move
	learnset 23, TAKE_DOWN
	learnset 28, FLAME_CHARGE ; Flame Burst → TM move
	learnset 30, AGILITY
	learnset 32, ROCK_SLIDE
	learnset 34, FLAMETHROWER
	learnset 39, CRUNCH
	learnset 41, POWER_GEM ; Heat Wave → new move
	learnset 43, OUTRAGE
	learnset 45, PLAY_ROUGH ; Flare Blitz → LGPE move
	learnset 49, FLARE_BLITZ

	evos_attacks KyubimonHisuian
	learnset 1, BULK_UP ; new move
	learnset 1, GROWL
	learnset 1, BITE
	learnset 1, ROAR
	learnset 1, FLAME_CHARGE
	learnset 1, TAKE_DOWN
	learnset 1, EXTREMESPEED ; evolution move

	evos_attacks Betamon
	evo_data EVOLVE_LEVEL_IF, 28, EVO_FRIENDLY, COELAMON
	evo_data EVOLVE_LEVEL_IF, 28, EVO_TEN_WINS * 4, SHELLMON
	evo_data EVOLVE_LEVEL_IF, 28, EVO_NIGHT, GEKOMON
	evo_data EVOLVE_LEVEL, 28, SEADRAMON
	learnset 1, WATER_GUN
	learnset 1, GROWL
	learnset 5, THUNDERSHOCK
	learnset 9, VINE_WHIP
	learnset 13, AQUA_JET
	learnset 17, SPARK
	learnset 22, BUBBLE_BEAM
	learnset 27, MEGA_DRAIN
	learnset 32, THUNDERBOLT
	learnset 37, ENERGY_BALL
	learnset 43, HYDRO_PUMP

	evos_attacks Taomon
	evo_data EVOLVE_LEVEL_IF, 54, EVO_FRIENDLY, PHOENIXMON
	evo_data EVOLVE_LEVEL, 54, SAKUYAMON
	learnset 1, CONFUSION
	learnset 1, RAZOR_LEAF
	learnset 6, LIGHT_SCREEN
	learnset 11, PSYBEAM
	learnset 16, CONFUSE_RAY
	learnset 21, REFLECT
	learnset 26, EXTRASENSORY
	learnset 32, ENERGY_BALL
	learnset 38, CALM_MIND
	learnset 44, SHADOW_BALL
	learnset 50, PSYCHIC_M
	learnset 57, FUTURE_SIGHT

	evos_attacks Sakuyamon
	learnset 1, CONFUSION
	learnset 1, RAZOR_LEAF
	learnset 6, QUICK_ATTACK
	learnset 11, EMBER
	learnset 16, PSYBEAM
	learnset 21, LIGHT_SCREEN
	learnset 26, EXTRASENSORY
	learnset 32, ENERGY_BALL
	learnset 38, CALM_MIND
	learnset 44, DAZZLINGLEAM
	learnset 50, PSYCHIC_M
	learnset 57, PETAL_DANCE

	evos_attacks Wizardmon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_FRIENDLY, WRGARURMON
	evo_data EVOLVE_LEVEL_IF, 40, EVO_NIGHT, PHANTOMON
	evo_data EVOLVE_LEVEL, 40, MYOTISMON
	learnset 1, CONFUSION
	learnset 1, THUNDERSHOCK
	learnset 6, EMBER
	learnset 11, HYPNOSIS
	learnset 16, PSYBEAM
	learnset 21, TRICK
	learnset 26, EXTRASENSORY
	learnset 32, THUNDERBOLT
	learnset 38, REFLECT
	learnset 44, SHADOW_BALL
	learnset 50, NASTY_PLOT
	learnset 57, PSYCHIC_M
	learnset 64, THUNDER

	evos_attacks Phantomon
	evo_data EVOLVE_LEVEL_IF, 54, EVO_NIGHT, APOCALYMON
	evo_data EVOLVE_LEVEL, 54, DIABOROMON
	learnset 1, LICK
	learnset 1, HYPNOSIS
	learnset 6, CONFUSION
	learnset 11, ASTONISH
	learnset 16, NIGHT_SHADE
	learnset 21, HEX
	learnset 26, SHADOW_CLAW
	learnset 32, NIGHT_SLASH
	learnset 38, PSYCHIC_M
	learnset 44, SHADOW_BALL
	learnset 50, SWORDS_DANCE
	learnset 57, DESTINY_BOND

	evos_attacks Mgargomon
	learnset 1, TACKLE
	learnset 1, LEER
	learnset 6, METAL_CLAW
	learnset 11, PIN_MISSILE
	learnset 16, MACH_PUNCH
	learnset 21, BULLET_PUNCH
	learnset 26, FLASH_CANNON
	learnset 32, BODY_SLAM
	learnset 38, IRON_HEAD
	learnset 44, ROCK_SMASH
	learnset 50, PROTECT
	learnset 57, DYNAMICPUNCH
	learnset 64, EXPLOSION

	evos_attacks Megidramon
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, DRAGON_RAGE
	learnset 11, PURSUIT
	learnset 16, BITE
	learnset 21, EMBER
	learnset 26, DRAGON_CLAW
	learnset 32, NIGHT_SLASH
	learnset 38, FLAMETHROWER
	learnset 44, DARK_PULSE
	learnset 50, CRUNCH
	learnset 57, OUTRAGE

	evos_attacks Strkdramon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_FRIENDLY, WRGARURMON
	evo_data EVOLVE_LEVEL, 40, CYBRDRAMON
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, DRAGON_RAGE
	learnset 11, METAL_CLAW
	learnset 16, KARATE_CHOP
	learnset 21, FLAME_CHARGE
	learnset 26, DRAGON_CLAW
	learnset 32, ROCK_SMASH
	learnset 38, SLASH
	learnset 44, BULK_UP
	learnset 50, OUTRAGE
	learnset 57, CLOSE_COMBAT

	evos_attacks Cybrdramon
	evo_data EVOLVE_LEVEL_IF, 54, EVO_FRIENDLY, WARGREYMON
	evo_data EVOLVE_LEVEL, 54, MCHNDRAMON
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, DRAGON_RAGE
	learnset 11, METAL_CLAW
	learnset 16, BITE
	learnset 21, DRAGONBREATH
	learnset 26, DRAGON_CLAW
	learnset 32, IRON_HEAD
	learnset 38, NIGHT_SLASH
	learnset 44, DRAGON_DANCE
	learnset 50, X_SCISSOR
	learnset 57, OUTRAGE

	evos_attacks Lalamon
	evo_data EVOLVE_LEVEL_IF, 26, EVO_NIGHT, WOODMON
	evo_data EVOLVE_LEVEL, 26, TOGEMON
	learnset 1, ABSORB
	learnset 1, SING
	learnset 5, GUST
	learnset 9, GROWTH
	learnset 13, RAZOR_LEAF
	learnset 17, MEGA_DRAIN
	learnset 22, SWEET_KISS
	learnset 27, AIR_SLASH
	learnset 32, RECOVER
	learnset 37, ENERGY_BALL
	learnset 43, HURRICANE

	evos_attacks Woodmon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_FRIENDLY, TAOMON
	evo_data EVOLVE_LEVEL, 40, CHERRYMON
	learnset 1, ABSORB
	learnset 1, DEFENSE_CURL
	learnset 6, ASTONISH
	learnset 11, LEECH_SEED
	learnset 16, MEGA_DRAIN
	learnset 21, GROWTH
	learnset 26, SEED_BOMB
	learnset 32, HEADBUTT
	learnset 38, GIGA_DRAIN
	learnset 44, CURSE
	learnset 50, POWER_WHIP
	learnset 57, SOLAR_BEAM

	evos_attacks Cherrymon
	evo_data EVOLVE_HOLDING, EBONWU_CORE, TR_ANYTIME, EBONWUMON
	evo_data EVOLVE_LEVEL_IF, 54, EVO_NIGHT, GKUWAGAMON
	evo_data EVOLVE_LEVEL, 54, ROSEMON
	learnset 1, ABSORB
	learnset 1, GROWTH
	learnset 6, ASTONISH
	learnset 11, LEECH_SEED
	learnset 16, MEGA_DRAIN
	learnset 21, CONFUSE_RAY
	learnset 26, SEED_BOMB
	learnset 32, GIGA_DRAIN
	learnset 38, CURSE
	learnset 44, ENERGY_BALL
	learnset 50, RECOVER
	learnset 57, POWER_WHIP

	evos_attacks Uveedramon
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, DRAGON_RAGE
	learnset 11, GUST
	learnset 16, DRAGONBREATH
	learnset 21, WING_ATTACK
	learnset 26, DRAGON_CLAW
	learnset 32, AIR_SLASH
	learnset 38, AGILITY
	learnset 44, RECOVER
	learnset 50, DRAGON_DANCE
	learnset 57, EXTREMESPEED
	learnset 64, HURRICANE

	evos_attacks Plesiomon
	learnset 1, WATER_GUN
	learnset 1, SING
	learnset 6, CONFUSION
	learnset 11, ICY_WIND
	learnset 16, BUBBLE_BEAM
	learnset 21, WRAP
	learnset 26, WATER_PULSE
	learnset 32, ICE_BEAM
	learnset 38, RECOVER
	learnset 44, SURF
	learnset 50, CALM_MIND
	learnset 57, HYDRO_PUMP

	evos_attacks GotsumonPlain
	evo_data EVOLVE_LEVEL_IF, 26, EVO_NIGHT, GOLEMON
	evo_data EVOLVE_LEVEL, 26, MONOCROMON
	learnset 1, TACKLE
	learnset 1, DEFENSE_CURL
	learnset 5, ROCK_THROW
	learnset 9, KARATE_CHOP
	learnset 13, ANCIENTPOWER
	learnset 17, ROCK_BLAST
	learnset 22, BULLDOZE
	learnset 27, ROCK_SLIDE
	learnset 32, IRON_HEAD
	learnset 37, EARTHQUAKE
	learnset 43, STONE_EDGE

	evos_attacks MonocromonPlain
	evo_data EVOLVE_LEVEL_IF, 40, EVO_TEN_WINS * 6, MEGADRAMON
	evo_data EVOLVE_STAT, 40, ATK_GT_DEF, MAMMOTHMON
	evo_data EVOLVE_STAT, 40, ATK_LT_DEF, TRICERAMON
	evo_data EVOLVE_STAT, 40, ATK_EQ_DEF, TRICERAMON
	learnset 1, TACKLE
	learnset 1, LEER
	learnset 6, ROCK_THROW
	learnset 11, MUD_SLAP
	learnset 16, HORN_ATTACK
	learnset 21, EMBER
	learnset 26, ROCK_SLIDE
	learnset 32, BULLDOZE
	learnset 38, TAKE_DOWN
	learnset 44, FLAMETHROWER
	learnset 50, EARTHQUAKE
	learnset 57, STONE_EDGE

	evos_attacks GolemonPlain
	evo_data EVOLVE_LEVEL_IF, 40, EVO_FRIENDLY, MAMMOTHMON
	evo_data EVOLVE_LEVEL, 40, TRICERAMON
	learnset 1, TACKLE
	learnset 1, DEFENSE_CURL
	learnset 6, ROCK_THROW
	learnset 11, MACH_PUNCH
	learnset 16, ROCK_BLAST
	learnset 21, HEADBUTT
	learnset 26, ROCK_SLIDE
	learnset 32, BODY_SLAM
	learnset 38, BULLDOZE
	learnset 44, CURSE
	learnset 50, STONE_EDGE
	learnset 57, EXPLOSION

	evos_attacks GotsumonAlolan
	learnset 1, TACKLE
	learnset 1, DEFENSE_CURL
	learnset 4, THUNDERSHOCK ; Charge → new move
	learnset 6, RAPID_SPIN ; Rock Polish → event move
	learnset 10, ROLLOUT
	learnset 12, SPARK
	learnset 16, ROCK_THROW
	learnset 18, ANCIENTPOWER ; Smack Down → HGSS tutor move
	learnset 22, THUNDERPUNCH
	learnset 24, ROCK_BLAST ; Self-Destruct → Rock Blast
	learnset 28, SANDSTORM ; Stealth Rock → TM move
	learnset 30, ROCK_SLIDE ; Rock Blast → TM move
	learnset 34, WILD_CHARGE ; Discharge → new move
	learnset 36, EXPLOSION
	learnset 40, DOUBLE_EDGE
	learnset 42, STONE_EDGE

	evos_attacks MonocromonAlolan
	learnset 1, TACKLE
	learnset 1, DEFENSE_CURL
	learnset 4, THUNDERSHOCK ; Charge → new move
	learnset 6, RAPID_SPIN ; Rock Polish → event move
	learnset 10, ROLLOUT
	learnset 12, SPARK
	learnset 16, ROCK_THROW
	learnset 18, ANCIENTPOWER ; Smack Down → HGSS tutor move
	learnset 22, THUNDERPUNCH
	learnset 24, ROCK_BLAST ; Self-Destruct → Rock Blast
	learnset 30, SANDSTORM ; Stealth Rock → TM move
	learnset 34, ROCK_SLIDE ; Rock Blast → TM move
	learnset 40, WILD_CHARGE ; Discharge → new move
	learnset 44, EXPLOSION
	learnset 50, DOUBLE_EDGE
	learnset 54, STONE_EDGE

	evos_attacks GolemonAlolan
	learnset 1, TACKLE
	learnset 1, DEFENSE_CURL
	learnset 4, THUNDERSHOCK ; Charge → new move
	learnset 6, RAPID_SPIN ; Rock Polish → event move
	learnset 10, ROLLOUT
	learnset 12, SPARK
	learnset 16, ROCK_THROW
	learnset 18, ANCIENTPOWER ; Smack Down → HGSS tutor move
	learnset 22, THUNDERPUNCH
	learnset 24, ROCK_BLAST ; Self-Destruct → Rock Blast
	learnset 30, SANDSTORM ; Stealth Rock → TM move
	learnset 34, ROCK_SLIDE ; Rock Blast → TM move
	learnset 40, WILD_CHARGE ; Discharge → new move
	learnset 44, EXPLOSION
	learnset 50, DOUBLE_EDGE
	learnset 54, STONE_EDGE
	learnset 60, GYRO_BALL ; Heavy Slam → similar move

	evos_attacks TriceramonPlain
	evo_data EVOLVE_HOLDING, AZULONG_CORE, TR_ANYTIME, AZULONGMON
	evo_data EVOLVE_HOLDING, EBONWU_CORE, TR_ANYTIME, EBONWUMON
	evo_data EVOLVE_LEVEL_IF, 54, EVO_TEN_WINS * 10, WARGREYMON
	evo_data EVOLVE_LEVEL, 54, VIKEMON
	learnset 1, TACKLE
	learnset 1, LEER
	learnset 6, MUD_SLAP
	learnset 11, HORN_ATTACK
	learnset 16, ROCK_THROW
	learnset 21, MAGNITUDE
	learnset 26, BULLDOZE
	learnset 32, TAKE_DOWN
	learnset 38, ROCK_SLIDE
	learnset 44, IRON_HEAD
	learnset 50, EARTHQUAKE
	learnset 57, MEGAHORN

	evos_attacks TriceramonGalarian
	learnset 1, GROWL
	learnset 1, TACKLE
	learnset 4, LEER ; Tail Whip → similar move
	learnset 9, CONFUSION
	learnset 13, DISARM_VOICE ; Fairy Wind → similar move
	learnset 17, STOMP
	learnset 21, HEALINGLIGHT ; Heal Pulse → similar move
	learnset 25, PSYBEAM
	learnset 29, TAKE_DOWN
	learnset 33, DAZZLINGLEAM
	learnset 37, AGILITY
	learnset 41, PSYCHIC_M
	learnset 45, EXTREMESPEED ; Bounce → new move
	learnset 49, MOONBLAST ; Healing Wish → new move

	evos_attacks SklgreymonPlain
	evo_data EVOLVE_LEVEL_IF, 54, EVO_NEGLECTED, MEGIDRAMON
	evo_data EVOLVE_LEVEL_IF, 54, EVO_FRIENDLY, WARGREYMON
	evo_data EVOLVE_LEVEL, 54, MCHNDRAMON
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, EMBER
	learnset 11, PURSUIT
	learnset 16, LICK
	learnset 21, BITE
	learnset 26, FLAMETHROWER
	learnset 32, SHADOW_CLAW
	learnset 38, NIGHT_SLASH
	learnset 44, CRUNCH
	learnset 50, FIRE_BLAST
	learnset 57, FLARE_BLITZ

	evos_attacks SklgreymonGalarian
	learnset 1, PLAY_ROUGH ; evolution move
	learnset 1, MEGAHORN
	learnset 1, GROWL
	learnset 1, TACKLE
	learnset 4, LEER ; Tail Whip → similar move
	learnset 9, CONFUSION
	learnset 13, DISARM_VOICE ; Fairy Wind → similar move
	learnset 17, STOMP
	learnset 21, HEALINGLIGHT ; Heal Pulse → similar move
	learnset 25, PSYBEAM
	learnset 29, TAKE_DOWN
	learnset 33, DAZZLINGLEAM
	learnset 37, AGILITY
	learnset 41, PSYCHIC_M
	learnset 45, EXTREMESPEED ; Bounce → new move
	learnset 49, MOONBLAST ; Healing Wish → new move

	evos_attacks OtamamonPlain
	evo_data EVOLVE_LEVEL_IF, 26, EVO_NEGLECTED, RAREMON
	evo_data EVOLVE_LEVEL_IF, 26, EVO_FRIENDLY, SEADRAMON
	evo_data EVOLVE_LEVEL, 26, GEKOMON
	learnset 1, WATER_GUN
	learnset 1, SING
	learnset 5, ACID
	learnset 9, BUBBLE_BEAM
	learnset 13, HYPNOSIS
	learnset 17, SUPERSONIC
	learnset 22, WATER_PULSE
	learnset 27, AMNESIA
	learnset 32, HYPER_VOICE
	learnset 37, SURF
	learnset 43, PERISH_SONG

	evos_attacks OtamamonGalarian
	learnset 1, CURSE
	learnset 1, TACKLE
	learnset 5, GROWL
	learnset 9, ACID
	learnset 14, CONFUSION
	learnset 19, DISABLE
	learnset 23, HEADBUTT
	learnset 28, WATER_PULSE
	learnset 32, ZEN_HEADBUTT
	learnset 36, SAFEGUARD ; Slack Off → egg move
	learnset 41, AMNESIA
	learnset 45, PSYCHIC_M
	learnset 49, RAIN_DANCE
	learnset 54, BELLY_DRUM ; Psych Up → egg move
	learnset 58, RECOVER ; Heal Pulse → similar move

	evos_attacks GekomonPlain
	evo_data EVOLVE_LEVEL_IF, 40, EVO_NEGLECTED, ETEMON
	evo_data EVOLVE_LEVEL_IF, 40, EVO_FRIENDLY, MSEADRAMON
	evo_data EVOLVE_LEVEL, 40, SHGNGKOMON
	learnset 1, WATER_GUN
	learnset 1, SING
	learnset 6, ACID
	learnset 11, SUPERSONIC
	learnset 16, BUBBLE_BEAM
	learnset 21, HYPNOSIS
	learnset 26, WATER_PULSE
	learnset 32, HYPER_VOICE
	learnset 38, ENCORE
	learnset 44, AMNESIA
	learnset 50, SURF
	learnset 57, PERISH_SONG

	evos_attacks GekomonGalarian
	learnset 1, GUNK_SHOT ; Shell Side Arm → similar move ; evolution move
	learnset 1, CURSE
	learnset 1, TACKLE
	learnset 5, GROWL
	learnset 9, ACID
	learnset 14, CONFUSION
	learnset 19, DISABLE
	learnset 23, HEADBUTT
	learnset 28, WATER_PULSE
	learnset 32, ZEN_HEADBUTT
	learnset 36, SAFEGUARD ; Slack Off → egg move
	learnset 43, AMNESIA
	learnset 49, PSYCHIC_M
	learnset 55, RAIN_DANCE
	learnset 62, BELLY_DRUM ; Psych Up → egg move
	learnset 68, RECOVER ; Heal Pulse → similar move

	evos_attacks Hagurumon
	evo_data EVOLVE_LEVEL_IF, 26, EVO_FRIENDLY, PORYMON
	evo_data EVOLVE_LEVEL, 26, GUARDROMON
	learnset 1, THUNDERSHOCK
	learnset 1, TACKLE
	learnset 5, METAL_CLAW
	learnset 9, THUNDER_WAVE
	learnset 13, SPARK
	learnset 17, GYRO_BALL
	learnset 22, RAPID_SPIN
	learnset 27, THUNDERBOLT
	learnset 32, FLASH_CANNON
	learnset 37, SCREECH
	learnset 43, ZAP_CANNON

	evos_attacks Guardromon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_FRIENDLY, DATAMON
	evo_data EVOLVE_LEVEL_IF, 40, EVO_TEN_WINS * 6, MEGADRAMON
	evo_data EVOLVE_LEVEL, 40, ANDROMON
	learnset 1, THUNDERSHOCK
	learnset 1, DEFENSE_CURL
	learnset 6, METAL_CLAW
	learnset 11, KARATE_CHOP
	learnset 16, SPARK
	learnset 21, SMOKESCREEN
	learnset 26, FLASH_CANNON
	learnset 32, THUNDERPUNCH
	learnset 38, GYRO_BALL
	learnset 44, IRON_HEAD
	learnset 50, THUNDERBOLT
	learnset 57, EXPLOSION

	evos_attacks AndromonPlain
	evo_data EVOLVE_LEVEL_IF, 54, EVO_FRIENDLY, MTLGARURMN
	evo_data EVOLVE_LEVEL, 54, MCHNDRAMON
	learnset 1, THUNDERSHOCK
	learnset 1, LEER
	learnset 6, METAL_CLAW
	learnset 11, KARATE_CHOP
	learnset 16, SPARK
	learnset 21, BULLET_PUNCH
	learnset 26, FLASH_CANNON
	learnset 32, THUNDERPUNCH
	learnset 38, IRON_HEAD
	learnset 44, ROCK_SMASH
	learnset 50, THUNDERBOLT
	learnset 57, ZAP_CANNON

	evos_attacks AndromonGalarian
	learnset 1, PECK
	learnset 1, MUD_SLAP ; Sand Attack → similar move
	learnset 5, LEER
	learnset 10, QUICK_ATTACK ; Fury Cutter → egg move
if DEF(FAITHFUL)
	learnset 15, ROCK_SMASH
else
	learnset 15, REVERSAL ; Rock Smash → TM move
endc
	learnset 20, FEINT_ATTACK ; Brutal Swing → similar move
	learnset 25, PROTECT ; Detect → similar move
	learnset 30, KNOCK_OFF
	learnset 35, STEEL_WING ; Defog → TM move
if DEF(FAITHFUL)
	learnset 40, NIGHT_SLASH ; Brick Break → egg move
else
	learnset 40, ROCK_SMASH ; Brick Break
endc
	learnset 45, SWORDS_DANCE
	learnset 50, BODY_SLAM ; Slam → TR move
	learnset 55, POISON_JAB ; Leaf Blade → TR move
	learnset 60, CLOSE_COMBAT ; Final Gambit → TR move
	learnset 65, BRAVE_BIRD

	evos_attacks Shgngkomon
	evo_data EVOLVE_LEVEL_IF, 54, EVO_NIGHT, MTLETEMON
	evo_data EVOLVE_LEVEL, 54, PLESIOMON
	learnset 1, WATER_GUN
	learnset 1, SING
	learnset 6, VINE_WHIP
	learnset 11, SUPERSONIC
	learnset 16, BUBBLE_BEAM
	learnset 21, MEGA_DRAIN
	learnset 26, WATER_PULSE
	learnset 32, HYPER_VOICE
	learnset 38, AMNESIA
	learnset 44, ENERGY_BALL
	learnset 50, SURF
	learnset 57, HYDRO_PUMP

	evos_attacks Cherubimon
	learnset 1, CONFUSION
	learnset 1, CHARM
	learnset 6, PURSUIT
	learnset 11, THUNDERSHOCK
	learnset 16, PSYBEAM
	learnset 21, HEADBUTT
	learnset 26, DARK_PULSE
	learnset 32, EXTRASENSORY
	learnset 38, THUNDERBOLT
	learnset 44, BODY_SLAM
	learnset 50, CALM_MIND
	learnset 57, PSYCHIC_M
	learnset 64, THUNDER

	evos_attacks Algomon
	learnset 1, ABSORB
	learnset 1, LEER
	learnset 6, PURSUIT
	learnset 11, CONFUSION
	learnset 16, MEGA_DRAIN
	learnset 21, DISABLE
	learnset 26, DARK_PULSE
	learnset 32, GIGA_DRAIN
	learnset 38, PSYCHIC_M
	learnset 44, RECOVER
	learnset 50, NASTY_PLOT
	learnset 57, ENERGY_BALL

	evos_attacks Whamon
	evo_data EVOLVE_STAT, 54, ATK_GT_DEF, MTLSEADRMN
	evo_data EVOLVE_STAT, 54, ATK_LT_DEF, PLESIOMON
	evo_data EVOLVE_STAT, 54, ATK_EQ_DEF, PLESIOMON
	learnset 1, WATER_GUN
	learnset 1, SUPERSONIC
	learnset 6, TACKLE
	learnset 11, DEFENSE_CURL
	learnset 16, BUBBLE_BEAM
	learnset 21, HEADBUTT
	learnset 26, WATER_PULSE
	learnset 32, BODY_SLAM
	learnset 38, AMNESIA
	learnset 44, SURF
	learnset 50, REST
	learnset 57, HYDRO_PUMP

	evos_attacks NumemonPlain
	evo_data EVOLVE_LEVEL_IF, 38, EVO_FRIENDLY, MONZAEMON
	evo_data EVOLVE_LEVEL, 38, ETEMON
	learnset 1, ACID
	learnset 1, LEER
	learnset 6, LICK
	learnset 11, MUD_SLAP
	learnset 16, MINIMIZE
	learnset 21, VENOSHOCK
	learnset 26, DIZZY_PUNCH
	learnset 32, TOXIC
	learnset 38, SLUDGE_BOMB
	learnset 44, AMNESIA
	learnset 50, BODY_SLAM
	learnset 57, GUNK_SHOT

	evos_attacks NumemonAlolan
	learnset 1, TACKLE ; Pound → similar move
	learnset 1, ACID ; Poison Gas → new move
	learnset 4, DEFENSE_CURL ; Harden → similar move
	learnset 7, BITE
	learnset 12, DISABLE
	learnset 15, VENOSHOCK ; Acid Spray → tutor move
	learnset 18, HAZE ; Poison Fang → egg move
	learnset 21, MINIMIZE
	learnset 26, FEINT_ATTACK ; Fling → new move
	learnset 29, KNOCK_OFF
	learnset 32, CRUNCH
	learnset 37, SCREECH
	learnset 40, GUNK_SHOT
	learnset 43, PAIN_SPLIT ; Acid Armor → HGSS tutor move
	learnset 46, TOXIC_SPIKES ; Belch → SV TM move

	evos_attacks RaremonPlain
	evo_data EVOLVE_LEVEL_IF, 40, EVO_NIGHT, PHANTOMON
	evo_data EVOLVE_LEVEL, 40, DATAMON
	learnset 1, ACID
	learnset 1, SCREECH
	learnset 6, METAL_CLAW
	learnset 11, SMOKESCREEN
	learnset 16, VENOSHOCK
	learnset 21, MUD_SLAP
	learnset 26, POISON_JAB
	learnset 32, TOXIC
	learnset 38, FLASH_CANNON
	learnset 44, SLUDGE_BOMB
	learnset 50, EXPLOSION
	learnset 57, GUNK_SHOT

	evos_attacks RaremonAlolan
	learnset 1, MOONBLAST ; LGPE move
	learnset 1, TACKLE ; Pound → similar move
	learnset 1, ACID ; Poison Gas → new move
	learnset 4, DEFENSE_CURL ; Harden → similar move
	learnset 7, BITE
	learnset 12, DISABLE
	learnset 15, VENOSHOCK ; Acid Spray → tutor move
	learnset 18, HAZE ; Poison Fang → egg move
	learnset 21, MINIMIZE
	learnset 26, FEINT_ATTACK ; Fling → new move
	learnset 29, KNOCK_OFF
	learnset 32, CRUNCH
	learnset 37, SCREECH
	learnset 40, GUNK_SHOT
	learnset 46, PAIN_SPLIT ; Acid Armor → HGSS tutor move
	learnset 52, TOXIC_SPIKES ; Belch → SV TM move

	evos_attacks Datamon
	evo_data EVOLVE_LEVEL_IF, 54, EVO_NIGHT, ALGOMON
	evo_data EVOLVE_LEVEL, 54, MCHNDRAMON
	learnset 1, THUNDERSHOCK
	learnset 1, SCREECH
	learnset 6, CONFUSION
	learnset 11, THUNDER_WAVE
	learnset 16, SPARK
	learnset 21, DISABLE
	learnset 26, THUNDERBOLT
	learnset 32, RECOVER
	learnset 38, FLASH_CANNON
	learnset 44, EXPLOSION
	learnset 50, NASTY_PLOT
	learnset 57, THUNDER

	evos_attacks Mtletemon
	learnset 1, SCRATCH
	learnset 1, SWAGGER
	learnset 6, METAL_CLAW
	learnset 11, KARATE_CHOP
	learnset 16, ENCORE
	learnset 21, BULLET_PUNCH
	learnset 26, IRON_HEAD
	learnset 32, ROCK_SMASH
	learnset 38, HYPER_VOICE
	learnset 44, BULK_UP
	learnset 50, FLASH_CANNON
	learnset 57, CLOSE_COMBAT

	evos_attacks Tsumemon
	evo_data EVOLVE_LEVEL_IF, 14, EVO_NIGHT, DMIDEVIMON
	evo_data EVOLVE_LEVEL, 14, KERAMON
	learnset 1, LICK
	learnset 1, ACID
	learnset 5, SCREECH
	learnset 9, ASTONISH
	learnset 13, CONFUSE_RAY
	learnset 17, HEX
	learnset 22, POISON_JAB
	learnset 27, SHADOW_BALL
	learnset 32, SLUDGE_BOMB

	evos_attacks Keramon
	evo_data EVOLVE_LEVEL_IF, 30, EVO_NEGLECTED, NUMEMON
	evo_data EVOLVE_LEVEL_IF, 30, EVO_FRIENDLY, WIZARDMON
	evo_data EVOLVE_LEVEL, 30, KRYSALIMON
	learnset 1, ASTONISH
	learnset 1, SCREECH
	learnset 5, LICK
	learnset 9, PURSUIT
	learnset 13, RAPID_SPIN
	learnset 17, HEX
	learnset 22, CONFUSE_RAY
	learnset 27, NIGHT_SLASH
	learnset 32, SHADOW_BALL
	learnset 37, DARK_PULSE
	learnset 43, NASTY_PLOT

	evos_attacks Krysalimon
	evo_data EVOLVE_LEVEL_IF, 42, EVO_FRIENDLY, TAOMON
	evo_data EVOLVE_LEVEL_IF, 42, EVO_TEN_WINS * 6, CYBRDRAMON
	evo_data EVOLVE_LEVEL, 42, INFERMON
	learnset 1, ASTONISH
	learnset 1, DEFENSE_CURL
	learnset 6, SCREECH
	learnset 11, PURSUIT
	learnset 16, HEX
	learnset 21, PROTECT
	learnset 26, SHADOW_CLAW
	learnset 32, RAPID_SPIN
	learnset 38, NIGHT_SLASH
	learnset 44, SHADOW_BALL
	learnset 50, DARK_PULSE
	learnset 57, EXPLOSION

	evos_attacks Armdilomon
	evo_data EVOLVE_ITEM, DIGIMENTAL_KNOWLEDGE, DIGMON
	evo_data EVOLVE_ITEM, DIGIMENTAL_RELIABILITY, SUBMARIMON
	evo_data EVOLVE_LEVEL, 26, ANKYLOMON
	learnset 1, SCRATCH
	learnset 1, DEFENSE_CURL
	learnset 5, MUD_SLAP
	learnset 9, ROLLOUT
	learnset 13, MAGNITUDE
	learnset 17, RAPID_SPIN
	learnset 22, SLASH
	learnset 27, DIG
	learnset 32, ROCK_SLIDE
	learnset 37, PROTECT
	learnset 43, EARTHQUAKE

	evos_attacks Tapirmon
	evo_data EVOLVE_LEVEL_IF, 26, EVO_FRIENDLY, WIZARDMON
	evo_data EVOLVE_LEVEL_IF, 26, EVO_NIGHT, MONOCROMON
	evo_data EVOLVE_LEVEL, 26, BOARMON
	learnset 1, TACKLE
	learnset 1, HYPNOSIS
	learnset 5, CONFUSION
	learnset 9, GROWL
	learnset 13, HEADBUTT
	learnset 17, PSYBEAM
	learnset 22, AMNESIA
	learnset 27, BODY_SLAM
	learnset 32, DREAM_EATER
	learnset 37, PSYCHIC_M
	learnset 43, FUTURE_SIGHT

	evos_attacks Boarmon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_TEN_WINS * 6, TRICERAMON
	evo_data EVOLVE_LEVEL, 40, MAMMOTHMON
	learnset 1, TACKLE
	learnset 1, LEER
	learnset 6, EMBER
	learnset 11, MUD_SLAP
	learnset 16, FLAME_CHARGE
	learnset 21, HORN_ATTACK
	learnset 26, BULLDOZE
	learnset 32, TAKE_DOWN
	learnset 38, FLAMETHROWER
	learnset 44, IRON_HEAD
	learnset 50, EARTHQUAKE
	learnset 57, FLARE_BLITZ

	evos_attacks Crabmon
	evo_data EVOLVE_LEVEL_IF, 26, EVO_FRIENDLY, SHELLMON
	evo_data EVOLVE_LEVEL_IF, 26, EVO_NIGHT, GESOMON
	evo_data EVOLVE_LEVEL, 26, COELAMON
	learnset 1, WATER_GUN
	learnset 1, LEER
	learnset 5, ROCK_THROW
	learnset 9, METAL_CLAW
	learnset 13, AQUA_JET
	learnset 17, DEFENSE_CURL
	learnset 22, SLASH
	learnset 27, ROCK_SLIDE
	learnset 32, SWORDS_DANCE
	learnset 37, CRABHAMMER
	learnset 43, STONE_EDGE

	evos_attacks Coelamon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_FRIENDLY, WHAMON
	evo_data EVOLVE_LEVEL, 40, MSEADRAMON
	learnset 1, WATER_GUN
	learnset 1, LEER
	learnset 6, METAL_CLAW
	learnset 11, AQUA_JET
	learnset 16, ANCIENTPOWER
	learnset 21, BITE
	learnset 26, IRON_HEAD
	learnset 32, AQUA_TAIL
	learnset 38, CURSE
	learnset 44, CRUNCH
	learnset 50, WATERFALL
	learnset 57, CRABHAMMER

	evos_attacks InfermonPlain
	evo_data EVOLVE_LEVEL_IF, 54, EVO_NIGHT, ALGOMON
	evo_data EVOLVE_LEVEL, 54, DIABOROMON
	learnset 1, ASTONISH
	learnset 1, SCREECH
	learnset 6, LICK
	learnset 11, PURSUIT
	learnset 16, RAPID_SPIN
	learnset 21, HEX
	learnset 26, SHADOW_CLAW
	learnset 32, NIGHT_SLASH
	learnset 38, AGILITY
	learnset 44, SHADOW_BALL
	learnset 50, DARK_PULSE
	learnset 57, HYPER_BEAM

	evos_attacks DiaboromonPlain
	learnset 1, ASTONISH
	learnset 1, SCREECH
	learnset 6, PURSUIT
	learnset 11, RAPID_SPIN
	learnset 16, HEX
	learnset 21, CONFUSE_RAY
	learnset 26, SHADOW_BALL
	learnset 32, NIGHT_SLASH
	learnset 38, AGILITY
	learnset 44, DARK_PULSE
	learnset 50, NASTY_PLOT
	learnset 57, HYPER_BEAM

	evos_attacks InfermonHisuian
	learnset 1, TACKLE
	learnset 1, THUNDERSHOCK ; LGPE move
	learnset 1, ABSORB ; new move
	learnset 4, SONIC_BOOM
	learnset 6, AGILITY ; Eerie Impulse → event move
	learnset 9, SPARK
	learnset 11, ROLLOUT
	learnset 13, SCREECH
	learnset 16, THUNDER_WAVE ; Charge Beam → TM move
	learnset 20, SWIFT
	learnset 22, THUNDERBOLT ; Electro Ball → TM move
	learnset 26, ENERGY_BALL
	learnset 29, LIGHT_SCREEN
	learnset 34, EXPLOSION ; Magnet Rise → Explosion
	learnset 37, THUNDER ; Discharge → TM move
	learnset 41, SOLAR_BEAM ; Chloroblast → TM move
	learnset 46, GYRO_BALL
	learnset 48, MIRROR_COAT

	evos_attacks DiaboromonHisuian
	learnset 1, TACKLE
	learnset 1, THUNDERSHOCK ; LGPE move
	learnset 1, ABSORB ; new move
	learnset 4, SONIC_BOOM
	learnset 6, AGILITY ; Eerie Impulse → event move
	learnset 9, SPARK
	learnset 11, ROLLOUT
	learnset 13, SCREECH
	learnset 16, THUNDER_WAVE ; Charge Beam → TM move
	learnset 20, SWIFT
	learnset 22, THUNDERBOLT ; Electro Ball → TM move
	learnset 26, ENERGY_BALL
	learnset 29, LIGHT_SCREEN
	learnset 36, EXPLOSION ; Magnet Rise → Explosion
	learnset 41, THUNDER ; Discharge → TM move
	learnset 47, SOLAR_BEAM ; Chloroblast → TM move
	learnset 54, GYRO_BALL
	learnset 58, MIRROR_COAT

	evos_attacks Chuumon
	evo_data EVOLVE_LEVEL_IF, 24, EVO_NEGLECTED, NUMEMON
	evo_data EVOLVE_LEVEL_IF, 24, EVO_FRIENDLY, GATOMON
	evo_data EVOLVE_LEVEL, 24, SUKEMON
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 5, QUICK_ATTACK
	learnset 9, BITE
	learnset 13, SUPER_FANG
	learnset 17, THIEF
	learnset 22, DIG
	learnset 27, SLASH
	learnset 32, HYPER_FANG
	learnset 37, AGILITY
	learnset 43, DOUBLE_EDGE

	evos_attacks DigmonPlain
	evo_data EVOLVE_LEVEL_IF, 40, EVO_FRIENDLY, MKABUTRMON
	evo_data EVOLVE_LEVEL, 40, TRICERAMON
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, MUD_SLAP
	learnset 11, METAL_CLAW
	learnset 16, MAGNITUDE
	learnset 21, ROCK_THROW
	learnset 26, DIG
	learnset 32, BUG_BITE
	learnset 38, IRON_HEAD
	learnset 44, ROCK_SLIDE
	learnset 50, X_SCISSOR
	learnset 57, EARTHQUAKE

	evos_attacks DigmonAlolan
	learnset 1, TACKLE ; Barrage → new move
	learnset 1, HYPNOSIS
	learnset 1, CONFUSION
	learnset 1, DRAGON_PULSE ; evolution move
	learnset 17, DRAGON_RAGE ; Psyshock → new move
	learnset 27, ZEN_HEADBUTT ; Egg Bomb → tutor move
	learnset 37, POWER_WHIP ; Wood Hammer → new move
	learnset 47, OUTRAGE ; Leaf Storm → S/M TM move

	evos_attacks Sabrleomon
	evo_data EVOLVE_HOLDING, BAIHU_CORE, TR_ANYTIME, BAIHUMON
	evo_data EVOLVE_LEVEL_IF, 54, EVO_FRIENDLY, VIKEMON
	evo_data EVOLVE_LEVEL, 54, MTLGARURMN
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, KARATE_CHOP
	learnset 11, BITE
	learnset 16, QUICK_ATTACK
	learnset 21, PIN_MISSILE
	learnset 26, ROCK_SMASH
	learnset 32, SLASH
	learnset 38, CRUNCH
	learnset 44, SWORDS_DANCE
	learnset 50, AGILITY
	learnset 57, CLOSE_COMBAT

	evos_attacks MtlseadrmnPlain
	learnset 1, WATER_GUN
	learnset 1, LEER
	learnset 6, METAL_CLAW
	learnset 11, DRAGON_RAGE
	learnset 16, AQUA_JET
	learnset 21, BUBBLE_BEAM
	learnset 26, FLASH_CANNON
	learnset 32, AQUA_TAIL
	learnset 38, ICE_BEAM
	learnset 44, DRAGON_PULSE
	learnset 50, IRON_HEAD
	learnset 57, HYDRO_PUMP
	learnset 64, HYPER_BEAM

	evos_attacks MtlseadrmnAlolan
	learnset 1, SWORDS_DANCE ; evolution move
	learnset 1, GROWL
	learnset 3, TACKLE ; Tail Whip → new move
	learnset 7, ASTONISH ; Bone Club → new move
	learnset 11, FIRE_SPIN ; Flame Wheel → LGPE move
	learnset 13, LEER
	learnset 17, HEX
	learnset 21, BONEMERANG
	learnset 23, WILL_O_WISP
	learnset 27, SHADOW_CLAW ; Shadow Bone → similar move
	learnset 33, THRASH
	learnset 37, KNOCK_OFF ; Fling → TM move
	learnset 43, ACROBATICS ; Stomping Tantrum → new move
	learnset 49, ROCK_SMASH ; Endeavor → TM move
	learnset 53, FLARE_BLITZ
	learnset 59, PAIN_SPLIT ; Retaliate → S/M tutor move
	learnset 65, OUTRAGE ; Bone Rush → HGSS tutor move

	evos_attacks Sukemon
	evo_data EVOLVE_LEVEL_IF, 38, EVO_FRIENDLY, MONZAEMON
	evo_data EVOLVE_LEVEL, 38, ETEMON
	learnset 1, ACID
	learnset 1, LEER
	learnset 6, TACKLE
	learnset 11, ENCORE
	learnset 16, MINIMIZE
	learnset 21, VENOSHOCK
	learnset 26, POISON_JAB
	learnset 32, THIEF
	learnset 38, TOXIC
	learnset 44, SLUDGE_BOMB
	learnset 50, SWAGGER
	learnset 57, GUNK_SHOT

	evos_attacks Coralmon
	evo_data EVOLVE_LEVEL_IF, 26, EVO_NIGHT, SEADRAMON
	evo_data EVOLVE_LEVEL, 26, SHELLMON
	learnset 1, WATER_GUN
	learnset 1, DEFENSE_CURL
	learnset 5, ROCK_THROW
	learnset 9, BUBBLE_BEAM
	learnset 13, ANCIENTPOWER
	learnset 17, RECOVER
	learnset 22, SPIKES
	learnset 27, POWER_GEM
	learnset 32, SCALD
	learnset 37, MIRROR_COAT
	learnset 43, STONE_EDGE

	evos_attacks Gesomon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_TEN_WINS * 6, MSEADRAMON
	evo_data EVOLVE_LEVEL, 40, MRNKIMERAM
	learnset 1, WATER_GUN
	learnset 1, LEER
	learnset 6, WRAP
	learnset 11, SMOKESCREEN
	learnset 16, BUBBLE_BEAM
	learnset 21, BITE
	learnset 26, OCTAZOOKA
	learnset 32, NIGHT_SLASH
	learnset 38, ICE_BEAM
	learnset 44, AQUA_TAIL
	learnset 50, SURF
	learnset 57, HYDRO_PUMP

	evos_attacks Ladydvimon
	evo_data EVOLVE_LEVEL_IF, 54, EVO_NEGLECTED, APOCALYMON
	evo_data EVOLVE_LEVEL_IF, 54, EVO_FRIENDLY, OPHANIMON
	evo_data EVOLVE_LEVEL, 54, ROSEMON
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, PURSUIT
	learnset 11, ACID
	learnset 16, GUST
	learnset 21, FEINT_ATTACK
	learnset 26, NIGHT_SLASH
	learnset 32, CONFUSE_RAY
	learnset 38, DRAINING_KISS
	learnset 44, SUCKER_PUNCH
	learnset 50, DARK_PULSE
	learnset 57, NASTY_PLOT
	learnset 64, SHADOW_BALL

	evos_attacks MyotismonPlain
	evo_data EVOLVE_LEVEL_IF, 54, EVO_NIGHT, DIABOROMON
	evo_data EVOLVE_LEVEL, 54, APOCALYMON
	learnset 1, ACID
	learnset 1, LEER
	learnset 6, PURSUIT
	learnset 11, HYPNOSIS
	learnset 16, GUST
	learnset 21, FEINT_ATTACK
	learnset 26, VENOSHOCK
	learnset 32, NIGHT_SLASH
	learnset 38, GIGA_DRAIN
	learnset 44, SLUDGE_BOMB
	learnset 50, DARK_PULSE
	learnset 57, NASTY_PLOT

	evos_attacks MyotismonGalarian
	learnset 1, SAFEGUARD ; evolution move
	learnset 1, TACKLE
	learnset 4, GUST ; Smog → new move
	learnset 7, SMOKESCREEN
	learnset 12, ENDURE ; Assurance → TM move
	learnset 15, WILL_O_WISP ; Clear Smog → TM move
	learnset 18, SCREECH ; Sludge → Sw/Sh TM move
	learnset 23, RAGE ; Self-Destruct → RBY TM move
	learnset 26, HAZE ; Aromatherapy → Kantonian move
	learnset 29, GYRO_BALL
	learnset 34, PLAY_ROUGH ; Sludge Bomb → Sw/Sh TR move
	learnset 40, EXPLOSION
	learnset 46, DESTINY_BOND
	learnset 51, PAIN_SPLIT ; Belch → HGSS tutor move
	learnset 57, MOONBLAST ; Memento → new move

	evos_attacks Mrnkimeram
	evo_data EVOLVE_LEVEL_IF, 54, EVO_FRIENDLY, PLESIOMON
	evo_data EVOLVE_LEVEL_IF, 54, EVO_TEN_WINS * 10, MCHNDRAMON
	evo_data EVOLVE_LEVEL, 54, MTLSEADRMN
	learnset 1, WATER_GUN
	learnset 1, LEER
	learnset 6, GUST
	learnset 11, BITE
	learnset 16, BUBBLE_BEAM
	learnset 21, WING_ATTACK
	learnset 26, AQUA_TAIL
	learnset 32, SLASH
	learnset 38, BODY_SLAM
	learnset 44, ICE_BEAM
	learnset 50, WATERFALL
	learnset 57, DOUBLE_EDGE

	evos_attacks Apocalymon
	learnset 1, ASTONISH
	learnset 1, PURSUIT
	learnset 6, CURSE
	learnset 11, NIGHT_SHADE
	learnset 16, CONFUSE_RAY
	learnset 21, HEX
	learnset 26, SHADOW_BALL
	learnset 32, DARK_PULSE
	learnset 38, PAIN_SPLIT
	learnset 44, PSYCHIC_M
	learnset 50, NASTY_PLOT
	learnset 57, DESTINY_BOND
	learnset 64, EXPLOSION

	evos_attacks Eater
	learnset 1, ASTONISH
	learnset 1, LEER
	learnset 6, LICK
	learnset 11, WRAP
	learnset 16, DISABLE
	learnset 21, HEX
	learnset 26, DARK_PULSE
	learnset 32, PSYCHIC_M
	learnset 38, RECOVER
	learnset 44, SHADOW_BALL
	learnset 50, NASTY_PLOT
	learnset 57, OBLIVION

	evos_attacks Shurimon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_NIGHT, TAOMON
	evo_data EVOLVE_LEVEL, 40, LILYMON
	learnset 1, VINE_WHIP
	learnset 1, LEER
	learnset 6, METAL_CLAW
	learnset 11, QUICK_ATTACK
	learnset 16, RAZOR_LEAF
	learnset 21, SMOKESCREEN
	learnset 26, NIGHT_SLASH
	learnset 32, AGILITY
	learnset 38, SEED_BOMB
	learnset 44, X_SCISSOR
	learnset 50, SWORDS_DANCE
	learnset 57, IRON_HEAD

	evos_attacks Aquilamon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_FRIENDLY, AEROVDRMON
	evo_data EVOLVE_LEVEL, 40, GARUDAMON
	learnset 1, PECK
	learnset 1, FOCUS_ENERGY
	learnset 6, KARATE_CHOP
	learnset 11, GUST
	learnset 16, AERIAL_ACE
	learnset 21, HORN_ATTACK
	learnset 26, WING_ATTACK
	learnset 32, ROCK_SMASH
	learnset 38, AIR_SLASH
	learnset 44, CLOSE_COMBAT
	learnset 50, BRAVE_BIRD
	learnset 57, MEGAHORN

	evos_attacks Horsea
	evo_data EVOLVE_LEVEL, 32, SEADRA
	learnset 1, WATER_GUN ; Bubble → similar move
	learnset 5, SMOKESCREEN
	learnset 9, LEER
	learnset 13, BUBBLE_BEAM ; Water Gun → Bubble Beam
	learnset 17, AQUA_JET ; Twister → new move
	learnset 21, WATER_PULSE ; Bubble Beam → TM move
	learnset 26, FOCUS_ENERGY
	learnset 31, OUTRAGE ; Brine → HGSS tutor move
	learnset 36, AGILITY
	learnset 41, DRAGON_PULSE
	learnset 46, DRAGON_DANCE
	learnset 52, HYDRO_PUMP

	evos_attacks Seadra
	evo_data EVOLVE_TRADE, DRAGON_SCALE, KINGDRA
	learnset 1, WATER_GUN ; Bubble → similar move
	learnset 5, SMOKESCREEN
	learnset 9, LEER
	learnset 13, BUBBLE_BEAM ; Water Gun → Bubble Beam
	learnset 17, AQUA_JET ; Twister → new move
	learnset 21, WATER_PULSE ; Bubble Beam → TM move
	learnset 26, FOCUS_ENERGY
	learnset 31, OUTRAGE ; Brine → HGSS tutor move
	learnset 38, AGILITY
	learnset 45, DRAGON_PULSE
	learnset 52, DRAGON_DANCE
	learnset 60, HYDRO_PUMP

	evos_attacks Gizamon
	evo_data EVOLVE_LEVEL_IF, 26, EVO_NEGLECTED, RAREMON
	evo_data EVOLVE_LEVEL_IF, 26, EVO_TEN_WINS * 4, SEADRAMON
	evo_data EVOLVE_LEVEL, 26, GESOMON
	learnset 1, WATER_GUN
	learnset 1, LEER
	learnset 5, SCRATCH
	learnset 9, AQUA_JET
	learnset 13, BITE
	learnset 17, RAPID_SPIN
	learnset 22, SLASH
	learnset 27, DIG
	learnset 32, AQUA_TAIL
	learnset 37, AGILITY
	learnset 43, CRUNCH

	evos_attacks Seaking
	learnset 1, POISON_JAB
	learnset 1, PECK
	learnset 1, LEER ; Tail Whip → similar move
	learnset 1, WATER_GUN ; Water Sport → RBY TM move
	learnset 5, SUPERSONIC
	learnset 8, HORN_ATTACK
	learnset 13, REVERSAL ; Flail → similar move
	learnset 16, WATER_PULSE
	learnset 21, HAZE ; Aqua Ring → egg move
	learnset 24, FURY_STRIKES ; Fury Attack → similar moves
	learnset 29, AGILITY
	learnset 32, WATERFALL
	learnset 40, BODY_SLAM ; Horn Drill → tutor move
	learnset 46, KNOCK_OFF ; Soak → tutor move
	learnset 54, MEGAHORN

	evos_attacks Staryu
	evo_data EVOLVE_ITEM, DIGIMENTAL_RELIABILITY, STARMIE
	learnset 1, TACKLE
	learnset 1, DEFENSE_CURL ; Harden → similar move
	learnset 4, WATER_GUN
	learnset 7, RAPID_SPIN
	learnset 10, RECOVER
	learnset 13, HYPNOSIS ; Psywave → new move
	learnset 16, SWIFT
	learnset 18, BUBBLE_BEAM
	learnset 22, AGILITY ; Camouflage → new move
	learnset 24, GYRO_BALL
	learnset 28, PAIN_SPLIT ; Brine → HGSS tutor move
	learnset 31, MINIMIZE
	learnset 35, REFLECT ; Reflect Type → new move
	learnset 37, POWER_GEM
	learnset 40, CONFUSE_RAY
	learnset 42, PSYCHIC_M
	learnset 46, LIGHT_SCREEN
	learnset 49, HYDRO_PUMP ; Cosmic Power → Hydro Pump

	evos_attacks Starmie
	learnset 1, HYDRO_PUMP
	learnset 1, WATER_GUN
	learnset 1, RAPID_SPIN
	learnset 1, RECOVER
	learnset 1, SWIFT
	learnset 40, CONFUSE_RAY
	learnset 60, TRI_ATTACK ; RBY TM move

	evos_attacks MrMimePlain
	learnset 1, BARRIER
	learnset 1, CONFUSION
	learnset 4, HYPNOSIS ; Copycat → egg move
	learnset 8, CALM_MIND ; Meditate → TM move
	learnset 11, FURY_STRIKES ; Double Slap → similar move
	learnset 13, PROTECT ; Mimic → event move
	learnset 15, METRONOME ; Psywave → RBY TM move
	learnset 18, ENCORE
	learnset 22, LIGHT_SCREEN
	learnset 22, REFLECT
	learnset 25, PSYBEAM
	learnset 29, SUBSTITUTE
	learnset 32, CONFUSE_RAY ; Recycle → egg move
	learnset 36, TRICK
	learnset 39, PSYCHIC_M
	learnset 43, FUTURE_SIGHT ; Role Play → egg move
	learnset 46, BATON_PASS
	learnset 50, SAFEGUARD

	evos_attacks Kuwagamon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_FRIENDLY, MKABUTRMON
	evo_data EVOLVE_LEVEL_IF, 40, EVO_NIGHT, CHERRYMON
	evo_data EVOLVE_LEVEL, 40, OKUWAMON
	learnset 1, GUST
	learnset 1, LEER
	learnset 6, BUG_BITE
	learnset 11, FOCUS_ENERGY
	learnset 16, WING_ATTACK
	learnset 21, SLASH
	learnset 26, X_SCISSOR
	learnset 32, AERIAL_ACE
	learnset 38, NIGHT_SLASH
	learnset 44, SWORDS_DANCE
	learnset 50, ACROBATICS
	learnset 57, MEGAHORN

	evos_attacks Jynx
	learnset 1, PETAL_DANCE ; event move
	learnset 1, TACKLE ; Pound → similar move
	learnset 1, LICK
	learnset 1, CONFUSION ; Floramon move
	learnset 1, SWEET_KISS ; Floramon move
	learnset 5, SING ; Lovely Kiss → Floramon move
	learnset 8, SCREECH ; Lovely Kiss → LGPE move
	learnset 11, ICY_WIND ; Powder Snow → TM move
	learnset 15, FURY_STRIKES ; Double Slap → similar move
	learnset 18, ICE_PUNCH
	learnset 21, METRONOME ; Heart Stamp → RBY TM move
	learnset 25, MEAN_LOOK
	learnset 28, DRAINING_KISS ; Fake Tears → Drain Kiss
	learnset 33, PSYBEAM ; Wake-Up Slap → new move
	learnset 39, AVALANCHE
	learnset 44, BODY_SLAM
	learnset 49, NASTY_PLOT ; Wring Out → egg move
	learnset 55, PERISH_SONG
	learnset 60, BLIZZARD

	evos_attacks Electabuzz
	evo_data EVOLVE_TRADE, ELECTIRIZER, ELECTIVIRE
	learnset 1, QUICK_ATTACK
	learnset 1, LEER
	learnset 5, THUNDERSHOCK
	learnset 8, LOW_KICK
	learnset 12, SWIFT
	learnset 15, BULK_UP ; Shock Wave → TM move
	learnset 19, THUNDER_WAVE
	learnset 22, KARATE_CHOP ; Electro Ball → egg move
	learnset 26, LIGHT_SCREEN
	learnset 29, THUNDERPUNCH
	learnset 36, SCREECH ; Discharge → Screech
	learnset 42, CROSS_CHOP ; Screech → new move
	learnset 49, THUNDERBOLT
	learnset 55, THUNDER

	evos_attacks Magmar
	evo_data EVOLVE_TRADE, MAGMARIZER, MAGMORTAR
	learnset 1, HAZE ; Smog → new move
	learnset 1, LEER
	learnset 5, EMBER
	learnset 8, SMOKESCREEN
	learnset 12, FEINT_ATTACK
	learnset 15, FIRE_SPIN
	learnset 19, LOW_KICK ; Clear Smog → HGSS tutor move
	learnset 22, FLAME_CHARGE ; Flame Burst → TM move
	learnset 26, CONFUSE_RAY
	learnset 29, FIRE_PUNCH
	learnset 36, SUNNY_DAY ; Lava Plume → Sunny Day
	learnset 42, FOCUS_BLAST ; Sunny Day → TM move
	learnset 49, FLAMETHROWER
	learnset 55, FIRE_BLAST

	evos_attacks Pinsir
	learnset 1, FURY_STRIKES ; Vice Grip → new move
	learnset 1, FOCUS_ENERGY
	learnset 4, WRAP ; Bind → similar move
	learnset 8, SEISMIC_TOSS
	learnset 12, DEFENSE_CURL ; Harden → similar move
	learnset 16, RAGE ; Revenge → RBY TM move
	learnset 20, ROCK_THROW ; Brick Break → event move
	learnset 26, ROCK_SMASH ; Vital Throw → TM move
	learnset 29, X_SCISSOR
	learnset 33, FEINT_ATTACK ; Submission → egg moves
	learnset 36, OUTRAGE ; Storm Throw → LGPE move
	learnset 40, SWORDS_DANCE
	learnset 43, THRASH
	learnset 47, CLOSE_COMBAT ; Superpower → similar move
	learnset 50, MEGAHORN ; Guillotine → new move

	evos_attacks TaurosPlain
	learnset 1, TACKLE
	learnset 3, LEER ; Tail Whip → similar move
	learnset 5, RAGE
	learnset 8, HORN_ATTACK
	learnset 11, SCARY_FACE
	learnset 15, PURSUIT
	learnset 19, REST
	learnset 24, QUICK_ATTACK ; Payback → event move
	learnset 29, FOCUS_ENERGY ; Work Up → LGPE move
	learnset 35, TAKE_DOWN
	learnset 41, ZEN_HEADBUTT
	learnset 48, SWAGGER
	learnset 55, THRASH
	learnset 63, DOUBLE_EDGE
	learnset 71, GIGA_IMPACT
	learnset 80, OUTRAGE ; HGSS tutor move

	evos_attacks TaurosPaldean
	learnset 1, TACKLE
	learnset 3, LEER ; Tail Whip → similar move
	learnset 5, RAGE
	learnset 8, HEADBUTT
	learnset 11, SCARY_FACE
	learnset 15, PURSUIT
	learnset 19, REST
	learnset 24, DOUBLE_KICK
	learnset 29, FOCUS_ENERGY ; Work Up → LGPE move
	learnset 35, TAKE_DOWN
	learnset 41, ZEN_HEADBUTT
	learnset 48, SWAGGER
	learnset 55, THRASH
	learnset 63, DOUBLE_EDGE
	learnset 71, CLOSE_COMBAT
	learnset 80, OUTRAGE ; HGSS tutor move

	evos_attacks TaurosPaldeanFire
	learnset 1, TACKLE
	learnset 3, LEER ; Tail Whip → similar move
	learnset 5, RAGE
	learnset 8, HEADBUTT
	learnset 11, SCARY_FACE
	learnset 15, FLAME_CHARGE
	learnset 19, REST
	learnset 24, DOUBLE_KICK
	learnset 29, FOCUS_ENERGY ; Work Up → LGPE move
	learnset 35, TAKE_DOWN
	learnset 41, ZEN_HEADBUTT
	learnset 48, SWAGGER
	learnset 55, THRASH
	learnset 63, FLARE_BLITZ
	learnset 71, CLOSE_COMBAT
	learnset 80, OUTRAGE ; HGSS tutor move

	evos_attacks TaurosPaldeanWater
	learnset 1, TACKLE
	learnset 3, LEER ; Tail Whip → similar move
	learnset 5, RAGE
	learnset 8, HEADBUTT
	learnset 11, SCARY_FACE
	learnset 15, AQUA_JET
	learnset 19, REST
	learnset 24, DOUBLE_KICK
	learnset 29, FOCUS_ENERGY ; Work Up → LGPE move
	learnset 35, TAKE_DOWN
	learnset 41, ZEN_HEADBUTT
	learnset 48, SWAGGER
	learnset 55, THRASH
	learnset 63, AQUA_TAIL ; Wave Crash → tutor move
	learnset 71, CLOSE_COMBAT
	learnset 80, OUTRAGE ; HGSS tutor move

	evos_attacks Swimmon
	evo_data EVOLVE_ITEM, DIGIMENTAL_RELIABILITY, SUBMARIMON
	evo_data EVOLVE_LEVEL, 28, COELAMON
	learnset 1, WATER_GUN
	learnset 1, SUPERSONIC
	learnset 5, AQUA_JET
	learnset 9, BUBBLE_BEAM
	learnset 13, AGILITY
	learnset 17, WATER_PULSE
	learnset 22, ICY_WIND
	learnset 27, AQUA_TAIL
	learnset 32, MINIMIZE
	learnset 37, SURF
	learnset 43, HYDRO_PUMP

	evos_attacks Gyarados
	learnset 1, WATERFALL ; HM move
	learnset 1, BITE ; evolution move
	learnset 1, THRASH
	learnset 1, DRAGON_RAGE
	learnset 1, WRAP ; Bind → similar move
	learnset 21, LEER
	learnset 24, GUST ; Twister → new move
	learnset 27, DRAGON_RAGE ; Ice Fang → Dragon Rage
	learnset 30, AQUA_TAIL
	learnset 33, SCARY_FACE
	learnset 36, DRAGONBREATH ; Dragon Rage → GSC TM move
	learnset 39, CRUNCH
	learnset 42, HYDRO_PUMP
	learnset 45, DRAGON_DANCE
	learnset 48, HURRICANE
	learnset 51, RAIN_DANCE
	learnset 54, HYPER_BEAM
	learnset 57, OUTRAGE ; HGSS tutor move

	evos_attacks Seadramon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_FRIENDLY, WHAMON
	evo_data EVOLVE_LEVEL_IF, 40, EVO_NIGHT, MRNKIMERAM
	evo_data EVOLVE_LEVEL, 40, MSEADRAMON
	learnset 1, WATER_GUN
	learnset 1, LEER
	learnset 6, DRAGON_RAGE
	learnset 11, WRAP
	learnset 16, ICY_WIND
	learnset 21, BUBBLE_BEAM
	learnset 26, DRAGONBREATH
	learnset 32, AQUA_TAIL
	learnset 38, ICE_BEAM
	learnset 44, DRAGON_PULSE
	learnset 50, DRAGON_DANCE
	learnset 57, HYDRO_PUMP

	evos_attacks Ditto
	learnset 1, TRANSFORM

	evos_attacks Eevee
	evo_data EVOLVE_ITEM, DIGIMENTAL_FRIENDSHIP, JOLTEON
	evo_data EVOLVE_ITEM, DIGIMENTAL_RELIABILITY, VAPOREON
	evo_data EVOLVE_ITEM, DIGIMENTAL_COURAGE, FLAREON
	evo_data EVOLVE_ITEM, DIGIMENTAL_HOPE, ESPEON
	evo_data EVOLVE_ITEM, DIGIMENTAL_LOVE, UMBREON
	evo_data EVOLVE_ITEM, DIGIMENTAL_SINCERITY, LEAFEON
	evo_data EVOLVE_ITEM, DIGIMENTAL_MIRACLES, GLACEON
	evo_data EVOLVE_ITEM, DIGIMENTAL_LIGHT, SYLVEON
	evo_data EVOLVE_LOCATION, ILEX_FOREST, LEAFEON
	evo_data EVOLVE_LOCATION, ICE_PATH, GLACEON
	evo_data EVOLVE_HAPPINESS, TR_MORNDAY, ESPEON
	evo_data EVOLVE_HAPPINESS, TR_EVENITE, UMBREON
	learnset 1, GROWL
	learnset 1, TACKLE
	learnset 1, LEER ; Tail Whip → similar move
	learnset 5, MUD_SLAP ; Sand Attack → similar move
	learnset 9, DOUBLE_KICK ; Baby-Doll Eyes → LGPE move
	learnset 10, SWIFT
	learnset 13, QUICK_ATTACK
	learnset 17, BITE
	learnset 20, HEAL_BELL ; Refresh → HGSS tutor move
	learnset 23, THIEF ; Covet → TM move
	learnset 25, TAKE_DOWN
	learnset 29, CHARM
	learnset 33, BATON_PASS
	learnset 37, DOUBLE_EDGE
	learnset 41, GROWTH ; Last Resort → event move
	learnset 45, REVERSAL ; Trump Card → new move

	evos_attacks Vaporeon
	learnset 1, GROWL
	learnset 1, TACKLE
	learnset 1, LEER ; Tail Whip → similar move
	learnset 1, WATER_GUN ; evolution move
	learnset 5, MUD_SLAP ; Sand Attack → similar move
	learnset 9, DOUBLE_KICK ; Baby-Doll Eyes → LGPE move
	learnset 13, QUICK_ATTACK
	learnset 17, WATER_PULSE
	learnset 20, AURORA_BEAM
	learnset 25, RECOVER ; Aqua Ring → similar move
	learnset 29, BARRIER ; Acid Armor → similar move
	learnset 33, HAZE
	learnset 37, SCALD ; Muddy Water → TM move
	learnset 41, DOUBLE_EDGE ; Last Resort → tutor move
	learnset 45, HYDRO_PUMP

	evos_attacks Jolteon
	learnset 1, GROWL
	learnset 1, TACKLE
	learnset 1, LEER ; Tail Whip → similar move
	learnset 1, THUNDERSHOCK ; evolution move
	learnset 5, MUD_SLAP ; Sand Attack → similar move
	learnset 9, DOUBLE_KICK ; Baby-Doll Eyes → LGPE move
	learnset 13, QUICK_ATTACK
	learnset 17, SPARK ; Double Kick → new move
	learnset 20, LIGHT_SCREEN ; Thunder Fang → TM move
	learnset 25, PIN_MISSILE
	learnset 29, AGILITY
	learnset 33, THUNDER_WAVE
	learnset 37, THUNDERBOLT ; Discharge → TM move
	learnset 41, DOUBLE_EDGE ; Last Resort → tutor move
	learnset 45, THUNDER

	evos_attacks Flareon
	learnset 1, GROWL
	learnset 1, TACKLE
	learnset 1, LEER ; Tail Whip → similar move
	learnset 1, EMBER ; evolution move
	learnset 5, MUD_SLAP ; Sand Attack → similar move
	learnset 9, DOUBLE_KICK ; Baby-Doll Eyes → LGPE move
	learnset 13, QUICK_ATTACK
	learnset 17, BITE
	learnset 20, FIRE_SPIN ; Fire Fang → Fire Spin
	learnset 25, FLAME_CHARGE ; Fire Spin → TM move
	learnset 29, SCARY_FACE
	learnset 33, SMOKESCREEN ; Smog → new move
	learnset 37, FLAMETHROWER ; Lava Plume → new move
	learnset 41, DOUBLE_EDGE ; Last Resort → tutor move
	learnset 45, FLARE_BLITZ

	evos_attacks Porymon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_TEN_WINS * 6, DATAMON
	evo_data EVOLVE_LEVEL, 40, WARPORYMON
	learnset 1, TACKLE
	learnset 1, CONVERSION
	learnset 6, SWIFT
	learnset 11, THUNDERSHOCK
	learnset 16, PSYBEAM
	learnset 21, SONIC_BOOM
	learnset 26, TRI_ATTACK
	learnset 32, RECOVER
	learnset 38, ICE_BEAM
	learnset 44, THUNDERBOLT
	learnset 50, FLASH_CANNON
	learnset 57, HYPER_BEAM

	evos_attacks Omanyte
	evo_data EVOLVE_LEVEL, 40, OMASTAR
	learnset 1, WRAP ; Constrict → similar move
	learnset 1, DEFENSE_CURL ; Withdraw → similar move
	learnset 7, BITE
	learnset 10, WATER_GUN
	learnset 16, ROCK_THROW ; Rollout → event move
	learnset 19, LEER
	learnset 25, ROLLOUT ; Mud Shot → Rollout
	learnset 28, BUBBLE_BEAM ; Brine → egg move
	learnset 34, PROTECT
	learnset 37, ANCIENTPOWER
	learnset 43, AURORA_BEAM ; Tickle → egg move
	learnset 46, ROCK_BLAST
	learnset 52, SHELL_SMASH
	learnset 55, HYDRO_PUMP
	learnset 61, POWER_GEM ; new move

	evos_attacks Omastar
	learnset 1, WRAP ; Constrict → similar move
	learnset 1, DEFENSE_CURL ; Withdraw → similar move
	learnset 1, ICICLE_SPEAR ; Spike Cannon → new move ; evolution move
	learnset 7, BITE
	learnset 10, WATER_GUN
	learnset 16, ROCK_THROW ; Rollout → event move
	learnset 19, LEER
	learnset 25, ROLLOUT ; Mud Shot → Rollout
	learnset 28, BUBBLE_BEAM ; Brine → egg move
	learnset 34, PROTECT
	learnset 37, ANCIENTPOWER
	learnset 48, SPIKES ; Tickle → new move
	learnset 56, ROCK_BLAST
	learnset 67, SHELL_SMASH
	learnset 75, HYDRO_PUMP
	learnset 86, POWER_GEM ; new move

	evos_attacks Kabuto
	evo_data EVOLVE_LEVEL, 40, KABUTOPS
	learnset 1, SCRATCH
	learnset 1, DEFENSE_CURL ; Harden → similar move
	learnset 6, ABSORB
	learnset 11, MUD_SLAP ; Leer → GSC TM move
	learnset 16, ROCK_THROW ; Mud Shot → Rock Throw (event move)
	learnset 21, LEER ; Sand Attack → Leer
	learnset 26, ENDURE
	learnset 31, AQUA_JET
	learnset 36, MEGA_DRAIN
	learnset 41, SCREECH ; Metal Sound → similar move
	learnset 46, ANCIENTPOWER
	learnset 51, GIGA_DRAIN ; Wring Out → TM move
	learnset 56, IRON_HEAD ; new move
	learnset 61, SHELL_SMASH ; new move

	evos_attacks Kabutops
	learnset 1, SLASH ; evolution move
	learnset 1, LOW_KICK ; HGSS tutor move
	learnset 1, SCRATCH
	learnset 1, DEFENSE_CURL ; Harden → similar move
	learnset 6, ABSORB
	learnset 11, MUD_SLAP ; Leer → GSC TM move
	learnset 16, ROCK_THROW ; Mud Shot → Rock Throw (event move)
	learnset 21, LEER ; Sand Attack → Leer
	learnset 26, ENDURE
	learnset 31, AQUA_JET
	learnset 36, MEGA_DRAIN
	learnset 45, SCREECH ; Metal Sound → similar move
	learnset 54, ANCIENTPOWER
	learnset 63, LEECH_LIFE ; Wring Out → LGPE move
	learnset 72, NIGHT_SLASH
	learnset 81, SHELL_SMASH ; new move

	evos_attacks Aerodactyl
	learnset 1, DRAGON_RAGE ; RBY TM move
	learnset 1, DRAGONBREATH ; GSC TM move
	learnset 1, WING_ATTACK
	learnset 1, SUPERSONIC
	learnset 1, BITE
	learnset 1, SCARY_FACE
	learnset 9, ROAR
	learnset 13, ROCK_THROW ; LGPE move
	learnset 17, AGILITY
	learnset 25, ANCIENTPOWER
	learnset 33, CRUNCH
	learnset 41, TAKE_DOWN
	learnset 49, BRAVE_BIRD ; Sky Drop → new move
	learnset 57, IRON_HEAD
	learnset 65, HYPER_BEAM
	learnset 73, ROCK_SLIDE
	learnset 81, GIGA_IMPACT

	evos_attacks Snorlax
	learnset 1, TACKLE
	learnset 4, DEFENSE_CURL
	learnset 9, AMNESIA
	learnset 12, LICK
	learnset 17, RAGE ; Chip Away → RBY TM move
	learnset 20, TAKE_DOWN ; Yawn → RBY TM move
	learnset 25, BODY_SLAM
	learnset 28, REST
	learnset 33, SLEEP_TALK
	learnset 36, ROLLOUT
	learnset 41, OUTRAGE ; Block → HGSS tutor move
	learnset 44, BELLY_DRUM
	learnset 49, CRUNCH
	learnset 50, CLOSE_COMBAT ; Heavy Slam → new move
	learnset 57, GIGA_IMPACT

	evos_attacks MileniumonPlain
	evo_data EVOLVE_FAINTED, 60, MMILENIUMN
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, NIGHT_SHADE
	learnset 11, METAL_CLAW
	learnset 16, BITE
	learnset 21, DRAGONBREATH
	learnset 26, DARK_PULSE
	learnset 32, DRAGON_CLAW
	learnset 38, FLASH_CANNON
	learnset 44, CRUNCH
	learnset 50, RECOVER
	learnset 57, OBLIVION

	evos_attacks MileniumonGalarian
	learnset 1, GUST
	learnset 1, CONFUSION
	learnset 1, LEER ; LGPE move
	learnset 8, SAFEGUARD ; Psycho Shift → new move
	learnset 15, HYPNOSIS
	learnset 22, EXTRASENSORY ; Mind Reader → event move
	learnset 29, ANCIENTPOWER
	learnset 36, AGILITY
	learnset 43, PSYCHIC_M ; Freezing Glare → TM move
	learnset 50, AIR_SLASH ; Reflect → new move
	learnset 57, DREAM_EATER
	learnset 64, REFLECT ; Tailwind → Reflect
	learnset 71, FUTURE_SIGHT
	learnset 78, BRAVE_BIRD ; Sheer Cold → TR move
	learnset 85, RECOVER
	learnset 92, HURRICANE
	learnset 99, AEROBLAST ; new move

	evos_attacks MmileniumnPlain
	evo_data EVOLVE_LEVEL, 65, ZMILENIUMN
	learnset 1, CONFUSION
	learnset 1, NIGHT_SHADE
	learnset 6, ASTONISH
	learnset 11, DRAGON_RAGE
	learnset 16, CONFUSE_RAY
	learnset 21, PSYBEAM
	learnset 26, SHADOW_BALL
	learnset 32, POWER_GEM
	learnset 38, BARRIER
	learnset 44, DARK_PULSE
	learnset 50, PSYCHIC_M
	learnset 57, OBLIVION

	evos_attacks MmileniumnGalarian
	learnset 1, PECK
	learnset 1, LOW_KICK ; Rock Smash → TR move
	learnset 1, LEER ; LGPE move
	learnset 8, FOCUS_ENERGY
	learnset 15, PROTECT ; Detect → similar move
	learnset 22, COUNTER ; Pluck → Counter
	learnset 29, ANCIENTPOWER
	learnset 36, AGILITY ; Charge → Agility
	learnset 43, ROCK_SMASH ; Agility → Rock Smash/Brick Break
	learnset 50, DRILL_PECK ; Discharge → Drill Peck
	learnset 57, BULK_UP
	learnset 64, LIGHT_SCREEN
	learnset 71, CLOSE_COMBAT
	learnset 78, BRAVE_BIRD ; Counter → TR move
	learnset 85, HI_JUMP_KICK ; Quick Guard → new move
	learnset 92, HURRICANE
	learnset 99, REVERSAL

	evos_attacks ZmileniumnPlain
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, DRAGON_RAGE
	learnset 11, NIGHT_SHADE
	learnset 16, BITE
	learnset 21, DRAGONBREATH
	learnset 26, DARK_PULSE
	learnset 32, DRAGON_PULSE
	learnset 38, RECOVER
	learnset 44, FLASH_CANNON
	learnset 50, OUTRAGE
	learnset 57, OBLIVION

	evos_attacks ZmileniumnGalarian
	learnset 1, GUST
	learnset 1, PURSUIT ; Payback → new move
	learnset 1, LEER
	learnset 8, FEINT_ATTACK ; new move
	learnset 15, SAFEGUARD
	learnset 22, WING_ATTACK
	learnset 29, ANCIENTPOWER
	learnset 36, AGILITY ; Flamethrower → Agility
	learnset 43, SUCKER_PUNCH
	learnset 50, AIR_SLASH
	learnset 57, NASTY_PLOT ; After You → Nasty Plot
	learnset 64, DARK_PULSE ; Fiery Wrath → similar move
	learnset 71, HEX ; Nasty Plot → TR move
	learnset 78, BRAVE_BIRD ; Sky Attack → new move
	learnset 85, PAIN_SPLIT ; Memento → new move
	learnset 92, HURRICANE
	learnset 99, NIGHT_SLASH ; new move

	evos_attacks Dratini
	evo_data EVOLVE_LEVEL, 30, DRAGONAIR
	learnset 1, WRAP
	learnset 1, LEER
	learnset 5, THUNDER_WAVE
	learnset 11, AQUA_JET ; Twister → egg move
	learnset 15, DRAGON_RAGE
	learnset 21, HEADBUTT ; Slam → tutor move
	learnset 25, AGILITY
	learnset 31, DRAGONBREATH ; Dragon Tail → GSC TM move
	learnset 35, AQUA_TAIL
	learnset 41, BARRIER ; Dragon Rush → event move
	learnset 45, SAFEGUARD
	learnset 51, DRAGON_DANCE
	learnset 55, OUTRAGE
	learnset 61, HYPER_BEAM

	evos_attacks Dragonair
	learnset 1, WRAP
	learnset 1, LEER
	learnset 5, THUNDER_WAVE
	learnset 11, AQUA_JET ; Twister → egg move
	learnset 15, DRAGON_RAGE
	learnset 21, HEADBUTT ; Slam → tutor move
	learnset 25, AGILITY
	learnset 33, DRAGONBREATH ; Dragon Tail → GSC TM move
	learnset 39, AQUA_TAIL
	learnset 47, BARRIER ; Dragon Rush → event move
	learnset 53, SAFEGUARD
	learnset 61, DRAGON_DANCE
	learnset 67, OUTRAGE
	learnset 75, HYPER_BEAM

	evos_attacks Kimeramon
	evo_data EVOLVE_LEVEL, 54, MCHNDRAMON
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, DRAGON_RAGE
	learnset 11, BITE
	learnset 16, FURY_STRIKES
	learnset 21, GUST
	learnset 26, DRAGON_CLAW
	learnset 32, SLASH
	learnset 38, X_SCISSOR
	learnset 44, CRUNCH
	learnset 50, OBLIVION
	learnset 57, OUTRAGE

	evos_attacks Mewtwo
	learnset 1, TELEPORT ; Psywave → RBY TM move
	learnset 1, AGILITY ; Sw/Sh move
	learnset 1, FOCUS_ENERGY ; Laser Focus → similar move
	learnset 1, CONFUSION
	learnset 1, DISABLE
	learnset 10, SAFEGUARD
	learnset 19, SWIFT
	learnset 28, FUTURE_SIGHT
	learnset 37, BARRIER ; Psych Up → Barrier
	learnset 46, RECOVER
	learnset 55, PSYCHIC_M
	learnset 64, POWER_GEM ; Barrier → SV TM move
	learnset 73, AURA_SPHERE
	learnset 82, AMNESIA
	learnset 91, NASTY_PLOT ; Mist → Mew move
	learnset 100, PSYSTRIKE

	evos_attacks Mew
	learnset 1, SKETCH ; Reflect Type → new move
	learnset 1, TELEPORT ; event move
	learnset 1, TACKLE ; Pound → similar move
	learnset 1, TRANSFORM
	learnset 1, CONFUSION ; LGPE move
	learnset 10, HEADBUTT ; Mega Punch → TM move
	learnset 20, METRONOME
	learnset 30, PSYCHIC_M
	learnset 40, BARRIER
	learnset 50, ANCIENTPOWER
	learnset 60, BATON_PASS ; Amnesia → Baton Pass
	learnset 70, SAFEGUARD ; Me First → Mewtwo move
	learnset 80, AMNESIA ; Baton Pass → Amnesia
	learnset 90, NASTY_PLOT
	learnset 100, AURA_SPHERE

	evos_attacks Tanemon
	evo_data EVOLVE_LEVEL_IF, 16, EVO_NEGLECTED, MUSHROOMON
	evo_data EVOLVE_LEVEL_IF, 16, EVO_FRIENDLY, LALAMON
	evo_data EVOLVE_LEVEL_IF, 16, EVO_NIGHT, FLORAMON
	evo_data EVOLVE_LEVEL, 16, PALMON
	learnset 1, ABSORB
	learnset 1, GROWL
	learnset 5, TACKLE
	learnset 9, LEECH_SEED
	learnset 13, RAZOR_LEAF
	learnset 17, MEGA_DRAIN
	learnset 22, SLEEP_POWDER
	learnset 27, SEED_BOMB
	learnset 32, GIGA_DRAIN

	evos_attacks Palmon
	evo_data EVOLVE_ITEM, CREST_SINCERITY, ROSEMON
	evo_data EVOLVE_LEVEL_IF, 32, EVO_NEGLECTED, SUKEMON
	evo_data EVOLVE_LEVEL_IF, 32, EVO_FRIENDLY, KIWIMON
	evo_data EVOLVE_LEVEL_IF, 32, EVO_NIGHT, WOODMON
	evo_data EVOLVE_LEVEL, 32, TOGEMON
	learnset 1, ABSORB
	learnset 1, GROWL
	learnset 5, VINE_WHIP
	learnset 9, POISONPOWDER
	learnset 13, LEECH_SEED
	learnset 17, ACID
	learnset 22, RAZOR_LEAF
	learnset 27, SLEEP_POWDER
	learnset 32, GIGA_DRAIN
	learnset 37, SLUDGE_BOMB
	learnset 43, SOLAR_BEAM

	evos_attacks Togemon
	evo_data EVOLVE_ITEM, CREST_SINCERITY, ROSEMON
	evo_data EVOLVE_LEVEL_IF, 40, EVO_NIGHT, CHERRYMON
	evo_data EVOLVE_LEVEL, 40, LILYMON
	learnset 1, ABSORB
	learnset 1, LEER
	learnset 6, PIN_MISSILE
	learnset 11, KARATE_CHOP
	learnset 16, VINE_WHIP
	learnset 21, LEECH_SEED
	learnset 26, SEED_BOMB
	learnset 32, MACH_PUNCH
	learnset 38, POISON_JAB
	learnset 44, ROCK_SMASH
	learnset 50, SPIKES
	learnset 57, DYNAMICPUNCH

	evos_attacks Koromon
	evo_data EVOLVE_LEVEL_IF, 14, EVO_NEGLECTED, CHUUMON
	evo_data EVOLVE_LEVEL_IF, 14, EVO_FRIENDLY, GUILMON
	evo_data EVOLVE_LEVEL_IF, 14, EVO_TEN_WINS * 2, BETAMON
	evo_data EVOLVE_LEVEL_IF, 14, EVO_NIGHT, CANDLEMON
	evo_data EVOLVE_LEVEL, 14, AGUMON
	learnset 1, TACKLE
	learnset 1, GROWL
	learnset 5, EMBER
	learnset 9, BITE
	learnset 13, SMOKESCREEN
	learnset 17, FLAME_CHARGE
	learnset 22, HEADBUTT
	learnset 27, FIRE_PUNCH
	learnset 32, FLAMETHROWER

	evos_attacks Agumon
	evo_data EVOLVE_ITEM, CREST_COURAGE, WARGREYMON
	evo_data EVOLVE_LEVEL_IF, 28, EVO_NEGLECTED, NUMEMON
	evo_data EVOLVE_LEVEL_IF, 28, EVO_FRIENDLY, MERAMON
	evo_data EVOLVE_LEVEL_IF, 28, EVO_TEN_WINS * 4, TYRANNOMON
	evo_data EVOLVE_LEVEL, 28, GREYMON
	learnset 1, SCRATCH
	learnset 1, GROWL
	learnset 5, EMBER
	learnset 9, BITE
	learnset 13, SMOKESCREEN
	learnset 17, METAL_CLAW
	learnset 22, FLAME_CHARGE
	learnset 27, SLASH
	learnset 32, FIRE_PUNCH
	learnset 37, FLAMETHROWER
	learnset 43, DRAGON_CLAW
	learnset 49, FIRE_BLAST

	evos_attacks GreymonPlain
	evo_data EVOLVE_ITEM, CREST_COURAGE, WARGREYMON
	evo_data EVOLVE_LEVEL_IF, 40, EVO_NEGLECTED, SKLGREYMON
	evo_data EVOLVE_LEVEL_IF, 40, EVO_TEN_WINS * 6, MEGADRAMON
	evo_data EVOLVE_LEVEL, 40, MTLGREYMON
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, EMBER
	learnset 11, BITE
	learnset 16, HORN_ATTACK
	learnset 21, FLAME_CHARGE
	learnset 26, FIRE_PUNCH
	learnset 32, SLASH
	learnset 38, FLAMETHROWER
	learnset 44, CRUNCH
	learnset 50, DRAGON_CLAW
	learnset 57, FLARE_BLITZ

	evos_attacks GreymonHisuian
	learnset 1, SHADOW_CLAW ; evolution move
	learnset 1, ASTONISH ; new move
	learnset 1, TACKLE
	learnset 1, LEER
	learnset 6, SMOKESCREEN
	learnset 10, EMBER
	learnset 13, QUICK_ATTACK
	learnset 20, DEFENSE_CURL ; Flame Wheel → Defense Curl
	learnset 24, FLAME_CHARGE ; Defense Curl → Flame Charge
	learnset 31, SWIFT
	learnset 35, HEX
	learnset 43, WILL_O_WISP ; Lava Plume → TM move
	learnset 48, FLAMETHROWER
	learnset 56, SHADOW_BALL
	learnset 61, ROLLOUT
	learnset 69, DOUBLE_EDGE
	learnset 74, DARK_PULSE ; Infernal Parade → new move
	learnset 81, FLARE_BLITZ ; Eruption → egg move

	evos_attacks Bukamon
	evo_data EVOLVE_LEVEL_IF, 18, EVO_NEGLECTED, GIZAMON
	evo_data EVOLVE_LEVEL_IF, 18, EVO_FRIENDLY | EVO_NIGHT, SWIMMON
	evo_data EVOLVE_LEVEL_IF, 18, EVO_FRIENDLY | EVO_TEN_WINS * 2, CORALMON
	evo_data EVOLVE_LEVEL_IF, 18, EVO_FRIENDLY, BETAMON
	evo_data EVOLVE_LEVEL_IF, 18, EVO_TEN_WINS * 2, CRABMON
	evo_data EVOLVE_LEVEL_IF, 18, EVO_NIGHT, OTAMAMON
	evo_data EVOLVE_LEVEL, 18, GOMAMON
	learnset 1, WATER_GUN
	learnset 1, GROWL
	learnset 5, TACKLE
	learnset 9, AQUA_JET
	learnset 13, SUPERSONIC
	learnset 17, BUBBLE_BEAM
	learnset 22, HEADBUTT
	learnset 27, RAIN_DANCE
	learnset 32, WATERFALL

	evos_attacks Gomamon
	evo_data EVOLVE_ITEM, CREST_RELIABILITY, VIKEMON
	evo_data EVOLVE_LEVEL_IF, 30, EVO_NEGLECTED, NUMEMON
	evo_data EVOLVE_LEVEL_IF, 30, EVO_FRIENDLY, COELAMON
	evo_data EVOLVE_LEVEL_IF, 30, EVO_TEN_WINS * 4, SHELLMON
	evo_data EVOLVE_LEVEL, 30, IKKAKUMON
	learnset 1, WATER_GUN
	learnset 1, GROWL
	learnset 5, SCRATCH
	learnset 9, AQUA_JET
	learnset 13, ICY_WIND
	learnset 17, BUBBLE_BEAM
	learnset 22, HEADBUTT
	learnset 27, AQUA_TAIL
	learnset 32, BODY_SLAM
	learnset 37, ICE_BEAM
	learnset 43, SURF
	learnset 49, HYDRO_PUMP

	evos_attacks Ikkakumon
	evo_data EVOLVE_ITEM, CREST_RELIABILITY, VIKEMON
	evo_data EVOLVE_LEVEL_IF, 40, EVO_FRIENDLY, WHAMON
	evo_data EVOLVE_LEVEL, 40, ZUDOMON
	learnset 1, WATER_GUN
	learnset 1, LEER
	learnset 6, ICE_SHARD
	learnset 11, HORN_ATTACK
	learnset 16, AQUA_JET
	learnset 21, ICY_WIND
	learnset 26, AQUA_TAIL
	learnset 32, BODY_SLAM
	learnset 38, ICE_BEAM
	learnset 44, ROCK_SMASH
	learnset 50, SURF
	learnset 57, MEGAHORN

	evos_attacks Tsunomon
	evo_data EVOLVE_LEVEL_IF, 14, EVO_NEGLECTED, GOBLIMON
	evo_data EVOLVE_LEVEL_IF, 14, EVO_FRIENDLY, ELECMON
	evo_data EVOLVE_LEVEL, 14, GABUMON
	learnset 1, TACKLE
	learnset 1, LEER
	learnset 5, HORN_ATTACK
	learnset 9, BITE
	learnset 13, ICE_SHARD
	learnset 17, FOCUS_ENERGY
	learnset 22, TAKE_DOWN
	learnset 27, ICY_WIND
	learnset 32, DOUBLE_EDGE

	evos_attacks Salamon
	evo_data EVOLVE_ITEM, CREST_LIGHT, OPHANIMON
	evo_data EVOLVE_ITEM, DIGIMENTAL_LIGHT, NEFERTIMON
	evo_data EVOLVE_LEVEL_IF, 26, EVO_FRIENDLY, ANGEMON
	evo_data EVOLVE_LEVEL, 26, GATOMON
	learnset 1, TACKLE
	learnset 1, CHARM
	learnset 5, SWIFT
	learnset 9, BITE
	learnset 13, SWEET_KISS
	learnset 17, QUICK_ATTACK
	learnset 22, DISARM_VOICE
	learnset 27, SLASH
	learnset 32, HYPER_VOICE
	learnset 37, BATON_PASS
	learnset 43, MOONBLAST

	evos_attacks Poromon
	evo_data EVOLVE_LEVEL_IF, 14, EVO_FRIENDLY, BIYOMON
	evo_data EVOLVE_LEVEL, 14, HAWKMON
	learnset 1, PECK
	learnset 1, GROWL
	learnset 5, GUST
	learnset 9, AGILITY
	learnset 13, AERIAL_ACE
	learnset 17, SWIFT
	learnset 22, AIR_SLASH
	learnset 27, ROOST
	learnset 32, DRILL_PECK

	evos_attacks Hawkmon
	evo_data EVOLVE_ITEM, DIGIMENTAL_LOVE, HALSEMON
	evo_data EVOLVE_ITEM, DIGIMENTAL_SINCERITY, SHURIMON
	evo_data EVOLVE_LEVEL, 26, AQUILAMON
	learnset 1, PECK
	learnset 1, FOCUS_ENERGY
	learnset 5, KARATE_CHOP
	learnset 9, GUST
	learnset 13, LOW_KICK
	learnset 17, AERIAL_ACE
	learnset 22, DOUBLE_KICK
	learnset 27, AIR_SLASH
	learnset 32, ROCK_SMASH
	learnset 37, CLOSE_COMBAT
	learnset 43, BRAVE_BIRD

	evos_attacks Gummymon
	evo_data EVOLVE_LEVEL_IF, 16, EVO_NIGHT, RENAMON
	evo_data EVOLVE_LEVEL, 16, TERRIERMON
	learnset 1, TACKLE
	learnset 1, CHARM
	learnset 5, HEADBUTT
	learnset 9, GUST
	learnset 13, SWIFT
	learnset 17, ENCORE
	learnset 22, BODY_SLAM
	learnset 27, AIR_SLASH
	learnset 32, HYPER_VOICE

	evos_attacks Terriermon
	evo_data EVOLVE_ITEM, DIGIMENTAL_FATE, RAPIDMON_A
	evo_data EVOLVE_LEVEL_IF, 28, EVO_FRIENDLY, ENDIGOMON
	evo_data EVOLVE_LEVEL, 28, GARGOMON
	learnset 1, TACKLE
	learnset 1, CHARM
	learnset 5, GUST
	learnset 9, QUICK_ATTACK
	learnset 13, DOUBLE_KICK
	learnset 17, SWIFT
	learnset 22, RAPID_SPIN
	learnset 27, HEADBUTT
	learnset 32, AIR_SLASH
	learnset 37, BODY_SLAM
	learnset 43, HYPER_VOICE
	learnset 49, HURRICANE

	evos_attacks Kokomon
	evo_data EVOLVE_LEVEL_IF, 16, EVO_NEGLECTED, DMIDEVIMON
	evo_data EVOLVE_LEVEL, 16, LOPMON
	learnset 1, TACKLE
	learnset 1, CHARM
	learnset 5, ASTONISH
	learnset 9, ICY_WIND
	learnset 13, SWIFT
	learnset 17, BITE
	learnset 22, CONFUSE_RAY
	learnset 27, BODY_SLAM
	learnset 32, CRUNCH

	evos_attacks Lopmon
	evo_data EVOLVE_LEVEL_IF, 28, EVO_FRIENDLY, GARGOMON
	evo_data EVOLVE_LEVEL_IF, 28, EVO_NIGHT, WIZARDMON
	evo_data EVOLVE_LEVEL, 28, ENDIGOMON
	learnset 1, TACKLE
	learnset 1, CHARM
	learnset 5, ASTONISH
	learnset 9, ICY_WIND
	learnset 13, SWIFT
	learnset 17, PURSUIT
	learnset 22, CONFUSE_RAY
	learnset 27, FEINT_ATTACK
	learnset 32, ICE_BEAM
	learnset 37, BODY_SLAM
	learnset 43, CRUNCH

	evos_attacks Devimon
	evo_data EVOLVE_LEVEL_IF, 42, EVO_NEGLECTED, PHANTOMON
	evo_data EVOLVE_LEVEL_IF, 42, EVO_FRIENDLY, LADYDVIMON
	evo_data EVOLVE_LEVEL, 42, MYOTISMON
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, PURSUIT
	learnset 11, GUST
	learnset 16, HYPNOSIS
	learnset 21, FEINT_ATTACK
	learnset 26, NIGHT_SLASH
	learnset 32, GLARE
	learnset 38, GIGA_DRAIN
	learnset 44, SUCKER_PUNCH
	learnset 50, DARK_PULSE
	learnset 57, NASTY_PLOT
	learnset 64, CRUNCH

	evos_attacks Endigomon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_FRIENDLY, RAPIDMON
	evo_data EVOLVE_LEVEL, 40, ANTYLAMON
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, PURSUIT
	learnset 11, BITE
	learnset 16, SCARY_FACE
	learnset 21, ICE_SHARD
	learnset 26, NIGHT_SLASH
	learnset 32, ROCK_SMASH
	learnset 38, SUCKER_PUNCH
	learnset 44, BODY_SLAM
	learnset 50, CRUNCH
	learnset 57, CLOSE_COMBAT

	evos_attacks Zudomon
	evo_data EVOLVE_ITEM, CREST_RELIABILITY, VIKEMON
	evo_data EVOLVE_LEVEL_IF, 54, EVO_FRIENDLY, PLESIOMON
	evo_data EVOLVE_LEVEL, 54, VIKEMON
	learnset 1, WATER_GUN
	learnset 1, LEER
	learnset 6, THUNDERSHOCK
	learnset 11, HORN_ATTACK
	learnset 16, AQUA_JET
	learnset 21, ICY_WIND
	learnset 26, THUNDERPUNCH
	learnset 32, AQUA_TAIL
	learnset 38, BODY_SLAM
	learnset 44, ICE_BEAM
	learnset 50, WILD_CHARGE
	learnset 57, WATERFALL

	evos_attacks Mtlgreymon
	evo_data EVOLVE_ITEM, CREST_COURAGE, WARGREYMON
	evo_data EVOLVE_LEVEL_IF, 54, EVO_NEGLECTED, MCHNDRAMON
	evo_data EVOLVE_LEVEL, 54, WARGREYMON
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, EMBER
	learnset 11, METAL_CLAW
	learnset 16, BITE
	learnset 21, FLAME_CHARGE
	learnset 26, FLASH_CANNON
	learnset 32, FIRE_PUNCH
	learnset 38, SLASH
	learnset 44, FLAMETHROWER
	learnset 50, IRON_HEAD
	learnset 57, FIRE_BLAST

	evos_attacks Gargomon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_FRIENDLY, ANTYLAMON
	evo_data EVOLVE_LEVEL, 40, RAPIDMON
	learnset 1, TACKLE
	learnset 1, LEER
	learnset 6, PIN_MISSILE
	learnset 11, QUICK_ATTACK
	learnset 16, SWIFT
	learnset 21, DOUBLE_KICK
	learnset 26, SLASH
	learnset 32, DIZZY_PUNCH
	learnset 38, BULLET_PUNCH
	learnset 44, FOCUS_ENERGY
	learnset 50, BODY_SLAM
	learnset 57, HYPER_VOICE
	learnset 64, THRASH

	evos_attacks Lilymon
	evo_data EVOLVE_ITEM, CREST_SINCERITY, ROSEMON
	evo_data EVOLVE_LEVEL_IF, 54, EVO_FRIENDLY, SAKUYAMON
	evo_data EVOLVE_LEVEL, 54, ROSEMON
	learnset 1, ABSORB
	learnset 1, SWEET_KISS
	learnset 6, GUST
	learnset 11, GROWTH
	learnset 16, RAZOR_LEAF
	learnset 21, MEGA_DRAIN
	learnset 26, PETAL_DANCE
	learnset 32, AIR_SLASH
	learnset 38, DAZZLINGLEAM
	learnset 44, ENERGY_BALL
	learnset 50, RECOVER
	learnset 57, SOLAR_BEAM

	evos_attacks Demiveemon
	evo_data EVOLVE_LEVEL_IF, 12, EVO_FRIENDLY, ARMDILOMON
	evo_data EVOLVE_LEVEL_IF, 12, EVO_TEN_WINS * 2, GUILMON
	evo_data EVOLVE_LEVEL, 12, VEEMON
	learnset 1, DRAGON_RAGE
	learnset 1, CHARM
	learnset 5, TACKLE
	learnset 9, DRAGONBREATH
	learnset 13, HEADBUTT
	learnset 17, FOCUS_ENERGY
	learnset 22, DRAGON_CLAW
	learnset 27, TAKE_DOWN
	learnset 32, DRAGON_DANCE

	evos_attacks Veemon
	evo_data EVOLVE_ITEM, DIGIMENTAL_COURAGE, FLAMEDRMON
	evo_data EVOLVE_ITEM, DIGIMENTAL_FRIENDSHIP, RAIDRAMON
	evo_data EVOLVE_ITEM, DIGIMENTAL_MIRACLES, MAGNAMON
	evo_data EVOLVE_STAT, 30, ATK_GT_DEF, EXVEEMON
	evo_data EVOLVE_STAT, 30, ATK_LT_DEF, VEEDRAMON
	evo_data EVOLVE_STAT, 30, ATK_EQ_DEF, VEEDRAMON
	learnset 1, TACKLE
	learnset 1, LEER
	learnset 5, DRAGON_RAGE
	learnset 9, HEADBUTT
	learnset 13, DRAGONBREATH
	learnset 17, FOCUS_ENERGY
	learnset 22, FIRE_PUNCH
	learnset 27, ROCK_SMASH
	learnset 32, DRAGON_CLAW
	learnset 37, DRAGON_DANCE
	learnset 43, OUTRAGE

	evos_attacks Veedramon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_TEN_WINS * 6, CYBRDRAMON
	evo_data EVOLVE_LEVEL, 40, AEROVDRMON
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, DRAGON_RAGE
	learnset 11, BITE
	learnset 16, DRAGONBREATH
	learnset 21, FOCUS_ENERGY
	learnset 26, DRAGON_CLAW
	learnset 32, SLASH
	learnset 38, ROCK_SMASH
	learnset 44, DRAGON_PULSE
	learnset 50, DRAGON_DANCE
	learnset 57, OUTRAGE

	evos_attacks Exveemon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_FRIENDLY, MGNANGEMON
	evo_data EVOLVE_LEVEL, 40, AEROVDRMON
	learnset 1, TACKLE
	learnset 1, LEER
	learnset 6, DRAGON_RAGE
	learnset 11, HEADBUTT
	learnset 16, DRAGONBREATH
	learnset 21, FOCUS_ENERGY
	learnset 26, DRAGON_CLAW
	learnset 32, WING_ATTACK
	learnset 38, ROCK_SMASH
	learnset 44, DRAGON_PULSE
	learnset 50, DRAGON_DANCE
	learnset 57, OUTRAGE

	evos_attacks Flamedrmon
	evo_data EVOLVE_LEVEL, 40, AEROVDRMON
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, EMBER
	learnset 11, DRAGON_RAGE
	learnset 16, FLAME_CHARGE
	learnset 21, DOUBLE_KICK
	learnset 26, FIRE_PUNCH
	learnset 32, DRAGON_CLAW
	learnset 38, ROCK_SMASH
	learnset 44, FLAMETHROWER
	learnset 50, DRAGON_DANCE
	learnset 57, FLARE_BLITZ

	evos_attacks Raidramon
	evo_data EVOLVE_LEVEL, 40, CYBRDRAMON
	learnset 1, THUNDERSHOCK
	learnset 1, LEER
	learnset 6, DRAGON_RAGE
	learnset 11, QUICK_ATTACK
	learnset 16, SPARK
	learnset 21, BITE
	learnset 26, THUNDERBOLT
	learnset 32, DRAGON_CLAW
	learnset 38, AGILITY
	learnset 44, WILD_CHARGE
	learnset 50, DRAGON_DANCE
	learnset 57, OUTRAGE

	evos_attacks Paildramon
	evo_data EVOLVE_LEVEL_IF, 52, EVO_FRIENDLY, UVEEDRAMON
	evo_data EVOLVE_LEVEL, 52, IMPDRMONDM
	learnset 1, POISON_STING
	learnset 1, LEER
	learnset 6, DRAGON_RAGE
	learnset 11, BUG_BITE
	learnset 16, DRAGONBREATH
	learnset 21, U_TURN
	learnset 26, DRAGON_CLAW
	learnset 32, THUNDERBOLT
	learnset 38, X_SCISSOR
	learnset 44, DRAGON_PULSE
	learnset 50, DRAGON_DANCE
	learnset 57, OUTRAGE

	evos_attacks Dinobeemon
	evo_data EVOLVE_LEVEL_IF, 52, EVO_FRIENDLY, IMPDRMONDM
	evo_data EVOLVE_LEVEL, 52, GKUWAGAMON
	learnset 1, POISON_STING
	learnset 1, DRAGON_RAGE
	learnset 6, BUG_BITE
	learnset 11, AGILITY
	learnset 16, DRAGONBREATH
	learnset 21, U_TURN
	learnset 26, X_SCISSOR
	learnset 32, DRAGON_CLAW
	learnset 38, POISON_JAB
	learnset 44, SWORDS_DANCE
	learnset 50, BUG_BUZZ
	learnset 57, OUTRAGE

	evos_attacks Impdrmondm
	evo_data EVOLVE_LEVEL, 60, IMPDRMONFM
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, DRAGON_RAGE
	learnset 11, METAL_CLAW
	learnset 16, DRAGONBREATH
	learnset 21, GUST
	learnset 26, DRAGON_CLAW
	learnset 32, FLASH_CANNON
	learnset 38, CRUNCH
	learnset 44, DRAGON_PULSE
	learnset 50, DRAGON_DANCE
	learnset 57, OUTRAGE
	learnset 64, HYPER_BEAM

	evos_attacks Impdrmonfm
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, DRAGON_RAGE
	learnset 11, KARATE_CHOP
	learnset 16, DRAGONBREATH
	learnset 21, FOCUS_ENERGY
	learnset 26, DRAGON_CLAW
	learnset 32, ROCK_SMASH
	learnset 38, FLASH_CANNON
	learnset 44, DRAGON_PULSE
	learnset 50, BULK_UP
	learnset 57, CLOSE_COMBAT
	learnset 64, OUTRAGE

	evos_attacks Magnamon
	learnset 1, TACKLE
	learnset 1, LEER
	learnset 6, DRAGON_RAGE
	learnset 11, METAL_CLAW
	learnset 16, DRAGONBREATH
	learnset 21, DEFENSE_CURL
	learnset 26, FLASH_CANNON
	learnset 32, DRAGON_CLAW
	learnset 38, RECOVER
	learnset 44, IRON_HEAD
	learnset 50, DRAGON_PULSE
	learnset 57, EXTREMESPEED

	evos_attacks Aerovdrmon
	evo_data EVOLVE_LEVEL_IF, 54, EVO_FRIENDLY, PHOENIXMON
	evo_data EVOLVE_LEVEL, 54, UVEEDRAMON
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, DRAGON_RAGE
	learnset 11, GUST
	learnset 16, DRAGONBREATH
	learnset 21, WING_ATTACK
	learnset 26, DRAGON_CLAW
	learnset 32, AIR_SLASH
	learnset 38, AGILITY
	learnset 44, DRAGON_PULSE
	learnset 50, DRAGON_DANCE
	learnset 57, HURRICANE

	evos_attacks Yokomon
	evo_data EVOLVE_LEVEL_IF, 14, EVO_NEGLECTED, MUSHROOMON
	evo_data EVOLVE_LEVEL_IF, 14, EVO_NIGHT, FLORAMON
	evo_data EVOLVE_LEVEL, 14, BIYOMON
	learnset 1, ABSORB
	learnset 1, SING
	learnset 5, GROWTH
	learnset 9, RAZOR_LEAF
	learnset 13, SWEET_KISS
	learnset 17, MEGA_DRAIN
	learnset 22, PETAL_DANCE
	learnset 27, RECOVER
	learnset 32, ENERGY_BALL

	evos_attacks Biyomon
	evo_data EVOLVE_ITEM, CREST_LOVE, PHOENIXMON
	evo_data EVOLVE_LEVEL_IF, 26, EVO_FRIENDLY, AQUILAMON
	evo_data EVOLVE_LEVEL_IF, 26, EVO_NIGHT, KIWIMON
	evo_data EVOLVE_LEVEL, 26, BIRDRAMON
	learnset 1, PECK
	learnset 1, GROWL
	learnset 5, EMBER
	learnset 9, GUST
	learnset 13, AGILITY
	learnset 17, WING_ATTACK
	learnset 22, FIRE_SPIN
	learnset 27, AIR_SLASH
	learnset 32, ROOST
	learnset 37, FLAMETHROWER
	learnset 43, HURRICANE

	evos_attacks Birdramon
	evo_data EVOLVE_ITEM, CREST_LOVE, PHOENIXMON
	evo_data EVOLVE_LEVEL_IF, 40, EVO_FRIENDLY, PARROTMON
	evo_data EVOLVE_LEVEL_IF, 40, EVO_TEN_WINS * 6, AEROVDRMON
	evo_data EVOLVE_LEVEL, 40, GARUDAMON
	learnset 1, PECK
	learnset 1, GROWL
	learnset 6, EMBER
	learnset 11, GUST
	learnset 16, FIRE_SPIN
	learnset 21, WING_ATTACK
	learnset 26, FLAMETHROWER
	learnset 32, AIR_SLASH
	learnset 38, ROOST
	learnset 44, SUNNY_DAY
	learnset 50, HURRICANE
	learnset 57, FIRE_BLAST

	evos_attacks Garudamon
	evo_data EVOLVE_ITEM, CREST_LOVE, PHOENIXMON
	evo_data EVOLVE_LEVEL_IF, 54, EVO_FRIENDLY, VALKYRIMON
	evo_data EVOLVE_LEVEL, 54, PHOENIXMON
	learnset 1, PECK
	learnset 1, LEER
	learnset 6, KARATE_CHOP
	learnset 11, GUST
	learnset 16, EMBER
	learnset 21, WING_ATTACK
	learnset 26, ROCK_SMASH
	learnset 32, SHADOW_CLAW
	learnset 38, AIR_SLASH
	learnset 44, FIRE_PUNCH
	learnset 50, BULK_UP
	learnset 57, BRAVE_BIRD

	evos_attacks Sunkern
	evo_data EVOLVE_ITEM, DIGIMENTAL_HOPE, SUNFLORA
	learnset 1, SPLASH ; Growth → Yokomon move
	learnset 1, ABSORB
	learnset 4, GROWTH ; Ingrain → Growth
	learnset 7, DEFENSE_CURL ; Grass Whistle → TM move
	learnset 10, MEGA_DRAIN
	learnset 13, LEECH_SEED
	learnset 16, RAZOR_LEAF
	learnset 19, PROTECT ; Worry Seed → TM move
	learnset 22, GIGA_DRAIN
	learnset 25, AGILITY ; Endeavor → new move
	learnset 28, HEALINGLIGHT ; Synthesis → similar move
	learnset 31, EARTH_POWER ; Natural Gift → tutor move
	learnset 34, SOLAR_BEAM
	learnset 37, DOUBLE_EDGE
	learnset 40, SUNNY_DAY
	learnset 43, SEED_BOMB

	evos_attacks Sunflora
	learnset 1, SPLASH ; Growth → Yokomon move
	learnset 1, TACKLE ; Pound → similar move
	learnset 1, ABSORB
if !DEF(FAITHFUL)
	learnset 1, EMBER ; evolution move
endc
	learnset 4, GROWTH ; Ingrain → Growth
	learnset 7, DEFENSE_CURL ; Grass Whistle → TM move
	learnset 10, MEGA_DRAIN
	learnset 13, LEECH_SEED
	learnset 16, RAZOR_LEAF
	learnset 19, PROTECT ; Worry Seed → TM move
	learnset 22, GIGA_DRAIN
	learnset 25, AGILITY ; Bullet Seed → TM move
	learnset 28, PETAL_DANCE
if DEF(FAITHFUL)
	learnset 31, EARTH_POWER ; Natural Gift → tutor move
else
	learnset 31, FLAMETHROWER ; Natural Gift → TM move
endc
	learnset 34, SOLAR_BEAM
	learnset 37, DOUBLE_EDGE
	learnset 40, SUNNY_DAY
	learnset 43, SEED_BOMB ; Leaf Storm → Sunkern move
if !DEF(FAITHFUL)
	learnset 50, FIRE_BLAST ; Petal Blizzard → TM move
endc

	evos_attacks Yanma
	evo_data EVOLVE_MOVE, ANCIENTPOWER, YANMEGA
	learnset 1, TACKLE
	learnset 1, FORESIGHT
	learnset 1, BUG_BITE
	learnset 6, QUICK_ATTACK
	learnset 11, DOUBLE_TEAM
	learnset 14, SONIC_BOOM
	learnset 17, PROTECT ; Detect → similar move
	learnset 22, DRAGON_RAGE ; Supersonic → new move
	learnset 27, SUPERSONIC ; Uproar → Supersonic
	learnset 30, PURSUIT
if DEF(FAITHFUL)
	learnset 33, ANCIENTPOWER
else
	learnset 35, ANCIENTPOWER
endc
	learnset 38, HYPNOSIS
	learnset 43, WING_ATTACK
	learnset 46, SCREECH
	learnset 49, U_TURN
	learnset 54, AIR_SLASH
	learnset 57, BUG_BUZZ
	learnset 62, DREAM_EATER ; event move

	evos_attacks WooperPlain
	evo_data EVOLVE_LEVEL, 20, QUAGSIRE
	learnset 1, WATER_GUN
	learnset 1, LEER ; Tail Whip → similar move
	learnset 5, MUD_SLAP ; Mud Sport → TM move
	learnset 9, SCARY_FACE ; Mud Shot → event move
	learnset 15, HEADBUTT ; Slam → tutor move
	learnset 19, RECOVER ; Mud Bomb → egg move
	learnset 23, AMNESIA
	learnset 29, BELLY_DRUM ; Yawn → event move
	learnset 33, EARTHQUAKE
	learnset 37, RAIN_DANCE
	learnset 43, HAZE
	learnset 47, AQUA_TAIL ; Muddy Water → event move

	evos_attacks WooperPaldean
	evo_data EVOLVE_LEVEL, 20, CLODSIRE
	learnset 1, MUD_SLAP ; Mud Shot → similar move
	learnset 1, LEER ; Tail Whip → similar move
	learnset 5, TACKLE
	learnset 9, POISON_STING ; Poison Tail → similar move
	learnset 15, HEADBUTT ; Slam → tutor move
	learnset 19, RECOVER ; Mud Bomb → egg move
	learnset 23, AMNESIA
	learnset 29, BELLY_DRUM ; Yawn → event move
	learnset 33, EARTHQUAKE
	learnset 37, POISON_JAB
	learnset 43, TOXIC_SPIKES
	learnset 47, GUNK_SHOT ; Sludge Wave → similar move

	evos_attacks Quagsire
	learnset 1, ANCIENTPOWER ; evolution move
	learnset 1, WATER_GUN
	learnset 1, LEER ; Tail Whip → similar move
	learnset 5, MUD_SLAP ; Mud Sport → TM move
	learnset 9, SCARY_FACE ; Mud Shot → event move
	learnset 15, HEADBUTT ; Slam → tutor move
	learnset 19, RECOVER ; Mud Bomb → egg move
	learnset 24, AMNESIA
	learnset 31, BELLY_DRUM ; Yawn → event move
	learnset 36, EARTHQUAKE
	learnset 41, RAIN_DANCE
	learnset 48, HAZE
	learnset 53, AQUA_TAIL ; Muddy Water → event move

	evos_attacks Espeon
	learnset 1, GROWL
	learnset 1, TACKLE
	learnset 1, LEER ; Tail Whip → similar move
	learnset 1, CONFUSION ; evolution move
	learnset 5, MUD_SLAP ; Sand Attack → similar move
	learnset 9, DOUBLE_KICK ; Baby-Doll Eyes → LGPE move
	learnset 13, QUICK_ATTACK
	learnset 17, SWIFT
	learnset 20, PSYBEAM
	learnset 25, FUTURE_SIGHT
	learnset 29, REFLECT ; Psych Up → event move
	learnset 33, HEALINGLIGHT ; Morning Sun → similar move
	learnset 37, PSYCHIC_M
	learnset 41, DOUBLE_EDGE ; Last Resort → tutor move
	learnset 45, POWER_GEM ; Power Swap → SV TM move

	evos_attacks Umbreon
	learnset 1, GROWL
	learnset 1, TACKLE
	learnset 1, LEER ; Tail Whip → similar move
	learnset 1, PURSUIT ; evolution move
	learnset 5, MUD_SLAP ; Sand Attack → similar move
	learnset 9, DOUBLE_KICK ; Baby-Doll Eyes → LGPE move
	learnset 13, QUICK_ATTACK
	learnset 17, CONFUSE_RAY
	learnset 20, FEINT_ATTACK
	learnset 25, TOXIC ; Assurance → TM move
	learnset 29, SCREECH
	learnset 33, HEALINGLIGHT ; Moonlight → similar move
	learnset 37, SUCKER_PUNCH ; Mean Look → tutor move
	learnset 41, DOUBLE_EDGE ; Last Resort → tutor move
	learnset 45, MEAN_LOOK ; Guard Swap → Mean Look

	evos_attacks Murkrow
	evo_data EVOLVE_ITEM, DIGIMENTAL_KNOWLEDGE, HONCHKROW
	learnset 1, PECK
	learnset 1, ASTONISH
	learnset 5, PURSUIT
	learnset 11, HAZE
	learnset 15, WING_ATTACK
	learnset 21, NIGHT_SHADE
	learnset 25, THIEF ; Assurance → TM move
	learnset 31, SWAGGER ; Taunt → TM move
	learnset 35, FEINT_ATTACK
	learnset 41, MEAN_LOOK
	learnset 45, BATON_PASS ; Foul Play → XD move
	learnset 50, DRILL_PECK ; Tailwind → egg move
	learnset 55, SUCKER_PUNCH
	learnset 61, PERISH_SONG ; Torment → egg move
	learnset 65, BRAVE_BIRD ; Quash → egg move

	evos_attacks SlowkingPlain
	learnset 1, POWER_GEM
	learnset 1, HIDDEN_POWER
	learnset 1, CURSE
	learnset 1, TACKLE
	learnset 5, GROWL
	learnset 9, WATER_GUN
	learnset 14, CONFUSION
	learnset 19, DISABLE
	learnset 23, HEADBUTT
	learnset 28, WATER_PULSE
	learnset 32, ZEN_HEADBUTT
	learnset 36, NASTY_PLOT
	learnset 41, SWAGGER
	learnset 45, PSYCHIC_M
	learnset 49, RAIN_DANCE ; Trump Card → TM move
	learnset 54, BELLY_DRUM ; Psych Up → egg move
	learnset 58, RECOVER ; Heal Pulse → similar move

	evos_attacks SlowkingGalarian
	learnset 1, HEX ; Eerie Spell → Sw/Sh TR move ; evolution move
	learnset 1, POWER_GEM
	learnset 1, HIDDEN_POWER
	learnset 1, CURSE
	learnset 1, TACKLE
	learnset 5, GROWL
	learnset 9, ACID
	learnset 14, CONFUSION
	learnset 19, DISABLE
	learnset 23, HEADBUTT
	learnset 28, WATER_PULSE
	learnset 32, ZEN_HEADBUTT
	learnset 36, NASTY_PLOT
	learnset 41, SWAGGER
	learnset 45, PSYCHIC_M
	learnset 49, RAIN_DANCE ; Trump Card → TM move
	learnset 54, BELLY_DRUM ; Psych Up → egg move
	learnset 58, RECOVER ; Heal Pulse → similar move

	evos_attacks Misdreavus
	evo_data EVOLVE_ITEM, DIGIMENTAL_KNOWLEDGE, MISMAGIUS
	learnset 1, GROWL
	learnset 1, TELEPORT ; Psywave → new move
	learnset 1, DISARM_VOICE ; new move
	learnset 5, CONFUSION ; Spite → new move
	learnset 10, ASTONISH
	learnset 14, CONFUSE_RAY
	learnset 19, MEAN_LOOK
	learnset 23, HEX
	learnset 28, PSYBEAM
	learnset 32, PAIN_SPLIT
	learnset 37, DESTINY_BOND ; Payback → egg move
	learnset 41, SHADOW_BALL
	learnset 46, PERISH_SONG
	learnset 50, DAZZLINGLEAM ; Grudge → TM move
	learnset 55, POWER_GEM
	learnset 62, NASTY_PLOT ; egg move

	evos_attacks Unown
	learnset 1, HIDDEN_POWER

	evos_attacks Wobbuffet
	learnset 1, SPLASH
	learnset 1, CHARM
	learnset 1, ENCORE
	learnset 1, AMNESIA
	learnset 1, RECOVER ; evolve move
	learnset 1, COUNTER
	learnset 1, MIRROR_COAT
	learnset 1, SAFEGUARD
	learnset 1, DESTINY_BOND

	evos_attacks Girafarig
	evo_data EVOLVE_MOVE, ZEN_HEADBUTT, FARIGIRAF
	FarigirafEvosAttacks:
	learnset 1, ASTONISH
	learnset 1, TACKLE
	learnset 1, GROWL
	learnset 1, CONFUSION
	learnset 5, FORESIGHT ; Odor Sleuth → egg move
	learnset 10, PURSUIT ; Assurance → new move
	learnset 14, STOMP
	learnset 19, PSYBEAM
	learnset 23, AGILITY
	learnset 28, DOUBLE_KICK ; Double Hit → egg move
	learnset 32, ZEN_HEADBUTT
	learnset 37, CRUNCH
	learnset 41, BATON_PASS
	learnset 46, NASTY_PLOT
	learnset 50, PSYCHIC_M
if !DEF(FAITHFUL)
	learnset 55, DARK_PULSE ; new move
endc

	evos_attacks Fanbeemon
	evo_data EVOLVE_LEVEL_IF, 26, EVO_FRIENDLY, HUNYBEEMON
	evo_data EVOLVE_LEVEL_IF, 26, EVO_TEN_WINS * 4, STINGMON
	evo_data EVOLVE_LEVEL, 26, WASPMON
	learnset 1, POISON_STING
	learnset 1, BUG_BITE
	learnset 5, FOCUS_ENERGY
	learnset 9, PIN_MISSILE
	learnset 13, AGILITY
	learnset 17, U_TURN
	learnset 22, POISON_JAB
	learnset 27, X_SCISSOR
	learnset 32, SWORDS_DANCE
	learnset 37, MEGAHORN

	evos_attacks Waspmon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_NIGHT, OKUWAMON
	evo_data EVOLVE_LEVEL, 40, MKABUTRMON
	learnset 1, POISON_STING
	learnset 1, THUNDERSHOCK
	learnset 6, BUG_BITE
	learnset 11, PIN_MISSILE
	learnset 16, AGILITY
	learnset 21, SPARK
	learnset 26, VOLT_SWITCH
	learnset 32, U_TURN
	learnset 38, THUNDERBOLT
	learnset 44, BUG_BUZZ
	learnset 50, SONIC_BOOM
	learnset 57, ZAP_CANNON

	evos_attacks Kudamon
	evo_data EVOLVE_ITEM, DIGIMENTAL_HOPE, PEGASUSMON
	evo_data EVOLVE_LEVEL_IF, 28, EVO_FRIENDLY, ANGEMON
	evo_data EVOLVE_LEVEL, 28, KYUBIMON
	learnset 1, CONFUSION
	learnset 1, CHARM
	learnset 5, SWIFT
	learnset 9, QUICK_ATTACK
	learnset 13, LIGHT_SCREEN
	learnset 17, PSYBEAM
	learnset 22, GUST
	learnset 27, DAZZLINGLEAM
	learnset 32, EXTRASENSORY
	learnset 37, CALM_MIND
	learnset 43, PSYCHIC_M

	evos_attacks Gligar
	evo_data EVOLVE_HOLDING, RAZOR_FANG, TR_EVENITE, GLISCOR
	learnset 1, POISON_STING
	learnset 4, MUD_SLAP ; Sand Attack → similar move
	learnset 7, DEFENSE_CURL ; Harden → similar move
	learnset 10, QUICK_ATTACK ; Knock Off → Quick Attack
	learnset 13, WING_ATTACK ; Quick Attack → egg move
	learnset 16, BUG_BITE ; Fury Cutter → similar move
	learnset 19, FEINT_ATTACK
	learnset 22, ACROBATICS
	learnset 27, SLASH
	learnset 30, U_TURN
	learnset 35, SCREECH
	learnset 40, X_SCISSOR
	learnset 45, KNOCK_OFF ; Sky Uppercut → Knock Off
	learnset 50, SWORDS_DANCE
	learnset 55, NIGHT_SLASH ; Guillotine → egg move

	evos_attacks Gliscor
	learnset 1, POISON_JAB
	learnset 4, MUD_SLAP ; Sand Attack → similar move
	learnset 7, DEFENSE_CURL ; Harden → similar move
	learnset 10, QUICK_ATTACK ; Knock Off → Quick Attack
	learnset 13, WING_ATTACK ; Quick Attack → egg move
	learnset 16, BUG_BITE ; Fury Cutter → similar move
	learnset 19, FEINT_ATTACK
	learnset 22, ACROBATICS
	learnset 27, SLASH ; Night Slash → Gligar move
	learnset 30, U_TURN
	learnset 35, SCREECH
	learnset 40, X_SCISSOR
	learnset 45, KNOCK_OFF ; Sky Uppercut → Knock Off
	learnset 50, SWORDS_DANCE
	learnset 55, NIGHT_SLASH ; Guillotine → Night Slash

	evos_attacks Ankylomon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_NEGLECTED, SKLGREYMON
	evo_data EVOLVE_LEVEL_IF, 40, EVO_FRIENDLY, MGNANGEMON
	evo_data EVOLVE_LEVEL, 40, TRICERAMON
	learnset 1, TACKLE
	learnset 1, DEFENSE_CURL
	learnset 6, MUD_SLAP
	learnset 11, ROLLOUT
	learnset 16, MAGNITUDE
	learnset 21, ANCIENTPOWER
	learnset 26, BULLDOZE
	learnset 32, IRON_TAIL
	learnset 38, BODY_SLAM
	learnset 44, ROCK_SLIDE
	learnset 50, EARTHQUAKE
	learnset 57, DOUBLE_EDGE

	evos_attacks Elecmon
	evo_data EVOLVE_LEVEL_IF, 26, EVO_NEGLECTED, SUKEMON
	evo_data EVOLVE_LEVEL_IF, 26, EVO_FRIENDLY, ANGEMON
	evo_data EVOLVE_LEVEL, 26, LEOMON
	learnset 1, THUNDERSHOCK
	learnset 1, GROWL
	learnset 5, QUICK_ATTACK
	learnset 9, THUNDER_WAVE
	learnset 13, BITE
	learnset 17, SPARK
	learnset 22, SLASH
	learnset 27, AGILITY
	learnset 32, THUNDERBOLT
	learnset 37, WILD_CHARGE
	learnset 43, THUNDER

	evos_attacks Leomon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_TEN_WINS * 6, MTLGREYMON
	evo_data EVOLVE_LEVEL_IF, 40, EVO_NIGHT, WRGARURMON
	evo_data EVOLVE_LEVEL, 40, SABRLEOMON
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, KARATE_CHOP
	learnset 11, BITE
	learnset 16, FOCUS_ENERGY
	learnset 21, LOW_KICK
	learnset 26, ROCK_SMASH
	learnset 32, SLASH
	learnset 38, BULK_UP
	learnset 44, FIRE_PUNCH
	learnset 50, SWORDS_DANCE
	learnset 57, CLOSE_COMBAT

	evos_attacks SubmarimonPlain
	evo_data EVOLVE_LEVEL_IF, 40, EVO_TEN_WINS * 6, MSEADRAMON
	evo_data EVOLVE_LEVEL, 40, WHAMON
	learnset 1, WATER_GUN
	learnset 1, LEER
	learnset 6, METAL_CLAW
	learnset 11, AQUA_JET
	learnset 16, SONIC_BOOM
	learnset 21, BUBBLE_BEAM
	learnset 26, WATER_PULSE
	learnset 32, RAPID_SPIN
	learnset 38, FLASH_CANNON
	learnset 44, AGILITY
	learnset 50, SURF
	learnset 57, HYDRO_PUMP

	evos_attacks SubmarimonHisuian
	learnset 1, AQUA_JET ; Water Gun → SV TM move
	learnset 1, SPIKES
	learnset 1, TACKLE
	learnset 1, POISON_STING
	learnset 5, DEFENSE_CURL ; Harden → TM move
	learnset 9, MINIMIZE
	learnset 13, PIN_MISSILE
	learnset 17, ROLLOUT
	learnset 21, TOXIC_SPIKES
	learnset 25, PAIN_SPLIT ; Stockpile + Spit Up → HGSS move tutor
	learnset 29, REVERSAL ; Revenge → Sw/Sh move
	learnset 33, WATER_PULSE ; Brine → TM move
	learnset 37, CRUNCH ; Dark Pulse → SV TM move
	learnset 41, TAKE_DOWN
	learnset 45, AQUA_TAIL
	learnset 49, POISON_JAB
	learnset 53, DESTINY_BOND
	learnset 57, EXPLOSION ; Self-Destruct → similar move
	learnset 60, DOUBLE_EDGE ; Fell Stinger → event move

	evos_attacks Hunybeemon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_FRIENDLY, LILYMON
	evo_data EVOLVE_LEVEL, 40, OKUWAMON
	learnset 1, POISON_STING
	learnset 1, SWEET_KISS
	learnset 6, BUG_BITE
	learnset 11, METAL_CLAW
	learnset 16, AGILITY
	learnset 21, PIN_MISSILE
	learnset 26, U_TURN
	learnset 32, POISON_JAB
	learnset 38, IRON_HEAD
	learnset 44, X_SCISSOR
	learnset 50, RECOVER
	learnset 57, MEGAHORN

	evos_attacks Shakkoumon
	evo_data EVOLVE_LEVEL_IF, 54, EVO_FRIENDLY, SERAPHIMON
	evo_data EVOLVE_LEVEL_IF, 54, EVO_NIGHT, CHERUBIMON
	evo_data EVOLVE_LEVEL, 54, VIKEMON
	learnset 1, CONFUSION
	learnset 1, MUD_SLAP
	learnset 6, DEFENSE_CURL
	learnset 11, PSYBEAM
	learnset 16, ANCIENTPOWER
	learnset 21, LIGHT_SCREEN
	learnset 26, EARTH_POWER
	learnset 32, EXTRASENSORY
	learnset 38, RECOVER
	learnset 44, SAFEGUARD
	learnset 50, FLASH_CANNON
	learnset 57, PSYCHIC_M

	evos_attacks Shadramon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_NIGHT, OKUWAMON
	evo_data EVOLVE_LEVEL, 40, GARUDAMON
	learnset 1, EMBER
	learnset 1, LEER
	learnset 6, BUG_BITE
	learnset 11, FOCUS_ENERGY
	learnset 16, FLAME_CHARGE
	learnset 21, GUST
	learnset 26, FIRE_PUNCH
	learnset 32, U_TURN
	learnset 38, AGILITY
	learnset 44, FLAMETHROWER
	learnset 50, X_SCISSOR
	learnset 57, FLARE_BLITZ

	evos_attacks SilphymonPlain
	evo_data EVOLVE_LEVEL_IF, 54, EVO_FRIENDLY, HOLYDRAMON
	evo_data EVOLVE_LEVEL, 54, VALKYRIMON
	learnset 1, GUST
	learnset 1, CONFUSION
	learnset 6, QUICK_ATTACK
	learnset 11, DOUBLE_KICK
	learnset 16, PSYBEAM
	learnset 21, WING_ATTACK
	learnset 26, AIR_SLASH
	learnset 32, ZEN_HEADBUTT
	learnset 38, AGILITY
	learnset 44, ROCK_SMASH
	learnset 50, PSYCHIC_M
	learnset 57, BRAVE_BIRD

	evos_attacks SilphymonHisuian
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 1, BITE ; Taunt → egg move
	learnset 8, QUICK_ATTACK
	learnset 10, FEINT_ATTACK
	learnset 14, LOW_KICK ; Rock Smash → Low Kick
	learnset 16, FURY_STRIKES ; Fury Swipes → similar move
	learnset 20, AGILITY
	learnset 22, METAL_CLAW
	learnset 25, HONE_CLAWS
	learnset 28, POISON_JAB
	learnset 32, SCREECH
	learnset 35, SLASH
	learnset 40, SWORDS_DANCE
	learnset 44, X_SCISSOR ; Punishment → TM move
	learnset 47, CLOSE_COMBAT
	learnset 50, GUNK_SHOT ; SV TM move

	evos_attacks Impmon
	evo_data EVOLVE_LEVEL_IF, 26, EVO_TEN_WINS * 4, MERAMON
	evo_data EVOLVE_LEVEL_IF, 26, EVO_NIGHT, DEVIMON
	evo_data EVOLVE_LEVEL, 26, WIZARDMON
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 5, EMBER
	learnset 9, PURSUIT
	learnset 13, WILL_O_WISP
	learnset 17, FEINT_ATTACK
	learnset 22, TRICK
	learnset 27, SUCKER_PUNCH
	learnset 32, DARK_PULSE
	learnset 37, NASTY_PLOT
	learnset 43, FIRE_BLAST

	evos_attacks Monzaemon
	evo_data EVOLVE_LEVEL_IF, 54, EVO_FRIENDLY, CHERUBIMON
	evo_data EVOLVE_LEVEL, 54, MTLETEMON
	learnset 1, TACKLE
	learnset 1, CHARM
	learnset 6, ASTONISH
	learnset 11, HEADBUTT
	learnset 16, SWEET_KISS
	learnset 21, NIGHT_SHADE
	learnset 26, SHADOW_CLAW
	learnset 32, BODY_SLAM
	learnset 38, DIZZY_PUNCH
	learnset 44, SHADOW_BALL
	learnset 50, THUNDERPUNCH
	learnset 57, DOUBLE_EDGE

	evos_attacks Mseadramon
	evo_data EVOLVE_LEVEL_IF, 54, EVO_FRIENDLY, PLESIOMON
	evo_data EVOLVE_LEVEL, 54, MTLSEADRMN
	learnset 1, WATER_GUN
	learnset 1, LEER
	learnset 6, DRAGON_RAGE
	learnset 11, THUNDERSHOCK
	learnset 16, BUBBLE_BEAM
	learnset 21, WRAP
	learnset 26, AQUA_TAIL
	learnset 32, THUNDERBOLT
	learnset 38, ICE_BEAM
	learnset 44, DRAGON_PULSE
	learnset 50, DRAGON_DANCE
	learnset 57, HYDRO_PUMP

	evos_attacks Magcargo
	learnset 1, SHELL_SMASH ; evolution move
	learnset 1, MUD_SLAP ; Smog → TM move
	learnset 6, EMBER
	learnset 8, ROCK_THROW
	learnset 13, DEFENSE_CURL ; Harden → similar move
	learnset 15, FIRE_SPIN ; Incinerate → new move
	learnset 20, SMOKESCREEN ; Clear Smog → egg move
	learnset 22, ANCIENTPOWER
	learnset 27, FLAME_CHARGE ; Flame Burst → TM move
	learnset 29, ROCK_SLIDE
	learnset 34, PAIN_SPLIT ; Lava Plume → HGSS tutor move
	learnset 36, AMNESIA
	learnset 43, BODY_SLAM
	learnset 47, RECOVER
	learnset 54, FLAMETHROWER
	learnset 58, EARTH_POWER

	evos_attacks Frigimon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_FRIENDLY, MONZAEMON
	evo_data EVOLVE_LEVEL, 40, MAMMOTHMON
	learnset 1, ICE_SHARD
	learnset 1, LEER
	learnset 6, HEADBUTT
	learnset 11, ICY_WIND
	learnset 16, DEFENSE_CURL
	learnset 21, MACH_PUNCH
	learnset 26, ICE_PUNCH
	learnset 32, BODY_SLAM
	learnset 38, ROCK_SMASH
	learnset 44, ICE_BEAM
	learnset 50, HAIL
	learnset 57, BLIZZARD

	evos_attacks Piloswine
	evo_data EVOLVE_MOVE, ANCIENTPOWER, MAMOSWINE
	learnset 1, ANCIENTPOWER
	learnset 1, FURY_STRIKES ; evolution move (Fury Attack)
	learnset 1, PECK
	learnset 1, FORESIGHT ; Odor Sleuth → similar move
	learnset 5, BITE ; Mud Sport → egg move
	learnset 8, ICE_SHARD ; Powder Snow → Ice Shard
	learnset 11, MUD_SLAP
	learnset 14, ENDURE
	learnset 18, MAGNITUDE ; Mud Bomb → new move
	learnset 21, ICY_WIND
	learnset 24, ICICLE_CRASH ; Ice Fang → egg move
	learnset 28, TAKE_DOWN
	learnset 37, BULLDOZE ; Mist → TM move
	learnset 41, THRASH
	learnset 46, EARTHQUAKE
	learnset 52, BLIZZARD
	learnset 58, AMNESIA

	evos_attacks CorsolaPlain
	learnset 1, TACKLE
	learnset 1, DEFENSE_CURL ; Harden → similar move
	learnset 4, WATER_GUN ; Bubble → similar move
	learnset 8, ROLLOUT ; Recover → TM move
	learnset 10, BUBBLE_BEAM
	learnset 13, SAFEGUARD ; Refresh → egg move
	learnset 17, ANCIENTPOWER
	learnset 20, ICICLE_SPEAR ; Spike Cannon → egg move
	learnset 23, CONFUSE_RAY ; Lucky Chant → egg move
	learnset 27, ENDURE ; Brine → Endure
	learnset 29, BARRIER ; Iron Defense → similar move
	learnset 31, ROCK_BLAST
	learnset 35, RECOVER ; Endure → Recover
	learnset 38, HYDRO_PUMP ; Aqua Ring → Sw/Sh move
	learnset 41, POWER_GEM
	learnset 45, MIRROR_COAT
	learnset 47, EARTH_POWER
	learnset 50, REVERSAL ; Flail → similar move

	evos_attacks CorsolaGalarian
	evo_data EVOLVE_LEVEL, 38, CURSOLA, PLAIN_FORM
	learnset 1, TACKLE
	learnset 1, DEFENSE_CURL ; Harden → similar move
	learnset 5, ASTONISH
	learnset 10, DISABLE
	learnset 15, HAZE ; Spite → egg move
	learnset 20, ANCIENTPOWER
	learnset 25, HEX
	learnset 30, CURSE
	learnset 35, GIGA_DRAIN ; Strength Sap → TM move
	learnset 40, POWER_GEM
	learnset 45, NIGHT_SHADE
	learnset 50, HYDRO_PUMP ; Grudge → TR move
	learnset 55, MIRROR_COAT

	evos_attacks Remoraid
	evo_data EVOLVE_LEVEL, 25, OCTILLERY
	learnset 1, WRAP ; Sw/Sh move
	learnset 1, WATER_GUN
	learnset 6, FORESIGHT ; Lock-On → new move
	learnset 10, PSYBEAM
	learnset 14, AURORA_BEAM
	learnset 18, BUBBLE_BEAM
	learnset 22, FOCUS_ENERGY
	learnset 26, WATER_PULSE
	learnset 30, FLAMETHROWER ; Signal Beam → TM move
	learnset 34, ICE_BEAM
	learnset 38, SEED_BOMB ; Bullet Seed → tutor move
	learnset 42, GUNK_SHOT ; Hydro Pump → new move
	learnset 46, HYDRO_PUMP ; Hyper Beam → Hydro Pump
	learnset 50, AURA_SPHERE ; Soak → new move
	learnset 54, HYPER_BEAM

	evos_attacks Octillery
	learnset 1, OCTAZOOKA ; evolution move
	learnset 1, ROCK_BLAST
	learnset 1, POWER_WHIP ; new move
	learnset 1, WATER_GUN
	learnset 6, FORESIGHT ; Constrict → new move
	learnset 10, PSYBEAM
	learnset 14, AURORA_BEAM
	learnset 18, BUBBLE_BEAM
	learnset 22, FOCUS_ENERGY
	learnset 26, WRAP ; Wring Out → new move
	learnset 28, WATER_PULSE
	learnset 34, FLAMETHROWER ; Signal Beam → TM move
	learnset 40, ICE_BEAM
	learnset 46, SEED_BOMB ; Bullet Seed → tutor move
	learnset 52, GUNK_SHOT ; Hydro Pump → new move
	learnset 58, HYDRO_PUMP ; Hyper Beam → Hydro Pump
if !DEF(FAITHFUL)
	learnset 58, FIRE_BLAST ; new move
endc
	learnset 64, AURA_SPHERE ; Soak → new move
	learnset 70, HYPER_BEAM

	evos_attacks Delibird
; based on Gen V Chatot
	learnset 1, PECK
	learnset 5, GROWL
	learnset 9, PAY_DAY ; Mirror Move → new move
	learnset 13, SING
	learnset 17, ICY_WIND
	learnset 21, WING_ATTACK
	learnset 25, HAIL
	learnset 29, DRILL_PECK
	learnset 33, AURORA_BEAM
	learnset 37, BODY_SLAM
	learnset 41, ROOST
	learnset 45, FLY
	learnset 49, BELLY_DRUM
	learnset 53, HURRICANE
	learnset 57, BLIZZARD

	evos_attacks Mantine
	learnset 1, GUST ; event move
	learnset 1, TACKLE
	learnset 1, WATER_GUN ; Bubble → similar move
	learnset 3, SUPERSONIC
	learnset 7, BUBBLE_BEAM
	learnset 11, CONFUSE_RAY
	learnset 14, WING_ATTACK
	learnset 16, HEADBUTT
	learnset 19, WATER_PULSE
	learnset 23, AQUA_JET ; Wide Guard → new move
	learnset 27, TAKE_DOWN
	learnset 32, AGILITY
	learnset 36, AIR_SLASH
	learnset 39, ROOST ; Aqua Ring → similar move
	learnset 46, MIRROR_COAT ; Bounce → Dream World move
	learnset 49, HYDRO_PUMP

	evos_attacks Halsemon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_NIGHT, PARROTMON
	evo_data EVOLVE_LEVEL, 40, GARUDAMON
	learnset 1, PECK
	learnset 1, LEER
	learnset 6, METAL_CLAW
	learnset 11, GUST
	learnset 16, QUICK_ATTACK
	learnset 21, WING_ATTACK
	learnset 26, STEEL_WING
	learnset 32, AIR_SLASH
	learnset 38, AGILITY
	learnset 44, IRON_HEAD
	learnset 50, SWORDS_DANCE
	learnset 57, BRAVE_BIRD

	evos_attacks Houndour
	evo_data EVOLVE_LEVEL, 24, HOUNDOOM
	learnset 1, LEER
	learnset 1, EMBER
	learnset 4, PURSUIT ; Howl → egg move
	learnset 8, SMOKESCREEN ; Smog → new move
	learnset 13, ROAR
	learnset 16, BITE
	learnset 20, FORESIGHT ; Odor Sleuth → similar move
	learnset 25, SUPER_FANG ; Beat Up → HGSS tutor move
	learnset 28, FIRE_SPIN ; Fire Fang → egg move
	learnset 32, FEINT_ATTACK
	learnset 37, DESTINY_BOND ; Embargo → egg move
	learnset 40, WILL_O_WISP ; Foul Play → egg move
	learnset 44, FLAMETHROWER
	learnset 49, CRUNCH
	learnset 52, NASTY_PLOT
	learnset 56, DARK_PULSE ; Inferno → TM move

	evos_attacks Houndoom
	learnset 1, LEER
	learnset 1, EMBER
	learnset 4, PURSUIT ; Howl → egg move
	learnset 8, SMOKESCREEN ; Smog → new move
	learnset 13, ROAR
	learnset 16, BITE
	learnset 20, FORESIGHT ; Odor Sleuth → similar move
	learnset 26, SUPER_FANG ; Beat Up → HGSS tutor move
	learnset 30, FIRE_SPIN ; Fire Fang → egg move
	learnset 35, FEINT_ATTACK
	learnset 41, DESTINY_BOND ; Embargo → egg move
	learnset 45, WILL_O_WISP ; Foul Play → egg move
	learnset 50, FLAMETHROWER
	learnset 56, CRUNCH
	learnset 60, NASTY_PLOT
	learnset 65, DARK_PULSE ; Inferno → TM move

	evos_attacks Kingdra
	learnset 1, DRAGONBREATH ; evolution move
	learnset 1, WATER_GUN ; Bubble → similar move
	learnset 5, SMOKESCREEN
	learnset 9, LEER
	learnset 13, BUBBLE_BEAM ; Water Gun → Bubble Beam
	learnset 17, AQUA_JET ; Twister → new move
	learnset 21, WATER_PULSE ; Bubble Beam → TM move
	learnset 26, FOCUS_ENERGY
	learnset 31, OUTRAGE ; Brine → HGSS tutor move
	learnset 38, AGILITY
	learnset 45, DRAGON_PULSE
	learnset 52, DRAGON_DANCE
	learnset 60, HYDRO_PUMP

	evos_attacks Phanpy
	evo_data EVOLVE_LEVEL, 25, DONPHAN
	learnset 1, FORESIGHT ; Odor Sleuth → similar move
	learnset 1, TACKLE
	learnset 1, GROWL
	learnset 1, DEFENSE_CURL
	learnset 6, REVERSAL ; Flail → similar move
	learnset 10, ROLLOUT
	learnset 15, MAGNITUDE ; Natural Gift → Donphan move
	learnset 19, ENDURE
	learnset 24, TAKE_DOWN ; Slam → Take Down
	learnset 28, BODY_SLAM ; Take Down → TM move
	learnset 33, CHARM
	learnset 37, PLAY_ROUGH ; Last Resort → egg move
	learnset 42, DOUBLE_EDGE

	evos_attacks Donphan
	learnset 1, FURY_STRIKES ; evolution move
	learnset 1, GUNK_SHOT ; HGSS tutor move
	learnset 1, HORN_ATTACK
	learnset 1, GROWL
	learnset 1, DEFENSE_CURL
	learnset 1, BULLDOZE
	learnset 6, RAPID_SPIN
	learnset 10, ROLLOUT
	learnset 15, MAGNITUDE ; Assurance → Magnitude
	learnset 19, KNOCK_OFF
	learnset 24, ANCIENTPOWER ; Slam → HGSS tutor move
	learnset 30, IRON_TAIL ; Magnitude → TM move
	learnset 37, SCARY_FACE
	learnset 43, EARTHQUAKE
	learnset 50, GIGA_IMPACT

	evos_attacks Warporymon
	evo_data EVOLVE_LEVEL_IF, 54, EVO_TEN_WINS * 10, MCHNDRAMON
	evo_data EVOLVE_LEVEL, 54, ALGOMON
	learnset 1, TACKLE
	learnset 1, CONVERSION
	learnset 6, SWIFT
	learnset 11, THUNDERSHOCK
	learnset 16, PSYBEAM
	learnset 21, SONIC_BOOM
	learnset 26, TRI_ATTACK
	learnset 32, RECOVER
	learnset 38, ICE_BEAM
	learnset 44, THUNDERBOLT
	learnset 50, NASTY_PLOT
	learnset 57, HYPER_BEAM

	evos_attacks Stantler
	evo_data EVOLVE_LOCATION, RUGGED_ROAD, WYRDEER
	evo_data EVOLVE_LOCATION, SNOWTOP_MOUNTAIN, WYRDEER
	evo_data EVOLVE_LOCATION, SINJOH_RUINS, WYRDEER
	evo_data EVOLVE_LOCATION, MYSTRI_STAGE, WYRDEER
	learnset 1, TACKLE
	learnset 3, LEER
	learnset 7, ASTONISH
	learnset 10, HYPNOSIS
	learnset 13, STOMP
	learnset 16, MUD_SLAP ; Sand-Attack → similar move
	learnset 21, HEADBUTT ; Take Down → tutor move
	learnset 23, CONFUSE_RAY
	learnset 27, CALM_MIND
	learnset 33, TAKE_DOWN ; Role Play → Take Down
	learnset 38, ZEN_HEADBUTT
	learnset 43, THRASH ; Jump Kick → egg move
	learnset 49, SKILL_SWAP ; Imprison → tutor move
	learnset 50, HI_JUMP_KICK ; Captivate → new move
	learnset 55, MEGAHORN ; Me First → egg move
	learnset 60, DOUBLE_EDGE ; new move

	evos_attacks Smeargle
	learnset 1, SKETCH
	learnset 11, SKETCH
	learnset 21, SKETCH
	learnset 31, SKETCH
	learnset 41, SKETCH
	learnset 51, SKETCH
	learnset 61, SKETCH
	learnset 71, SKETCH
	learnset 81, SKETCH
	learnset 91, SKETCH

	evos_attacks Kuramon
	evo_data EVOLVE_LEVEL_IF, 7, EVO_NEGLECTED, PAGUMON
	evo_data EVOLVE_LEVEL, 7, TSUMEMON
	learnset 1, ACID
	learnset 1, GLARE
	learnset 5, ASTONISH
	learnset 9, CONFUSE_RAY
	learnset 13, VENOSHOCK
	learnset 17, HEX
	learnset 22, HYPNOSIS
	learnset 27, SLUDGE_BOMB
	learnset 32, SHADOW_BALL

	evos_attacks Hitmontop
	learnset 1, LOW_KICK ; Rolling Kick → HGSS tutor move ; evolution move
	learnset 1, BULK_UP ; Revenge → TM move
	learnset 6, FOCUS_ENERGY
	learnset 10, PURSUIT
	learnset 15, QUICK_ATTACK
	learnset 19, RAPID_SPIN
	learnset 24, FEINT_ATTACK ; Feint → new move
	learnset 28, COUNTER
	learnset 33, DOUBLE_KICK ; Triple Kick → similar move
	learnset 37, AGILITY
	learnset 42, GYRO_BALL
	learnset 46, FORESIGHT ; Wide Guard + Quick Guard → new move
	learnset 50, PROTECT ; Detect → similar move
	learnset 55, CLOSE_COMBAT
	learnset 60, REVERSAL ; Endeavor → new move

	evos_attacks Floramon
	evo_data EVOLVE_LEVEL_IF, 26, EVO_NEGLECTED, RAREMON
	evo_data EVOLVE_LEVEL_IF, 26, EVO_NIGHT, WOODMON
	evo_data EVOLVE_LEVEL, 26, KIWIMON
	learnset 1, ABSORB
	learnset 1, POISONPOWDER
	learnset 5, VINE_WHIP
	learnset 9, ACID
	learnset 13, SWEET_KISS
	learnset 17, MEGA_DRAIN
	learnset 22, SLEEP_POWDER
	learnset 27, VENOSHOCK
	learnset 32, PETAL_DANCE
	learnset 37, SLUDGE_BOMB
	learnset 43, ENERGY_BALL

	evos_attacks Kiwimon
	evo_data EVOLVE_LEVEL_IF, 40, EVO_FRIENDLY, LILYMON
	evo_data EVOLVE_LEVEL, 40, GARUDAMON
	learnset 1, PECK
	learnset 1, GROWL
	learnset 6, RAZOR_LEAF
	learnset 11, QUICK_ATTACK
	learnset 16, DOUBLE_KICK
	learnset 21, AERIAL_ACE
	learnset 26, SEED_BOMB
	learnset 32, AGILITY
	learnset 38, DRILL_PECK
	learnset 44, HI_JUMP_KICK
	learnset 50, SWORDS_DANCE
	learnset 57, BRAVE_BIRD

	evos_attacks Parrotmon
	evo_data EVOLVE_LEVEL_IF, 54, EVO_FRIENDLY, SERAPHIMON
	evo_data EVOLVE_LEVEL, 54, PHOENIXMON
	learnset 1, PECK
	learnset 1, LEER
	learnset 6, THUNDERSHOCK
	learnset 11, GUST
	learnset 16, SPARK
	learnset 21, WING_ATTACK
	learnset 26, THUNDERBOLT
	learnset 32, AIR_SLASH
	learnset 38, ROOST
	learnset 44, WILD_CHARGE
	learnset 50, HURRICANE
	learnset 57, THUNDER

	evos_attacks Miltank
	learnset 1, TACKLE
	learnset 3, GROWL
	learnset 5, DEFENSE_CURL
	learnset 8, STOMP
	learnset 11, FRESH_SNACK ; Milk Drink → similar move
	learnset 15, DIZZY_PUNCH ; Bide → egg move
	learnset 19, ROLLOUT
	learnset 24, BODY_SLAM
	learnset 29, ZEN_HEADBUTT
	learnset 35, SEISMIC_TOSS ; Captivate → egg move
	learnset 41, GYRO_BALL
	learnset 48, HEAL_BELL
	learnset 50, REVERSAL ; Wake-Up Slap → egg move

	evos_attacks Blissey
	learnset 1, DEFENSE_CURL
	learnset 1, TACKLE ; Pound → similar move
	learnset 1, GROWL
	learnset 5, LEER ; Tail Whip → similar move
	learnset 9, SWEET_KISS ; Refresh → Happiny move
	learnset 12, FURY_STRIKES ; Double Slap → similar move
	learnset 16, FRESH_SNACK ; Soft-Boiled → similar move
	learnset 20, METRONOME ; Bestow → egg move
	learnset 23, MINIMIZE
	learnset 27, TAKE_DOWN
	learnset 31, SING
	learnset 35, CHARM ; Fling → Happiny move
	learnset 39, HEAL_BELL ; Heal Pulse → HGSS tutor move
	learnset 44, BODY_SLAM ; Egg Bomb → TM move
	learnset 50, LIGHT_SCREEN
	learnset 57, SUBSTITUTE ; Healing Wish → TM move
	learnset 65, DOUBLE_EDGE

	evos_attacks Raikou
	learnset 1, BITE
	learnset 1, LEER
	learnset 8, THUNDERSHOCK
	learnset 15, ROAR
	learnset 22, QUICK_ATTACK
	learnset 29, SPARK
	learnset 36, REFLECT
	learnset 43, CRUNCH
	learnset 50, WILD_CHARGE ; Thunder Fang → TM move
	learnset 57, EXTREMESPEED ; Discharge → event move
	learnset 64, EXTRASENSORY
	learnset 71, RAIN_DANCE
	learnset 78, CALM_MIND
	learnset 85, AURA_SPHERE ; Thunder → event move
	learnset 92, THUNDER
	learnset 99, HIDDEN_POWER ; TM move

	evos_attacks Entei
	learnset 1, BITE
	learnset 1, LEER
	learnset 8, EMBER
	learnset 15, ROAR
	learnset 22, FIRE_SPIN
	learnset 29, STOMP
	learnset 36, FLAMETHROWER
	learnset 43, SWAGGER
	learnset 50, FLAME_CHARGE ; Fire Fang → TM move
	learnset 57, EXTREMESPEED ; Lava Plume → event move
	learnset 64, EXTRASENSORY
	learnset 71, FIRE_BLAST
	learnset 78, CALM_MIND
	learnset 85, FLARE_BLITZ ; Eruption → event move
	learnset 92, SACRED_FIRE
	learnset 99, HIDDEN_POWER ; TM move

	evos_attacks Baihumon
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, ICE_SHARD
	learnset 11, BITE
	learnset 16, METAL_CLAW
	learnset 21, ICY_WIND
	learnset 26, ICE_PUNCH
	learnset 32, SLASH
	learnset 38, AGILITY
	learnset 44, CRUNCH
	learnset 50, SWORDS_DANCE
	learnset 57, ICICLE_CRASH

	evos_attacks Larvitar
	evo_data EVOLVE_LEVEL, 30, PUPITAR
	learnset 1, TACKLE ; Sw/Sh move
	learnset 1, BITE
	learnset 1, LEER
	learnset 5, SANDSTORM
	learnset 10, SCREECH
	learnset 14, RAGE ; Chip Away → event move
	learnset 19, ROCK_SLIDE
	learnset 23, SCARY_FACE
	learnset 28, THRASH
	learnset 32, DARK_PULSE
	learnset 37, ANCIENTPOWER ; Payback → HGSS tutor move
	learnset 41, CRUNCH
	learnset 46, EARTHQUAKE
	learnset 50, STONE_EDGE
	learnset 55, OUTRAGE ; Hyper Beam → HGSS tutor move
	learnset 61, HYPER_BEAM
	learnset 68, CLOSE_COMBAT ; new move

	evos_attacks Pupitar
	learnset 1, DEFENSE_CURL ; evolution move
	learnset 1, TACKLE ; Sw/Sh move
	learnset 1, BITE
	learnset 1, LEER
	learnset 5, SANDSTORM
	learnset 10, SCREECH
	learnset 14, RAGE ; Chip Away → event move
	learnset 19, ROCK_SLIDE
	learnset 23, SCARY_FACE
	learnset 28, THRASH
	learnset 34, DARK_PULSE
	learnset 41, ANCIENTPOWER ; Payback → HGSS tutor move
	learnset 47, CRUNCH
	learnset 54, EARTHQUAKE
	learnset 60, STONE_EDGE
	learnset 67, OUTRAGE ; Hyper Beam → HGSS tutor move
	learnset 75, HYPER_BEAM
	learnset 84, CLOSE_COMBAT ; new move

	evos_attacks Ebonwumon
	learnset 1, ABSORB
	learnset 1, DEFENSE_CURL
	learnset 6, MUD_SLAP
	learnset 11, LEECH_SEED
	learnset 16, MEGA_DRAIN
	learnset 21, ANCIENTPOWER
	learnset 26, EARTH_POWER
	learnset 32, GIGA_DRAIN
	learnset 38, RECOVER
	learnset 44, EARTHQUAKE
	learnset 50, POWER_WHIP
	learnset 57, SOLAR_BEAM

	evos_attacks Azulongmon
	learnset 1, THUNDERSHOCK
	learnset 1, LEER
	learnset 6, GUST
	learnset 11, DRAGON_RAGE
	learnset 16, SPARK
	learnset 21, THUNDER_WAVE
	learnset 26, THUNDERBOLT
	learnset 32, AIR_SLASH
	learnset 38, RAIN_DANCE
	learnset 44, DRAGON_PULSE
	learnset 50, HURRICANE
	learnset 57, THUNDER

	evos_attacks Zhuqiaomon
	learnset 1, EMBER
	learnset 1, LEER
	learnset 6, GUST
	learnset 11, FIRE_SPIN
	learnset 16, WING_ATTACK
	learnset 21, AGILITY
	learnset 26, FLAMETHROWER
	learnset 32, AIR_SLASH
	learnset 38, SUNNY_DAY
	learnset 44, ROOST
	learnset 50, HURRICANE
	learnset 57, SACRED_FIRE

	evos_attacks Hanglngmon
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 6, DRAGON_RAGE
	learnset 11, CONFUSION
	learnset 16, ANCIENTPOWER
	learnset 21, DRAGONBREATH
	learnset 26, DRAGON_PULSE
	learnset 32, EXTRASENSORY
	learnset 38, RECOVER
	learnset 44, EARTH_POWER
	learnset 50, PSYCHIC_M
	learnset 57, OUTRAGE

	evos_attacks Azurill
	learnset 1, SPLASH
	learnset 1, WATER_GUN
	learnset 2, GROWL ; Tail Whip → new move
	learnset 5, FORESIGHT ; Water Sport → Impdrmondm egg move
	learnset 7, AQUA_JET ; Bubble → egg move
	learnset 10, CHARM
	learnset 13, BUBBLE_BEAM
	learnset 16, SING ; Helping Hand → egg move
	learnset 20, ROLLOUT ; Slam → tutor move
	learnset 23, BODY_SLAM ; Bounce → egg move

	evos_attacks Wynaut
	evo_data EVOLVE_LEVEL, 15, WOBBUFFET
	learnset 1, SPLASH
	learnset 1, CHARM
	learnset 1, ENCORE
	learnset 1, AMNESIA
	learnset 1, COUNTER
	learnset 1, MIRROR_COAT
	learnset 1, SAFEGUARD
	learnset 1, DESTINY_BOND

	evos_attacks Ambipom
	learnset 1, HEADBUTT ; Dual Chop → tutor move
	learnset 1, SCRATCH
	learnset 1, LEER ; Tail Whip → similar move
	learnset 4, MUD_SLAP ; Sand Attack → similar move
	learnset 8, ASTONISH
	learnset 11, BATON_PASS
	learnset 15, THIEF ; Tickle → TM move
	learnset 18, FURY_STRIKES ; Fury Swipes → similar move
	learnset 22, SWIFT
	learnset 25, SCREECH
	learnset 29, AGILITY
	learnset 36, ACROBATICS ; Fling → TM move
	learnset 39, NASTY_PLOT
	learnset 43, DOUBLE_EDGE ; Last Resort → tutor move

	evos_attacks Mismagius
	learnset 1, POWER_GEM
	learnset 1, SHADOW_BALL ; Phantom Force → TM move
	learnset 1, FLAMETHROWER ; Mystical Fire → TM move
	learnset 1, DAZZLINGLEAM ; Magical Leaf → TM move ; evolution move
	learnset 1, GROWL
	learnset 1, TELEPORT ; Psywave → new move
	learnset 1, DISARM_VOICE ; new move
	learnset 1, CONFUSION ; Spite → new move
	learnset 1, ASTONISH

	evos_attacks Honchkrow
	learnset 1, SUCKER_PUNCH
	learnset 1, ASTONISH
	learnset 1, PURSUIT
	learnset 1, HAZE
	learnset 1, WING_ATTACK
	learnset 25, SWAGGER
	learnset 35, NASTY_PLOT
	learnset 45, NIGHT_SLASH ; Foul Play → Night Slash
	learnset 55, PERISH_SONG ; Night Slash → egg move
	learnset 65, BRAVE_BIRD ; Quash → egg move
	learnset 75, DARK_PULSE

	evos_attacks Bonsly
	learnset 1, CHARM ; Fake Tears → new move
	learnset 1, SUBSTITUTE ; Copycat → Magnamon event move
	learnset 5, REVERSAL ; Flail → similar move
	learnset 8, LOW_KICK
	learnset 12, LEER ; Rock Throw → new move
	learnset 15, ROCK_THROW ; Mimic → Rock Throw
	learnset 19, FEINT_ATTACK
	learnset 22, ANCIENTPOWER ; Rock Tomb → new move
	learnset 26, PROTECT ; Block → TM move
	learnset 29, ROCK_SLIDE
	learnset 33, COUNTER
	learnset 36, SUCKER_PUNCH
	learnset 40, DOUBLE_EDGE

	evos_attacks MimeJr
	evo_data EVOLVE_LOCATION, ICE_PATH, MR__MIME, GALARIAN_FORM
	evo_data EVOLVE_LEVEL, 30, MR__MIME, PLAIN_FORM
	evo_data EVOLVE_ITEM, DIGIMENTAL_MIRACLES, MR__MIME, GALARIAN_FORM
	learnset 1, BARRIER
	learnset 1, CONFUSION
	learnset 1, TACKLE  ; Pound → similar move
	learnset 4, HYPNOSIS ; Copycat → egg move
	learnset 8, CALM_MIND ; Meditate → TM move
	learnset 11, FURY_STRIKES ; Double Slap → similar move
	learnset 13, PROTECT ; Mimic → event move
	learnset 15, METRONOME ; Psywave → RBY TM move
	learnset 18, ENCORE
	learnset 22, LIGHT_SCREEN
	learnset 22, REFLECT
	learnset 25, PSYBEAM
	learnset 29, SUBSTITUTE
	learnset 32, CONFUSE_RAY ; Recycle → egg move
	learnset 36, TRICK
	learnset 39, PSYCHIC_M
	learnset 43, FUTURE_SIGHT ; Role Play → egg move
	learnset 46, BATON_PASS
	learnset 50, SAFEGUARD

	evos_attacks Happiny
	learnset 1, MINIMIZE
	learnset 1, TACKLE ; Pound → similar move
	learnset 1, METRONOME ; Copycat → egg move
	learnset 4, DEFENSE_CURL
	learnset 8, SWEET_KISS
	learnset 12, DISARM_VOICE
	learnset 16, ROLLOUT ; Covet → tutor move
	learnset 20, CHARM

	evos_attacks Munchlax
	evo_data EVOLVE_HAPPINESS, TR_ANYTIME, SNORLAX
	learnset 1, SWEET_KISS ; Recycle → event move
	learnset 1, METRONOME
	learnset 1, TACKLE
	learnset 4, DEFENSE_CURL
	learnset 9, AMNESIA
	learnset 12, LICK
	learnset 17, RAGE ; Chip Away → RBY TM move
	learnset 20, TAKE_DOWN ; Screech → RBY TM move
	learnset 25, BODY_SLAM
	learnset 28, SCREECH ; Stockpile → Screech
	learnset 33, PROTECT ; Swallow → TM move
	learnset 36, ROLLOUT
	learnset 41, OUTRAGE ; Fling → HGSS tutor move
	learnset 44, BELLY_DRUM
	learnset 49, CRUNCH ; Natural Gift → Snorlax move
	learnset 50, GUNK_SHOT ; Snatch → egg move
	learnset 57, DOUBLE_EDGE ; Last Resort → egg move

	evos_attacks Mantyke
	evo_data EVOLVE_PARTY, REMORAID, MANTINE
	learnset 1, GUST ; event move
	learnset 1, TACKLE
	learnset 1, WATER_GUN ; Bubble → similar move
	learnset 3, SUPERSONIC
	learnset 7, BUBBLE_BEAM
	learnset 11, CONFUSE_RAY
	learnset 14, WING_ATTACK
	learnset 16, HEADBUTT
	learnset 19, WATER_PULSE
	learnset 23, AQUA_JET ; Wide Guard → new move
	learnset 27, TAKE_DOWN
	learnset 32, AGILITY
	learnset 36, AIR_SLASH
	learnset 39, ROOST ; Aqua Ring → similar move
	learnset 46, MIRROR_COAT ; Bounce → Dream World move
	learnset 49, HYDRO_PUMP

	evos_attacks Weavile
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 1, BITE ; Taunt → egg move
	learnset 8, QUICK_ATTACK
	learnset 10, FEINT_ATTACK
	learnset 14, ICE_SHARD ; Icy Wind → Ice Shard
	learnset 16, FURY_STRIKES ; Fury Swipes → similar move
	learnset 20, NASTY_PLOT
	learnset 22, METAL_CLAW
	learnset 25, HONE_CLAWS
	learnset 28, ICICLE_CRASH ; Fling → egg move
	learnset 32, SCREECH
	learnset 35, NIGHT_SLASH
	learnset 40, HEALINGLIGHT ; Snatch → event move (Moonlight)
	learnset 44, X_SCISSOR ; Punishment → TM move
	learnset 47, CRUNCH ; Dark Pulse → new move

	evos_attacks Magnezone
	learnset 1, TRI_ATTACK ; evolution move
	learnset 1, MIRROR_COAT
	learnset 1, BARRIER
	learnset 1, SUPERSONIC
	learnset 1, TACKLE
	learnset 5, THUNDERSHOCK
	learnset 7, THUNDER_WAVE
	learnset 11, QUICK_ATTACK ; Magnet Bomb → TCG move
	learnset 13, LIGHT_SCREEN
	learnset 17, SONIC_BOOM
	learnset 19, SPARK
	learnset 23, SWIFT ; Mirror Shot → TM move
	learnset 25, SCREECH ; Metal Sound → Screech
	learnset 29, THUNDERBOLT ; Electro Ball → TM move
	learnset 33, FLASH_CANNON
	learnset 39, EXPLOSION ; Screech → TM move
	learnset 43, HIDDEN_POWER ; Discharge → TM move
	learnset 49, AGILITY ; Lock-On → event move
	learnset 53, GYRO_BALL ; Magnet Rise → Gyro Ball
	learnset 59, THUNDER ; Gyro Ball → TM move
	learnset 63, ZAP_CANNON

	evos_attacks RapidmonA
	learnset 1, BULLET_PUNCH
	learnset 1, LEER
	learnset 6, PIN_MISSILE
	learnset 11, QUICK_ATTACK
	learnset 16, SWIFT
	learnset 21, THUNDERSHOCK
	learnset 26, TRI_ATTACK
	learnset 32, AGILITY
	learnset 38, FLASH_CANNON
	learnset 44, THUNDERBOLT
	learnset 50, EXTREMESPEED
	learnset 57, ZAP_CANNON

	evos_attacks Rhyperior
	learnset 1, OUTRAGE ; Hammer Arm → HGSS tutor move ; evolution move
	learnset 1, POISON_JAB
	learnset 1, TACKLE
	learnset 1, MUD_SLAP ; Sand-Attack → similar move
	learnset 1, LEER ; Tail Whip → similar move
	learnset 3, HORN_ATTACK
	learnset 6, FURY_STRIKES ; Fury Attack → similar move
	learnset 9, SCARY_FACE
	learnset 13, MAGNITUDE ; Smack Down → egg move
	learnset 17, STOMP
	learnset 21, BULLDOZE
	learnset 25, ANCIENTPOWER ; Chip Away → HGSS tutor move
	learnset 29, ROCK_BLAST
	learnset 33, TAKE_DOWN ; Drill Run → Take Down
	learnset 37, STONE_EDGE ; Take Down → Stone Edge
	learnset 41, DOUBLE_EDGE ; Double Edge → event move
	learnset 48, EARTHQUAKE
	learnset 55, CLOSE_COMBAT ; Megahorn → new move
	learnset 62, MEGAHORN ; Horn Drill → Megahorn
	learnset 69, ROCK_SLIDE ; Rock Wrecker → similar move

	evos_attacks Tangrowth
	learnset 1, WRAP ; Constrict → similar move
	learnset 4, SLEEP_POWDER
	learnset 7, VINE_WHIP
	learnset 10, ABSORB
	learnset 14, POISONPOWDER
	learnset 17, PROTECT ; Bind → TM move
	learnset 20, GROWTH
	learnset 23, MEGA_DRAIN
	learnset 27, KNOCK_OFF
	learnset 30, STUN_SPORE
	learnset 33, HEALINGLIGHT ; Natural Gift → new move
	learnset 36, GIGA_DRAIN
	learnset 40, ANCIENTPOWER
	learnset 43, BODY_SLAM ; Slam → similar move
	learnset 46, PAIN_SPLIT ; Tickle → HGSS tutor move
	learnset 48, SWORDS_DANCE ; Wring Out → TM move
	learnset 50, BATON_PASS ; Grassy Terrain → new move
	learnset 53, POWER_WHIP

	evos_attacks Electivire
	learnset 1, CLOSE_COMBAT ; evolution move
	learnset 1, FIRE_PUNCH
	learnset 1, QUICK_ATTACK
	learnset 1, LEER
	learnset 5, THUNDERSHOCK
	learnset 8, LOW_KICK
	learnset 12, SWIFT
	learnset 15, BULK_UP ; Shock Wave → TM move
	learnset 19, THUNDER_WAVE
	learnset 22, KARATE_CHOP ; Electro Ball → egg move
	learnset 26, LIGHT_SCREEN
	learnset 29, THUNDERPUNCH
	learnset 36, SCREECH ; Discharge → Screech
	learnset 42, CROSS_CHOP ; Screech → new move
	learnset 49, THUNDERBOLT
	learnset 55, THUNDER
	learnset 62, GIGA_IMPACT

	evos_attacks Magmortar
	learnset 1, FLASH_CANNON ; evolution move
	learnset 1, THUNDERPUNCH
	learnset 1, HAZE ; Smog → new move
	learnset 1, LEER
	learnset 5, EMBER
	learnset 8, SMOKESCREEN
	learnset 12, FEINT_ATTACK
	learnset 15, FIRE_SPIN
	learnset 19, LOW_KICK ; Clear Smog → HGSS tutor move
	learnset 22, FLAME_CHARGE ; Flame Burst → TM move
	learnset 26, CONFUSE_RAY
	learnset 29, FIRE_PUNCH
	learnset 36, SUNNY_DAY ; Lava Plume → Sunny Day
	learnset 42, FOCUS_BLAST ; Sunny Day → TM move
	learnset 49, FLAMETHROWER
	learnset 55, FIRE_BLAST
	learnset 62, HYPER_BEAM

	evos_attacks Togekiss
	learnset 1, DISARM_VOICE ; evolution move
	learnset 1, HURRICANE ; Sky Attack → new move
	learnset 1, EXTREMESPEED
	learnset 1, AURA_SPHERE
	learnset 1, AIR_SLASH
	learnset 1, PLAY_ROUGH ; Sw/Sh move
	learnset 1, FUTURE_SIGHT ; Sw/Sh move

	evos_attacks Yanmega
	learnset 1, DRAGONBREATH ; evolution move
	learnset 1, NIGHT_SLASH
	learnset 1, TACKLE
	learnset 1, FORESIGHT
	learnset 1, BUG_BITE
	learnset 6, QUICK_ATTACK
	learnset 11, DOUBLE_TEAM
	learnset 14, SONIC_BOOM
	learnset 17, PROTECT ; Detect → similar move
	learnset 22, DRAGON_RAGE ; Supersonic → new move
	learnset 27, SUPERSONIC ; Uproar → Supersonic
	learnset 30, PURSUIT
if DEF(FAITHFUL)
	learnset 33, ANCIENTPOWER
else
	learnset 35, ANCIENTPOWER
endc
	learnset 38, SLASH ; Feint → Slash
	learnset 43, WING_ATTACK ; Slash → Wing Attack
	learnset 46, SCREECH
	learnset 49, U_TURN
	learnset 54, AIR_SLASH
	learnset 57, BUG_BUZZ
	learnset 62, FLY ; new move

	evos_attacks Leafeon
	learnset 1, GROWL
	learnset 1, TACKLE
	learnset 1, LEER ; Tail Whip → similar move
	learnset 1, RAZOR_LEAF ; evolution move
	learnset 5, MUD_SLAP ; Sand Attack → similar move
	learnset 9, DOUBLE_KICK ; Baby-Doll Eyes → LGPE move
	learnset 13, QUICK_ATTACK
	learnset 17, BITE ; Grass Whistle → new move
	learnset 20, ENERGY_BALL ; Magical Leaf → TM move
	learnset 25, GIGA_DRAIN
	learnset 29, SWORDS_DANCE
	learnset 33, HEALINGLIGHT ; Synthesis → similar move
	learnset 37, SEED_BOMB ; Sunny Day → tutor move
	learnset 41, DOUBLE_EDGE ; Last Resort → tutor move
	learnset 45, SUNNY_DAY ; Leaf Blade → Sunny Day

	evos_attacks Glaceon
	learnset 1, GROWL
	learnset 1, TACKLE
	learnset 1, LEER ; Tail Whip → similar move
	learnset 1, ICY_WIND ; evolution move
	learnset 5, MUD_SLAP ; Sand Attack → similar move
	learnset 9, DOUBLE_KICK ; Baby-Doll Eyes → LGPE move
	learnset 13, QUICK_ATTACK
	learnset 17, BITE
	learnset 20, ICE_SHARD ; Ice Fang → Ice Shard
	learnset 25, HAIL ; Ice Shard → Hail
	learnset 29, BARRIER
	learnset 33, MIRROR_COAT
	learnset 37, ICE_BEAM ; Hail → TM move
	learnset 41, DOUBLE_EDGE ; Last Resort → tutor move
	learnset 45, BLIZZARD

	evos_attacks Mamoswine
	learnset 1, ANCIENTPOWER
	learnset 1, PECK
	learnset 1, FORESIGHT ; Odor Sleuth → similar move
	learnset 5, BITE ; Mud Sport → egg move
	learnset 8, ICE_SHARD ; Powder Snow → Ice Shard
	learnset 11, MUD_SLAP
	learnset 14, ENDURE
	learnset 18, MAGNITUDE ; Mud Bomb → new move
	learnset 21, HAIL
	learnset 24, AVALANCHE ; Ice Fang → egg move
	learnset 28, TAKE_DOWN
	learnset 34, ROCK_BLAST ; Double Hit → Sw/Sh move
	learnset 37, BULLDOZE ; Mist → TM move
	learnset 41, THRASH
	learnset 46, EARTHQUAKE
	learnset 52, BLIZZARD
	learnset 58, SCARY_FACE

	evos_attacks PorygonZ
	learnset 1, TRICK_ROOM
	learnset 1, TACKLE
	learnset 1, CONVERSION
	learnset 1, NASTY_PLOT ; evolution move
	learnset 7, PSYBEAM
	learnset 12, AGILITY
	learnset 18, RECOVER
	learnset 23, GROWTH ; Magnet Rise → new move
	learnset 29, AURORA_BEAM ; Signal Beam → new move
	learnset 34, PAIN_SPLIT ; Embargo → HGSS tutor move
	learnset 40, BARRIER ; Discharge → event move
	learnset 45, THUNDERBOLT ; Lock-On → TM move
	learnset 50, TRI_ATTACK
	learnset 56, MIRROR_COAT ; Magic Coat → new move
	learnset 62, ZAP_CANNON
	learnset 67, HYPER_BEAM

	evos_attacks Sylveon
	learnset 1, GROWL
	learnset 1, TACKLE
	learnset 1, LEER ; Tail Whip → similar move
	learnset 1, DISARM_VOICE ; evolution move
	learnset 5, MUD_SLAP ; Sand Attack → similar move
	learnset 9, DOUBLE_KICK ; Baby-Doll Eyes → LGPE move
	learnset 13, QUICK_ATTACK
	learnset 17, SWIFT
	learnset 20, DRAINING_KISS
	learnset 25, SKILL_SWAP
	learnset 29, HEAL_BELL ; Misty Terrain → HGSS tutor move
	learnset 33, LIGHT_SCREEN
	learnset 37, MOONBLAST
	learnset 41, DOUBLE_EDGE ; Last Resort → tutor move
	learnset 45, PLAY_ROUGH ; Psych Up → new move

	evos_attacks Perrserker
	learnset 1, IRON_HEAD ; evolution move
	learnset 1, COUNTER ; Metal Burst → similar move
	learnset 1, PLAY_ROUGH ; Iron Defense → TR move
	learnset 1, ASTONISH ; Fake Out → new move
	learnset 1, GROWL
	learnset 1, HONE_CLAWS
	learnset 1, SCRATCH
	learnset 12, PAY_DAY
	learnset 16, METAL_CLAW
	learnset 20, PURSUIT ; Taunt → new move
	learnset 24, SWAGGER
	learnset 31, FURY_STRIKES
	learnset 36, SCREECH
	learnset 42, SLASH
	learnset 48, CRUNCH ; Metal Sound → TR move
	learnset 54, THRASH
	learnset 60, CLOSE_COMBAT ; TR move

	evos_attacks Cursola
	learnset 1, PERISH_SONG
	learnset 1, TACKLE
	learnset 1, DEFENSE_CURL ; Harden → similar move
	learnset 1, ASTONISH
	learnset 1, DISABLE
	learnset 15, HAZE ; Spite → egg move
	learnset 20, ANCIENTPOWER
	learnset 25, HEX
	learnset 30, CURSE
	learnset 35, GIGA_DRAIN ; Strength Sap → TM move
	learnset 40, POWER_GEM
	learnset 45, NIGHT_SHADE
	learnset 50, HYDRO_PUMP ; Grudge → TR move
	learnset 55, MIRROR_COAT

	evos_attacks SirfetchD
	learnset 1, CUT ; Fury Cutter → HM move
	learnset 1, COUNTER ; Iron Defense → egg move ; evolution move
	learnset 1, QUICK_ATTACK ; First Impression → egg move
	learnset 1, PECK
	learnset 1, MUD_SLAP ; Sand Attack → similar move
	learnset 1, LEER
if DEF(FAITHFUL)
	learnset 15, ROCK_SMASH
else
	learnset 15, REVERSAL ; Rock Smash → TM move
endc
	learnset 20, FEINT_ATTACK ; Brutal Swing → similar move
	learnset 25, PROTECT ; Detect → similar move
	learnset 30, KNOCK_OFF
	learnset 35, STEEL_WING ; Defog → TM move
if DEF(FAITHFUL)
	learnset 40, NIGHT_SLASH ; Brick Break → egg move
else
	learnset 40, ROCK_SMASH ; Brick Break
endc
	learnset 45, SWORDS_DANCE
	learnset 50, BODY_SLAM ; Slam → TR move
	learnset 55, POISON_JAB ; Leaf Blade → TR move
	learnset 60, CLOSE_COMBAT ; Final Gambit → TR move
	learnset 65, BRAVE_BIRD
	learnset 70, GIGA_IMPACT ; Meteor Assault → similar move

	evos_attacks MrMimeGalarian
	evo_data EVOLVE_LEVEL, 42, MR__RIME
	MrRimeEvosAttacks:
	learnset 1, RECOVER ; Slack Off → similar move
	learnset 1, ENCORE
	learnset 1, PROTECT
	learnset 1, LIGHT_SCREEN
	learnset 1, REFLECT
	learnset 1, SAFEGUARD
	learnset 1, DAZZLINGLEAM
	learnset 1, TACKLE ; Pound → similar move
	learnset 1, RAPID_SPIN
	learnset 1, BATON_PASS
	learnset 1, ICE_SHARD
	learnset 12, CONFUSION
	learnset 16, METRONOME ; Ally Switch → TR move
	learnset 20, ICY_WIND
	learnset 24, DOUBLE_KICK
	learnset 28, PSYBEAM
	learnset 32, HYPNOSIS
	learnset 36, MIRROR_COAT
	learnset 40, SUCKER_PUNCH
	learnset 44, ICE_BEAM ; Freeze-Dry → TR move
	learnset 48, PSYCHIC_M
	learnset 52, CONFUSE_RAY ; Teeter Dance → egg move

	evos_attacks Wyrdeer
	learnset 1, EXTRASENSORY ; evolution move
	learnset 1, TACKLE
	learnset 3, LEER
	learnset 7, ASTONISH
	learnset 10, HYPNOSIS
	learnset 13, STOMP
	learnset 16, MUD_SLAP ; Sand-Attack → similar move
	learnset 21, HEADBUTT ; Take Down → tutor move
	learnset 23, CONFUSE_RAY
	learnset 27, CALM_MIND
	learnset 33, TAKE_DOWN ; Role Play → Take Down
	learnset 38, ZEN_HEADBUTT
	learnset 43, THRASH ; Jump Kick → egg move
	learnset 49, SKILL_SWAP ; Imprison → tutor move
	learnset 55, HI_JUMP_KICK ; Captivate → new move
	learnset 60, MEGAHORN ; Me First → egg move
	learnset 65, DOUBLE_EDGE ; new move

	evos_attacks Kleavor
	learnset 1, ROCK_THROW ; evolution move
	learnset 1, QUICK_ATTACK
	learnset 1, LEER
	learnset 5, FOCUS_ENERGY
	learnset 9, PURSUIT
	learnset 13, FALSE_SWIPE
	learnset 17, AGILITY
	learnset 21, AERIAL_ACE
	learnset 25, BUG_BITE ; Fury Cutter → similar move
	learnset 29, SLASH
	learnset 33, GLARE ; Razor Wind → new move
	learnset 37, DEFENSE_CURL ; Stealth Rock → new move
	learnset 41, X_SCISSOR
	learnset 45, CRUNCH ; Night Slash → Prism tutor move
	learnset 49, CLOSE_COMBAT ; Double Hit → SV TM move
	learnset 50, STONE_EDGE ; Stone Axe → new move
	learnset 57, SWORDS_DANCE

	evos_attacks UrsalunaPlain
	learnset 1, BULLDOZE ; evolution move
	learnset 1, GUNK_SHOT ; HGSS tutor move
	learnset 1, THIEF ; Covet → TM move
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 1, LICK
	learnset 1, FOCUS_ENERGY ; Fake Tears → egg move
	learnset 8, FURY_STRIKES ; Fury Swipes → similar move
	learnset 15, FEINT_ATTACK
	learnset 22, BELLY_DRUM ; Sweet Scent → egg move
	learnset 25, PLAY_ROUGH ; Play Nice → egg move
	learnset 29, SLASH
	learnset 38, SCARY_FACE
	learnset 47, REST
	learnset 49, EARTHQUAKE ; High Horsepower → TM move
	learnset 58, THRASH
	learnset 67, CLOSE_COMBAT ; Hammer Arm → SV TM move
	learnset 76, DOUBLE_EDGE ; new move
	learnset 85, GUNK_SHOT ; SV TM move

	evos_attacks UrsalunaBloodmoon
	learnset 1, BULLDOZE ; evolution move
	learnset 1, GUNK_SHOT ; HGSS tutor move
	learnset 1, THIEF ; Covet → TM move
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 1, LICK
	learnset 1, HEALINGLIGHT ; Moonlight → similar move
	learnset 8, FURY_STRIKES ; Fury Swipes → similar move
	learnset 15, FEINT_ATTACK
	learnset 22, DEFENSE_CURL ; Harden → similar move
	learnset 25, SHADOW_BALL ; new move
	learnset 29, SLASH
	learnset 38, SCARY_FACE
	learnset 47, REST
	learnset 49, EARTH_POWER
	learnset 58, MOONBLAST
	learnset 67, FOCUS_BLAST ; Hammer Arm → SV TM move
	learnset 76, HYPER_BEAM ; Blood Moon → SV TM move
	learnset 85, GUNK_SHOT ; SV TM move

	evos_attacks Sneasler
	learnset 1, SCRATCH
	learnset 1, LEER
	learnset 1, BITE ; Taunt → egg move
	learnset 8, QUICK_ATTACK
	learnset 10, FEINT_ATTACK
	learnset 14, LOW_KICK ; Rock Smash → Low Kick
	learnset 16, FURY_STRIKES ; Fury Swipes → similar move
	learnset 20, AGILITY
	learnset 22, METAL_CLAW
	learnset 25, HONE_CLAWS
	learnset 28, POISON_JAB
	learnset 32, SCREECH
	learnset 35, SLASH
	learnset 40, SWORDS_DANCE
	learnset 44, X_SCISSOR ; Punishment → TM move
	learnset 47, CLOSE_COMBAT
	learnset 50, GUNK_SHOT ; SV TM move

	evos_attacks Overqwil
	learnset 1, AQUA_JET ; Water Gun → SV TM move
	learnset 1, SPIKES
	learnset 1, TACKLE
	learnset 1, POISON_STING
	learnset 5, DEFENSE_CURL ; Harden → TM move
	learnset 9, MINIMIZE
	learnset 13, PIN_MISSILE
	learnset 17, ROLLOUT
	learnset 21, TOXIC_SPIKES
	learnset 25, PAIN_SPLIT ; Stockpile + Spit Up → HGSS move tutor
	learnset 29, REVERSAL ; Revenge → Sw/Sh move
	learnset 33, WATER_PULSE ; Brine → TM move
	learnset 37, CRUNCH ; Dark Pulse → SV TM move
	learnset 41, TAKE_DOWN
	learnset 45, AQUA_TAIL
	learnset 49, POISON_JAB
	learnset 53, DESTINY_BOND
	learnset 57, EXPLOSION ; Self-Destruct → similar move
	learnset 60, DOUBLE_EDGE ; Fell Stinger → event move

	evos_attacks Dudunsparce
	learnset 1, RAGE
	learnset 1, DEFENSE_CURL
	learnset 3, ROLLOUT
	learnset 6, ASTONISH ; Spite → egg move
	learnset 8, PURSUIT
	learnset 11, SCREECH
	learnset 13, MUD_SLAP
	learnset 16, FURY_STRIKES ; Yawn → event move (Fury Attack)
	learnset 18, ANCIENTPOWER
	learnset 21, BODY_SLAM
	learnset 23, DRAGON_RAGE ; Drill Run → new move
	learnset 26, ROOST
	learnset 28, TAKE_DOWN
	learnset 31, DRAGON_DANCE ; Coil → new move
	learnset 33, DIG
	learnset 36, GLARE
	learnset 38, DOUBLE_EDGE
	learnset 41, EARTHQUAKE ; Endeavor → TM move
	learnset 43, AIR_SLASH
	learnset 46, HEX ; Dragon Rush → egg move
	learnset 48, ENDURE
	learnset 51, REVERSAL ; Flail → similar move
	learnset 53, HURRICANE
	learnset 56, HYPER_VOICE ; Boomburst → similar move
	learnset 58, OUTRAGE ; new move

	evos_attacks Clodsire
	learnset 1, MEGAHORN ; evolution move
	learnset 1, MUD_SLAP ; Mud Shot → similar move
	learnset 1, LEER ; Tail Whip → similar move
	learnset 5, TACKLE
	learnset 9, POISON_STING ; Poison Tail → similar move
	learnset 15, HEADBUTT ; Slam → tutor move
	learnset 19, RECOVER ; Mud Bomb → egg move
	learnset 24, AMNESIA
	learnset 31, BELLY_DRUM ; Yawn → event move
	learnset 36, EARTHQUAKE
	learnset 41, POISON_JAB
	learnset 48, TOXIC_SPIKES
	learnset 53, GUNK_SHOT ; Sludge Wave → similar move

	evos_attacks Annihilape
	learnset 1, SHADOW_CLAW ; Shadow Punch → similar move ; evolution move
	learnset 1, OUTRAGE
	learnset 1, RAGE
	learnset 1, SCRATCH
	learnset 1, LOW_KICK
	learnset 1, LEER
	learnset 1, FOCUS_ENERGY
	learnset 5, FURY_STRIKES ; Fury Swipes → similar move
	learnset 8, KARATE_CHOP
	learnset 12, PURSUIT
	learnset 15, SEISMIC_TOSS
	learnset 19, SWAGGER
	learnset 22, CROSS_CHOP
	learnset 26, REVERSAL ; Assurance → egg move
	learnset 30, FEINT_ATTACK ; Punishment → new move
	learnset 35, THRASH
	learnset 39, CLOSE_COMBAT
	learnset 44, SCREECH
	learnset 48, GUNK_SHOT ; Stomping Tantrum → HGSS tutor move
	learnset 53, OUTRAGE

	; Also terminates previous mon's learnset
	EggEvosAttacks:
	db -1 ; no more evolutions
	db -1 ; no more level-up moves
