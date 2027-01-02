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
	signature_move GOMAMON,    BUBBLE_BEAM,  ANIM_MARCHING_FISHES, "Marching Fishes"
	signature_move IKKAKUMON,  AQUA_TAIL,    OCTAZOOKA,            "Harpoon Torpedo"
	signature_move ZUDOMON,    THUNDERPUNCH, THUNDER,              "Vulcan's Hammer"
	signature_move VIKEMON,    BLIZZARD,     BLIZZARD,             "Arctic Blizzard"
	signature_move PLESIOMON,  WATER_PULSE,  HYPER_VOICE,          "Sorrow Blue"

	; Patamon's line
	signature_move PATAMON,    SWIFT,        AEROBLAST,            "Boom Bubble"
	signature_move ANGEMON,    EXTRASENSORY, ANIM_HAND_OF_FATE,    "Hand of Fate"
	signature_move MGNANGEMON, EXTRASENSORY, ANIM_GATE_OF_DESTINY, "Gate of Destiny"
	signature_move SERAPHIMON, EXTRASENSORY, AURA_SPHERE,          "Seven Heavens"

	; Salamon's line
	signature_move SALAMON,    DISARM_VOICE, DISARM_VOICE,         "Puppy Howling"
	signature_move GATOMON,    SLASH,        FURY_STRIKES,         "Lightning Paw"
	signature_move ANGEWOMON,  EXTRASENSORY, ANIM_CELESTIAL_ARROW, "Celestial Arrow"
	signature_move OPHANIMON,  EXTRASENSORY, ANIM_EDENS_JAVELIN,   "Eden's Javelin"
	signature_move HOLYDRAMON, DRAGON_PULSE, SACRED_FIRE,          "Holy Flame"

	; Veemon's line
	signature_move VEEMON,     TACKLE,       HEADBUTT,             "Vee Headbutt"
	signature_move EXVEEMON,   DRAGONBREATH, HYPER_BEAM,           "Vee Laser"
	signature_move VEEDRAMON,  DRAGONBREATH, FLAMETHROWER,         "V-Nova Blast"
	signature_move AEROVDRMON, DRAGON_PULSE, AIR_SLASH,            "V-Wing Blade"
	signature_move UVEEDRAMON, DRAGON_CLAW,  DRAGON_CLAW,          "Victory Sword"
	signature_move FLAMEDRMON, FIRE_PUNCH,   FIRE_PUNCH,           "Flaming Fist"
	signature_move RAIDRAMON,  THUNDERBOLT,  THUNDERBOLT,          "Barrage Jack"
	signature_move MAGNAMON,   FLASH_CANNON, EXPLOSION,            "Magna Explosion"

	; Wormmon's line
	signature_move WORMMON,    BUG_BITE,     STRING_SHOT,          "Silk Thread"
	signature_move STINGMON,   POISON_JAB,   POISON_JAB,           "Spiking Strike"
	signature_move SHADRAMON,  FIRE_PUNCH,   FLAMETHROWER,         "Flare Buster"
	signature_move DINOBEEMON, X_SCISSOR,    X_SCISSOR,            "Hell Masquerade"
	signature_move PAILDRAMON, DRAGON_PULSE, FLASH_CANNON,         "Desperado Blaster"
	signature_move IMPDRMONDM, DRAGON_PULSE, HYPER_BEAM,           "Positron Laser"
	signature_move IMPDRMONFM, DRAGON_PULSE, HYPER_BEAM,           "Giga Crusher"

	; Hawkmon's line
	signature_move HAWKMON,    AERIAL_ACE,   ANIM_FEATHER_STRIKE,  "Feather Strike"
	signature_move AQUILAMON,  WING_ATTACK,  MEGAHORN,             "Grand Horn"
	signature_move HALSEMON,   AIR_SLASH,    HURRICANE,            "Tempest Wing"
	signature_move SHURIMON,   NIGHT_SLASH,  ANIM_DOUBLE_STARS,    "Double Stars"
	signature_move SILPHYMON,  AIR_SLASH,    AEROBLAST,            "Dual Sonic"
	signature_move VALKYRIMON, AIR_SLASH,    AIR_SLASH,            "Fenrir Sword"

	; Armadillomon's line
	signature_move ARMDILOMON, RAPID_SPIN,   ROLLOUT,              "Diamond Shell"
	signature_move ANKYLOMON,  BULLDOZE,     BODY_SLAM,            "Megaton Press"
	signature_move DIGMON,     DIG,          ANIM_GOLD_RUSH,       "Gold Rush"
	signature_move SHAKKOUMON, EARTH_POWER,  ROCK_THROW,           "Clay Bomb"

	; Patamon's and Salamon's Armor forms
	signature_move PEGASUSMON, SWIFT,        SWIFT,                "Star Shower"
	signature_move NEFERTIMON, EXTRASENSORY, PSYBEAM,              "Cat's Eye Beam"

	; Guilmon's line
	signature_move GUILMON,    EMBER,        ANIM_PEPPER_BREATH,   "Pyro Sphere"
	signature_move GROWLMON,   SLASH,        SLASH,                "Dragon Slash"
	signature_move WRGROWLMON, FLASH_CANNON, ANIM_ATOMIC_BLASTER,  "Atomic Blaster"
	signature_move MEGIDRAMON, FLAMETHROWER, FIRE_BLAST,           "Megiddo Flame"
	signature_move GALLANTMON, IRON_HEAD,    ANIM_ROYAL_SABER,     "Royal Saber"

	; Terriermon's line
	signature_move TERRIERMON, GUST,         GUST,                 "Terrier Tornado"
	signature_move GARGOMON,   DIZZY_PUNCH,  DIZZY_PUNCH,          "Bunny Pummel"
	signature_move RAPIDMON,   TRI_ATTACK,   TRI_ATTACK,           "Tri Beam"
	signature_move RAPIDMON_A, FLASH_CANNON, ANIM_GOLDEN_TRIANGLE, "Golden Triangle"
	signature_move MGARGOMON,  FLASH_CANNON, ANIM_MEGA_BARRAGE,    "Mega Barrage"

	; Lopmon's line
	signature_move LOPMON,     ICY_WIND,     ICY_WIND,             "Blazing Ice"
	signature_move ENDIGOMON,  NIGHT_SLASH,  ANIM_CABLE_CRUSHER,   "Cable Crusher"
	signature_move ANTYLAMON,  NIGHT_SLASH,  NIGHT_SLASH,          "Bunny Blades"
	signature_move CHERUBIMON, DARK_PULSE,   ANIM_DARK_SPEAR,      "Dark Spear"

	; Renamon's line
	signature_move RENAMON,    PSYBEAM,      ANIM_DIAMOND_STORM,   "Diamond Storm"
	signature_move KYUBIMON,   EXTRASENSORY, WILL_O_WISP,          "Fox Tail Inferno"
	signature_move TAOMON,     EXTRASENSORY, ANIM_TALISMAN_OF_LIGHT, "Talisman of Light"
	signature_move SAKUYAMON,  EXTRASENSORY, ANIM_SPIRIT_STRIKE,   "Spirit Strike"

	; Impmon, and Cyberdramon's line
	signature_move IMPMON,     FEINT_ATTACK, EMBER,                "Bada Boom"
	signature_move STRKDRAMON, DRAGON_CLAW,  DRAGON_CLAW,          "Strike Claw"
	signature_move CYBRDRAMON, DRAGON_CLAW,  DRAGON_CLAW,          "Desolation Claw"

	; The Sovereigns
	signature_move AZULONGMON, THUNDERBOLT,  THUNDER,              "Lightning Whip"
	signature_move ZHUQIAOMON, FLAMETHROWER, FIRE_SPIN,            "Blazing Helix"
	signature_move EBONWUMON,  EARTH_POWER,  POWER_GEM,            "Black Hail"
	signature_move BAIHUMON,   ICE_PUNCH,    METAL_CLAW,           "Tekkousou"
	signature_move HANGLNGMON, DRAGON_PULSE, DRAGON_PULSE,         "Dragon Smash"

	; Devimon and Myotismon
	signature_move DMIDEVIMON, FEINT_ATTACK, ANIM_DEMI_DART,       "Demi Dart"
	signature_move DEVIMON,    NIGHT_SLASH,  SHADOW_CLAW,          "Touch of Evil"
	signature_move LADYDVIMON, NIGHT_SLASH,  ANIM_DARK_SPEAR,      "Darkness Spear"
	signature_move MYOTISMON,  NIGHT_SLASH,  ANIM_GRISLY_WING,     "Grisly Wing"
	signature_move PHANTOMON,  SHADOW_CLAW,  ANIM_SHADOW_SCYTHE,   "Shadow Scythe"
	signature_move MAMMOTHMON, ICE_BEAM,     ANIM_FREEZING_BREATH, "Tundra Breath"
	signature_move PARROTMON,  THUNDERBOLT,  THUNDER,              "Mjolnir Thunder"

	; Etemon and Datamon
	signature_move ETEMON,     DARK_PULSE,   SHADOW_BALL,          "Dark Network"
	signature_move MTLETEMON,  IRON_HEAD,    BULLET_PUNCH,         "Metal Punch"
	signature_move DATAMON,    THUNDERBOLT,  ZAP_CANNON,           "Digital Bomb"

	; The Dark Masters, Skullgreymon and Apocalymon
	signature_move SKLGREYMON, FLAMETHROWER, ANIM_GROUND_ZERO,     "Ground Zero"
	signature_move MTLSEADRMN, HYDRO_PUMP,   HYDRO_PUMP,           "River of Power"
	signature_move MCHNDRAMON, FLASH_CANNON, ANIM_GIGA_CANNON,     "Giga Cannon"
	signature_move APOCALYMON, SHADOW_BALL,  ANIM_DARKNESS_ZONE,   "Darkness Zone"

	; Keramon's line and Algomon
	signature_move KERAMON,    HEX,          HEX,                  "Crazy Giggle"
	signature_move KRYSALIMON, SHADOW_CLAW,  SHADOW_CLAW,          "Data Crusher"
	signature_move INFERMON,   SHADOW_BALL,  SHADOW_BALL,          "Network Grenade"
	signature_move DIABOROMON, SHADOW_BALL,  ANIM_WEB_WRECKER,     "Web Wrecker"
	signature_move ALGOMON,    DARK_PULSE,   DARK_PULSE,           "Terabyte Disaster"

	db 0 ; end
