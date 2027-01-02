MACRO signature_move
; species, move, animation, name
	assert STRLEN(\4) < MOVE_NAME_LENGTH, "The name of a signature move is too long: " ++ \4
	assert STRFIND(\4, "@") == -1
	db .end\@ - .start\@
.start\@
	db \2
	dp \1
	dw \3
	rawchar \4, "@"
.end\@
ENDM

SignatureMoves:
; When one of these Digimon uses the move, it has its own name and animation.
; Everything else about the move stays the same, and TMs keep its regular name.
; Pick a move that the Digimon has soon after it gets to its stage.
; The animation can be that of any move. Names are those of the English dub.

	; Agumon's line
	signature_move AGUMON,     EMBER,        ANIM_PEPPER_BREATH,   "Pepper Breath"
	signature_move GREYMON,    FIRE_PUNCH,   ANIM_NOVA_BLAST,      "Nova Blast"
	signature_move MTLGREYMON, FLASH_CANNON, ANIM_GIGA_BLASTER,    "Giga Blaster"
	signature_move WARGREYMON, FLARE_BLITZ,  ANIM_TERRA_FORCE,     "Terra Force"

	; Gabumon's line
	signature_move GABUMON,    ICY_WIND,     ANIM_BLUE_BLASTER,    "Blue Blaster"
	signature_move GARURUMON,  ICY_WIND,     ANIM_HOWLING_BLASTER, "Howling Blaster"
	signature_move WRGARURMON, ICE_PUNCH,    ANIM_WOLF_CLAW,       "Wolf Claw"
	signature_move MTLGARURMN, ICE_BEAM,     ANIM_FREEZING_BREATH, "Freezing Breath"

	; Both
	signature_move OMNIMON,    HYPER_BEAM,   ANIM_SUPREME_CANNON,  "Supreme Cannon"

	; Biyomon's line
	signature_move BIYOMON,    FIRE_SPIN,    FIRE_SPIN,            "Spiral Twister"
	signature_move BIRDRAMON,  FLAMETHROWER, FLAMETHROWER,         "Meteor Wing"
	signature_move GARUDAMON,  AIR_SLASH,    SACRED_FIRE,          "Wing Blade"
	signature_move PHOENIXMON, FLAMETHROWER, SACRED_FIRE,          "Crimson Flame"

	; Tentomon's line
	signature_move TENTOMON,   SPARK,        THUNDERSHOCK,         "Super Shocker"
	signature_move KABUTRIMON, THUNDERPUNCH, ZAP_CANNON,           "Electro Shocker"
	signature_move MKABUTRMON, X_SCISSOR,    MEGAHORN,             "Horn Buster"
	signature_move HKABUTRMON, X_SCISSOR,    X_SCISSOR,            "Giga Scissor Claw"

	; Palmon's line
	signature_move PALMON,     ACID,         VINE_WHIP,            "Poison Ivy"
	signature_move TOGEMON,    SEED_BOMB,    PIN_MISSILE,          "Needle Spray"
	signature_move LILYMON,    ENERGY_BALL,  ENERGY_BALL,          "Flower Cannon"
	signature_move ROSEMON,    PETAL_DANCE,  POWER_WHIP,           "Thorn Whip"

	; Gomamon's line
	signature_move GOMAMON,    BUBBLE_BEAM,  SURF,                 "Marching Fishes"
	signature_move IKKAKUMON,  AQUA_TAIL,    OCTAZOOKA,            "Harpoon Torpedo"
	signature_move ZUDOMON,    THUNDERPUNCH, THUNDER,              "Vulcan's Hammer"
	signature_move VIKEMON,    BLIZZARD,     BLIZZARD,             "Arctic Blizzard"
	signature_move PLESIOMON,  WATER_PULSE,  HYPER_VOICE,          "Sorrow Blue"

	; Patamon's line
	signature_move PATAMON,    SWIFT,        AEROBLAST,            "Boom Bubble"
	signature_move ANGEMON,    EXTRASENSORY, DAZZLINGLEAM,         "Hand of Fate"
	signature_move MGNANGEMON, EXTRASENSORY, DAZZLINGLEAM,         "Gate of Destiny"
	signature_move SERAPHIMON, EXTRASENSORY, AURA_SPHERE,          "Seven Heavens"

	; Salamon's line
	signature_move SALAMON,    DISARM_VOICE, DISARM_VOICE,         "Puppy Howling"
	signature_move GATOMON,    SLASH,        FURY_STRIKES,         "Lightning Paw"
	signature_move ANGEWOMON,  EXTRASENSORY, DAZZLINGLEAM,         "Celestial Arrow"
	signature_move OPHANIMON,  EXTRASENSORY, DAZZLINGLEAM,         "Eden's Javelin"
	signature_move HOLYDRAMON, DRAGON_PULSE, SACRED_FIRE,          "Holy Flame"

	db 0 ; end
