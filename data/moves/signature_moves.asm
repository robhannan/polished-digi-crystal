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

	; Other Rookies
	signature_move MUSHROOMON, SPORE,        SPORE,                "Giggle Grenades"
	signature_move KUNEMON,    SPARK,        ANIM_ELECTRIC_THREAD, "Electric Thread"
	signature_move FANBEEMON,  POISON_JAB,   PIN_MISSILE,          "Gear Stinger"
	signature_move GAZIMON,    PURSUIT,      DIG,                  "Pitfall"
	signature_move HAGURUMON,  GYRO_BALL,    GYRO_BALL,            "Cog Crusher"
	signature_move ELECMON,    SPARK,        THUNDERBOLT,          "Sparkling Thunder"
	signature_move CANDLEMON,  EMBER,        EMBER,                "Lava Loogie"
	signature_move FLORAMON,   SLEEP_POWDER, SLEEP_POWDER,         "Rain of Pollen"
	signature_move GOBLIMON,   FEINT_ATTACK, MACH_PUNCH,           "Goblin Strike"
	signature_move LALAMON,    RAZOR_LEAF,   SEED_BOMB,            "Seed Blast"
	signature_move TAPIRMON,   PSYBEAM,      DREAM_EATER,          "Nightmare Syndrome"
	signature_move CHUUMON,    BITE,         BITE,                 "Crunchy Munchy"
	signature_move KUDAMON,    PSYBEAM,      DAZZLINGLEAM,         "Blinding Ray"
	signature_move GOTSUMON,   ROCK_BLAST,   ROCK_BLAST,           "Angry Rock"
	signature_move BETAMON,    SPARK,        THUNDERSHOCK,         "Electric Shock"
	signature_move OTAMAMON,   BUBBLE_BEAM,  BUBBLE_BEAM,          "Lullaby Bubble"
	signature_move CRABMON,    SLASH,        CUT,                  "Scissors Execution"
	signature_move GIZAMON,    RAPID_SPIN,   RAPID_SPIN,           "Spiral Edge"
	signature_move SWIMMON,    WATER_GUN,    WATER_GUN,            "Brine Pistol"
	signature_move CORALMON,   WATER_GUN,    WATER_GUN,            "Coral Pressure"

	; Porymon
	signature_move WARPORYMON, TRI_ATTACK,   ANIM_TERRA_TRI_ATTACK, "Terra Tri-Attack"

	; Insects
	signature_move KUWAGAMON,  X_SCISSOR,    X_SCISSOR,            "Scissor Claw"
	signature_move OKUWAMON,   X_SCISSOR,    ANIM_DUO_SCISSOR,     "Duo Scissor Claw"
	signature_move GKUWAGAMON, X_SCISSOR,    ANIM_DIMENSION_SCISSOR, "Dimension Scissor"
	signature_move WASPMON,    VOLT_SWITCH,  VOLT_SWITCH,          "Turbo Stinger"
	signature_move HUNYBEEMON, POISON_JAB,   POISON_JAB,           "Honey Stinger"

	; Dragons, beasts and plants
	signature_move TYRANNOMON, DRAGON_CLAW,  DRAGON_CLAW,          "Slash Claw"
	signature_move MTLTYRNMON, FLASH_CANNON, HYPER_BEAM,           "Nuclear Laser"
	signature_move MEGADRAMON, DRAGON_PULSE, ANIM_DARK_SIDE_ATTACK, "Dark Side Attack"
	signature_move LEOMON,     ROCK_SMASH,   ANIM_BEAST_KINGS_FIST, "Beast King's Fist"
	signature_move SABRLEOMON, ROCK_SMASH,   FURY_STRIKES,         "Howling Crusher"
	signature_move MERAMON,    FIRE_PUNCH,   FIRE_PUNCH,           "Burning Fist"
	signature_move KIWIMON,    SEED_BOMB,    SEED_BOMB,            "Blast Shot"
	signature_move OGREMON,    NIGHT_SLASH,  ANIM_PUMMEL_WHACK,    "Pummel Whack"
	signature_move WOODMON,    MEGA_DRAIN,   MEGA_DRAIN,           "Branch Drain"
	signature_move CHERRYMON,  SEED_BOMB,    ANIM_CHERRY_BOMB,     "Cherry Bomb"
	signature_move BOARMON,    FLAMETHROWER, FLAMETHROWER,         "Nose Blaster"
	signature_move MONOCROMON, ROCK_SLIDE,   FIRE_BLAST,           "Volcanic Strike"
	signature_move TRICERAMON, IRON_HEAD,    MEGAHORN,             "Tri-Horn Attack"
	signature_move FRIGIMON,   ICE_PUNCH,    ICE_PUNCH,            "Subzero Ice Punch"
	signature_move GOLEMON,    ROCK_SLIDE,   ANIM_ROCK_PUNCH,      "Rock Punch"

	; Machines and the undead
	signature_move GUARDROMON, FLASH_CANNON, ANIM_MEGA_BARRAGE,    "Guardian Barrage"
	signature_move ANDROMON,   FLASH_CANNON, ANIM_GATLING_ATTACK,  "Gatling Attack"
	signature_move NUMEMON,    TOXIC,        ANIM_POOP_TOSS,       "Nume-Sludge"
	signature_move SUKEMON,    POISON_JAB,   ANIM_POOP_TOSS,       "Poop Toss"
	signature_move RAREMON,    POISON_JAB,   SLUDGE_BOMB,          "Breath of Decay"
	signature_move MONZAEMON,  DIZZY_PUNCH,  ATTRACT,              "Hearts Attack"
	signature_move WIZARDMON,  THUNDERBOLT,  THUNDERBOLT,          "Thunder Blaster"

	; Water
	signature_move SHELLMON,   WATER_PULSE,  HYDRO_PUMP,           "Hydro Blaster"
	signature_move GEKOMON,    HYPER_VOICE,  HYPER_VOICE,          "Symphony Crusher"
	signature_move SHGNGKOMON, HYPER_VOICE,  HYPER_VOICE,          "Musical Fist"
	signature_move COELAMON,   IRON_HEAD,    PIN_MISSILE,          "Variable Darts"
	signature_move SEADRAMON,  ICE_BEAM,     ICE_BEAM,             "Ice Blast"
	signature_move MSEADRAMON, ICE_BEAM,     BLIZZARD,             "Mega Ice Blast"
	signature_move WHAMON,     WATER_PULSE,  WATERFALL,            "Jet Arrow"
	signature_move SUBMARIMON, WATER_PULSE,  ANIM_OXYGEN_TORPEDO,  "Oxygen Torpedo"
	signature_move GESOMON,    OCTAZOOKA,    OCTAZOOKA,            "Deadly Shade"
	signature_move MRNKIMERAM, AQUA_TAIL,    WHIRLPOOL,            "Poseidon Vortex"

	; The ??? Digimon
	signature_move KIMERAMON,  OBLIVION,     ANIM_HEAT_VIPER,      "Heat Viper"
	signature_move MILENIUMON, OBLIVION,     ANIM_TIME_UNLIMITED,  "Time Unlimited"
	signature_move MMILENIUMN, OBLIVION,     ANIM_DEATH_CRYSTAL,   "Death Crystal"
	signature_move ZMILENIUMN, OBLIVION,     ANIM_CHRONO_PARADOX,  "Chrono Paradox"
	signature_move EATER,      OBLIVION,     ANIM_VANQUISH_DRIVE,  "Vanquish Drive"

	db 0 ; end
