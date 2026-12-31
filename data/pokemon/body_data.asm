MACRO body_data
	db \1 ; height
	dw \2 ; weight
	dn SHAPE_\3, BODY_COLOR_\4
ENDM

PokemonBodyData:
; entries correspond to constants/pokemon_constants.asm
	table_width BODY_DATA_SIZE
	body_data   3,   20, HEAD_LEGS,    GREEN  ; NYOKOMON
	body_data   2,   15, HEAD_BASE,    RED    ; PUNIMON
	body_data   2,   15, HEAD,         BLACK  ; BOTAMON
	body_data  14,  600, BIPEDAL_TAIL, RED    ; GUILMON
	body_data  28, 2400, BIPEDAL_TAIL, RED    ; GROWLMON
	body_data  30, 3000, BIPEDAL_TAIL, RED    ; TYRANNOMON
	body_data  20, 1100, QUADRUPED,    BLUE   ; GARURUMON
	body_data  24, 1500, BIPEDAL,      BLUE   ; WRGARURMON
	body_data  26, 2800, HEAD_ARMS,    PINK   ; SHELLMON
	body_data   4,   30, HEAD_BASE,    GREEN  ; MINOMON
	body_data   8,  100, INSECTOID,    GREEN  ; WORMMON
	body_data  19,  800, INSECTOID,    GREEN  ; STINGMON
	body_data   3,   30, HEAD_BASE,    YELLOW ; NYAROMON
	body_data   8,  150, INSECTOID,    RED    ; TENTOMON
	body_data  25, 1500, INSECTOID,    BLUE   ; KABUTRIMON
	body_data  40, 4500, INSECTOID,    RED    ; MKABUTRMON
	body_data  22,  750, MULTIWINGS,   WHITE  ; ANGEMON
	body_data  20, 1100, QUADRUPED,    YELLOW ; PEGASUSMON
	body_data   4,   45, HEAD_ARMS,    PINK   ; MOTIMON
	body_data   9,  200, BIPEDAL_TAIL, YELLOW ; GABUMON
	body_data   3,   30, QUADRUPED,    WHITE  ; TOKOMON
	body_data   6,   60, QUADRUPED,    YELLOW ; PATAMON
	body_data   9,  160, BIPEDAL,      GRAY   ; GAZIMON
	body_data  17,  850, BIPEDAL,      YELLOW ; ETEMON
	body_data   8,   90, BIPEDAL,      WHITE  ; GATOMON
	body_data  19,  500, MULTIWINGS,   WHITE  ; ANGEWOMON
	body_data  17,  800, QUADRUPED,    WHITE  ; NEFERTIMON
	body_data  42, 6500, QUADRUPED,    BROWN  ; MAMMOTHMON
	body_data  45, 4000, SERPENTINE,   BROWN  ; MEGADRAMON
	body_data  18, 1200, BIPEDAL,      GREEN  ; RAPIDMON
	body_data  28, 1300, BIPEDAL,      BROWN  ; ANTYLAMON
	body_data  24,  800, MULTIWINGS,   WHITE  ; MGNANGEMON
	body_data  35, 3000, INSECTOID,    BLACK  ; OKUWAMON
	body_data  36, 4200, BIPEDAL_TAIL, RED    ; WRGROWLMON
	body_data  45, 8500, BIPEDAL_TAIL, GRAY   ; MCHNDRAMON
	body_data  38, 4800, BIPEDAL_TAIL, GRAY   ; MTLTYRNMON
	body_data  38, 3400, INSECTOID,    BLACK  ; GKUWAGAMON
	body_data  21,  650, WINGS,        WHITE  ; VALKYRIMON
	body_data   6,   40, HEAD_ARMS,    WHITE  ; CANDLEMON
	body_data  19,  600, BIPEDAL,      YELLOW ; MERAMON
	body_data   4,   35, HEAD,         GRAY   ; PAGUMON
	body_data   6,   50, WINGS,        BLUE   ; DMIDEVIMON
	body_data  10,  250, BIPEDAL,      GREEN  ; GOBLIMON
	body_data  23, 1500, BIPEDAL,      GREEN  ; OGREMON
	body_data  42, 5000, INSECTOID,    YELLOW ; HKABUTRMON
	body_data   7,  120, BIPEDAL,      PURPLE ; MUSHROOMON
	body_data  35, 2000, WINGS,        RED    ; PHOENIXMON
	body_data   8,  110, INSECTOID,    YELLOW ; KUNEMON
	body_data  32, 4600, BIPEDAL,      WHITE  ; VIKEMON
	body_data  20,  550, BIPEDAL,      RED    ; ROSEMON
	body_data  26, 2600, BIPEDAL_TAIL, YELLOW ; WARGREYMON
	body_data  25, 2800, QUADRUPED,    BLUE   ; MTLGARURMN
	body_data  30, 3200, BIPEDAL,      WHITE  ; OMNIMON
	body_data  25, 1200, MULTIWINGS,   BLUE   ; SERAPHIMON
	body_data  50, 3800, SERPENTINE,   PINK   ; HOLYDRAMON
	body_data  23,  900, MULTIWINGS,   GREEN  ; OPHANIMON
	body_data  26, 2200, BIPEDAL,      RED    ; GALLANTMON
	body_data  15,  350, BIPEDAL,      YELLOW ; RENAMON
	body_data  18,  700, QUADRUPED,    YELLOW ; KYUBIMON
	body_data   7,  120, QUADRUPED,    GREEN  ; BETAMON
	body_data  21,  650, BIPEDAL,      YELLOW ; TAOMON
	body_data  20,  500, BIPEDAL,      YELLOW ; SAKUYAMON
	body_data  16,  450, BIPEDAL,      BLUE   ; WIZARDMON
	body_data  20,   10, HEAD_ARMS,    RED    ; PHANTOMON
	body_data  48, 9000, BIPEDAL,      GREEN  ; MGARGOMON
	body_data  50, 5800, SERPENTINE,   RED    ; MEGIDRAMON
	body_data  20, 1200, BIPEDAL_TAIL, RED    ; STRKDRAMON
	body_data  25, 2000, BIPEDAL_TAIL, BLACK  ; CYBRDRAMON
	body_data   5,   40, HEAD_BASE,    GREEN  ; LALAMON
	body_data  20, 2000, HEAD_ARMS,    BROWN  ; WOODMON
	body_data  45, 6000, HEAD_ARMS,    BROWN  ; CHERRYMON
	body_data  27, 1600, WINGS,        BLUE   ; UVEEDRAMON
	body_data  90, 5500, FINS,         BLUE   ; PLESIOMON
	body_data   8,  400, BIPEDAL,      GRAY   ; GOTSUMON
	body_data  24, 3500, QUADRUPED,    BLACK  ; MONOCROMON
	body_data  25, 4000, BIPEDAL,      BROWN  ; GOLEMON
	body_data  38, 5500, QUADRUPED,    BLACK  ; TRICERAMON
	body_data  36, 2000, BIPEDAL_TAIL, WHITE  ; SKLGREYMON
	body_data   6,  100, HEAD_LEGS,    PURPLE ; OTAMAMON
	body_data  15,  500, BIPEDAL,      GREEN  ; GEKOMON
	body_data   7,  180, HEAD,         GRAY   ; HAGURUMON
	body_data  18, 2200, BIPEDAL,      BROWN  ; GUARDROMON
	body_data  20, 2500, BIPEDAL,      GRAY   ; ANDROMON
	body_data  32, 3800, HEAD_ARMS,    RED    ; SHGNGKOMON
	body_data  36, 3000, BIPEDAL,      PURPLE ; CHERUBIMON
	body_data  40, 3000, TENTACLES,    GREEN  ; ALGOMON
	body_data 140, 9800, FINS,         BLUE   ; WHAMON
	body_data  10,  350, HEAD_ARMS,    GREEN  ; NUMEMON
	body_data  17, 1400, HEAD_ARMS,    BLUE   ; RAREMON
	body_data   9,  350, BIPEDAL,      GRAY   ; DATAMON
	body_data  18, 1900, BIPEDAL,      GRAY   ; MTLETEMON
	body_data   4,   30, TENTACLES,    BLUE   ; TSUMEMON
	body_data  14,   80, HEAD_ARMS,    BLUE   ; KERAMON
	body_data  16,  500, TENTACLES,    PURPLE ; KRYSALIMON
	body_data   7,  250, QUADRUPED,    YELLOW ; ARMDILOMON
	body_data   9,  180, QUADRUPED,    PURPLE ; TAPIRMON
	body_data  18, 1600, QUADRUPED,    BROWN  ; BOARMON
	body_data   7,  180, INSECTOID,    GRAY   ; CRABMON
	body_data  24, 1900, FINS,         GRAY   ; COELAMON
	body_data  30,  900, INSECTOID,    RED    ; INFERMON
	body_data  33, 1500, HEAD_ARMS,    PURPLE ; DIABOROMON
	body_data   3,   15, BIPEDAL,      PINK   ; CHUUMON
	body_data  15, 1200, INSECTOID,    YELLOW ; DIGMON
	body_data  32, 2700, QUADRUPED,    YELLOW ; SABRLEOMON
	body_data 110, 7800, SERPENTINE,   YELLOW ; MTLSEADRMN
	body_data  10,  400, HEAD_ARMS,    YELLOW ; SUKEMON
	body_data   6,  250, HEAD_BASE,    PINK   ; CORALMON
	body_data  30, 2100, TENTACLES,    WHITE  ; GESOMON
	body_data  19,  550, WINGS,        BLACK  ; LADYDVIMON
	body_data  22,  850, BIPEDAL,      RED    ; MYOTISMON
	body_data  37, 3500, MULTIWINGS,   BLUE   ; MRNKIMERAM
	body_data  70, 6600, MULTIBODY,    BLACK  ; APOCALYMON
	body_data  50,   10, TENTACLES,    WHITE  ; EATER
	body_data  18,  500, BIPEDAL,      GREEN  ; SHURIMON
	body_data  22,  800, BIPEDAL_TAIL, BROWN  ; KANGASKHAN
	body_data   4,   80, HEAD_BASE,    BLUE   ; HORSEA
	body_data  12,  250, HEAD_BASE,    BLUE   ; SEADRA
	body_data   7,  130, QUADRUPED,    GREEN  ; GIZAMON
	body_data  13,  390, FINS,         RED    ; SEAKING
	body_data   8,  345, HEAD_BASE,    BROWN  ; STARYU
	body_data  11,  800, HEAD_BASE,    PURPLE ; STARMIE
	body_data  13,  545, BIPEDAL,      PINK   ; MR__MIME
	body_data  24, 1400, INSECTOID,    RED    ; KUWAGAMON
	body_data  14,  406, BIPEDAL,      RED    ; JYNX
	body_data  11,  300, BIPEDAL_TAIL, YELLOW ; ELECTABUZZ
	body_data  13,  445, BIPEDAL_TAIL, RED    ; MAGMAR
	body_data  15,  550, BIPEDAL,      BROWN  ; PINSIR
	body_data  14,  884, QUADRUPED,    BROWN  ; TAUROS
	body_data   3,   10, FINS,         GREEN  ; SWIMMON
	body_data  65, 2350, SERPENTINE,   BLUE   ; GYARADOS
	body_data  80, 2500, SERPENTINE,   BLUE   ; SEADRAMON
	body_data   3,   40, HEAD,         PURPLE ; DITTO
	body_data   3,   65, QUADRUPED,    BROWN  ; EEVEE
	body_data  10,  290, QUADRUPED,    BLUE   ; VAPOREON
	body_data   8,  245, QUADRUPED,    YELLOW ; JOLTEON
	body_data   9,  250, QUADRUPED,    RED    ; FLAREON
	body_data  11,  300, WINGS,        BLUE   ; PORYMON
	body_data   4,   75, TENTACLES,    BLUE   ; OMANYTE
	body_data  10,  350, TENTACLES,    BLUE   ; OMASTAR
	body_data   5,  115, INSECTOID,    BROWN  ; KABUTO
	body_data  13,  405, BIPEDAL_TAIL, BROWN  ; KABUTOPS
	body_data  18,  590, WINGS,        PURPLE ; AERODACTYL
	body_data  21, 4600, BIPEDAL,      BLACK  ; SNORLAX
	body_data  60, 7500, MULTIBODY,    BLACK  ; MILENIUMON
	body_data  45, 3000, MULTIBODY,    PURPLE ; MMILENIUMN
	body_data  70, 8000, MULTIBODY,    BROWN  ; ZMILENIUMN
	body_data  18,   33, SERPENTINE,   BLUE   ; DRATINI
	body_data  40,  165, SERPENTINE,   BLUE   ; DRAGONAIR
	body_data  38, 3600, MULTIWINGS,   BROWN  ; KIMERAMON
	body_data  20, 1220, BIPEDAL_TAIL, PURPLE ; MEWTWO
	body_data   4,   40, BIPEDAL_TAIL, PINK   ; MEW
	body_data   3,   30, QUADRUPED,    GREEN  ; TANEMON
	body_data   9,  150, BIPEDAL,      GREEN  ; PALMON
	body_data  24, 1400, BIPEDAL,      GREEN  ; TOGEMON
	body_data   3,   40, HEAD,         PINK   ; KOROMON
	body_data   9,  200, BIPEDAL_TAIL, YELLOW ; AGUMON
	body_data  28, 2500, BIPEDAL_TAIL, YELLOW ; GREYMON
	body_data   3,   35, FINS,         BROWN  ; BUKAMON
	body_data   7,  140, QUADRUPED,    WHITE  ; GOMAMON
	body_data  25, 2600, QUADRUPED,    WHITE  ; IKKAKUMON
	body_data   3,   40, HEAD,         BROWN  ; TSUNOMON
	body_data   5,   60, QUADRUPED,    WHITE  ; SALAMON
	body_data   3,   25, WINGS,        PINK   ; POROMON
	body_data   8,  120, WINGS,        RED    ; HAWKMON
	body_data   3,   35, HEAD_BASE,    GREEN  ; GUMMYMON
	body_data   7,   90, BIPEDAL,      WHITE  ; TERRIERMON
	body_data   3,   35, HEAD_BASE,    BROWN  ; KOKOMON
	body_data   7,   90, BIPEDAL,      BROWN  ; LOPMON
	body_data  25,  900, BIPEDAL,      BLACK  ; DEVIMON
	body_data  23, 1600, BIPEDAL,      BROWN  ; ENDIGOMON
	body_data  35, 5200, BIPEDAL_TAIL, BROWN  ; ZUDOMON
	body_data  40, 4500, BIPEDAL_TAIL, YELLOW ; MTLGREYMON
	body_data  15,  600, BIPEDAL,      GREEN  ; GARGOMON
	body_data  14,  250, BIPEDAL,      GREEN  ; LILYMON
	body_data   4,   50, BIPEDAL,      BLUE   ; DEMIVEEMON
	body_data   9,  200, BIPEDAL,      BLUE   ; VEEMON
	body_data  30, 2200, BIPEDAL_TAIL, BLUE   ; VEEDRAMON
	body_data  26, 1800, BIPEDAL_TAIL, BLUE   ; EXVEEMON
	body_data  19,  900, BIPEDAL_TAIL, BLUE   ; FLAMEDRMON
	body_data  15, 1000, QUADRUPED,    BLACK  ; RAIDRAMON
	body_data  29, 2100, BIPEDAL_TAIL, BLUE   ; PAILDRAMON
	body_data  28, 1700, INSECTOID,    GREEN  ; DINOBEEMON
	body_data  60, 7000, QUADRUPED,    BLACK  ; IMPDRMONDM
	body_data  40, 4000, BIPEDAL,      BLUE   ; IMPDRMONFM
	body_data  22, 1800, BIPEDAL_TAIL, YELLOW ; MAGNAMON
	body_data  33, 2400, WINGS,        BLUE   ; AEROVDRMON
	body_data   3,   30, TENTACLES,    PINK   ; YOKOMON
	body_data   8,  110, WINGS,        PINK   ; BIYOMON
	body_data  22,  700, WINGS,        YELLOW ; BIRDRAMON
	body_data  33, 2300, WINGS,        RED    ; GARUDAMON
	body_data   3,   18, HEAD,         YELLOW ; SUNKERN
	body_data   8,   85, BIPEDAL,      YELLOW ; SUNFLORA
	body_data  12,  380, MULTIWINGS,   RED    ; YANMA
	body_data   4,   85, HEAD_LEGS,    BLUE   ; WOOPER
	body_data  14,  750, BIPEDAL_TAIL, BLUE   ; QUAGSIRE
	body_data   9,  265, QUADRUPED,    PURPLE ; ESPEON
	body_data  10,  270, QUADRUPED,    BLACK  ; UMBREON
	body_data   5,   21, WINGS,        BLACK  ; MURKROW
	body_data  20,  795, BIPEDAL_TAIL, PINK   ; SLOWKING
	body_data   7,   10, HEAD,         GRAY   ; MISDREAVUS
	body_data   5,   50, HEAD,         BLACK  ; UNOWN
	body_data  13,  285, HEAD_BASE,    BLUE   ; WOBBUFFET
	body_data  15,  415, QUADRUPED,    YELLOW ; GIRAFARIG
	body_data   5,   60, INSECTOID,    YELLOW ; FANBEEMON
	body_data  16,  700, INSECTOID,    YELLOW ; WASPMON
	body_data   5,   40, SERPENTINE,   WHITE  ; KUDAMON
	body_data  11,  648, WINGS,        PURPLE ; GLIGAR
	body_data  22, 3200, QUADRUPED,    YELLOW ; ANKYLOMON
	body_data   7,  140, QUADRUPED,    RED    ; ELECMON
	body_data  22, 1300, BIPEDAL,      YELLOW ; LEOMON
	body_data  21, 1500, FINS,         BLUE   ; SUBMARIMON
	body_data  14,  400, INSECTOID,    YELLOW ; HUNYBEEMON
	body_data  35, 5000, BIPEDAL,      WHITE  ; SHAKKOUMON
	body_data  18,  600, INSECTOID,    RED    ; SHADRAMON
	body_data  20,  700, WINGS,        WHITE  ; SILPHYMON
	body_data   7,   90, BIPEDAL,      PURPLE ; IMPMON
	body_data  25,  700, BIPEDAL,      YELLOW ; MONZAEMON
	body_data 100, 4000, SERPENTINE,   RED    ; MSEADRAMON
	body_data   8,  550, SERPENTINE,   RED    ; MAGCARGO
	body_data  20, 1800, BIPEDAL,      WHITE  ; FRIGIMON
	body_data  11,  558, QUADRUPED,    BROWN  ; PILOSWINE
	body_data   6,   50, INSECTOID,    PINK   ; CORSOLA
	body_data   6,  120, FINS,         GRAY   ; REMORAID
	body_data   9,  285, TENTACLES,    RED    ; OCTILLERY
	body_data   9,  160, WINGS,        RED    ; DELIBIRD
	body_data  21, 2200, WINGS,        PURPLE ; MANTINE
	body_data  17,  900, WINGS,        RED    ; HALSEMON
	body_data   6,  108, QUADRUPED,    BLACK  ; HOUNDOUR
	body_data  14,  350, QUADRUPED,    BLACK  ; HOUNDOOM
	body_data  18, 1520, HEAD_BASE,    BLUE   ; KINGDRA
	body_data   5,  335, QUADRUPED,    BLUE   ; PHANPY
	body_data  11, 1200, QUADRUPED,    GRAY   ; DONPHAN
	body_data  19,  900, WINGS,        PINK   ; WARPORYMON
	body_data  14,  712, QUADRUPED,    BROWN  ; STANTLER
	body_data  12,  580, BIPEDAL_TAIL, WHITE  ; SMEARGLE
	body_data   2,   10, HEAD_BASE,    BLUE   ; KURAMON
	body_data  14,  480, BIPEDAL_TAIL, BROWN  ; HITMONTOP
	body_data   9,  130, BIPEDAL,      GREEN  ; FLORAMON
	body_data  14,  450, HEAD_LEGS,    BROWN  ; KIWIMON
	body_data  34, 2600, WINGS,        GREEN  ; PARROTMON
	body_data  12,  755, BIPEDAL_TAIL, PINK   ; MILTANK
	body_data  15,  468, BIPEDAL,      PINK   ; BLISSEY
	body_data  19, 1780, QUADRUPED,    YELLOW ; RAIKOU
	body_data  21, 1980, QUADRUPED,    BROWN  ; ENTEI
	body_data  40, 4800, QUADRUPED,    WHITE  ; BAIHUMON
	body_data   6,  720, BIPEDAL_TAIL, GREEN  ; LARVITAR
	body_data  12, 1520, SERPENTINE,   GRAY   ; PUPITAR
	body_data  80, 9500, QUADRUPED,    GREEN  ; EBONWUMON
	body_data 150, 8000, SERPENTINE,   BLUE   ; AZULONGMON
	body_data  60, 5000, MULTIWINGS,   RED    ; ZHUQIAOMON
	body_data 120, 9000, QUADRUPED,    YELLOW ; HANGLNGMON
	body_data   2,   20, HEAD_LEGS,    BLUE   ; AZURILL
	body_data   6,  140, BIPEDAL_TAIL, BLUE   ; WYNAUT
	body_data  12,  203, BIPEDAL_TAIL, PURPLE ; AMBIPOM
	body_data   0,    0, HEAD,         RED    ; EGG
	body_data   0,    0, HEAD,         RED    ; $100
	body_data   9,   44, HEAD,         PURPLE ; MISMAGIUS
	body_data   9,  273, WINGS,        BLACK  ; HONCHKROW
	body_data   5,  150, HEAD_LEGS,    BROWN  ; BONSLY
	body_data   6,  130, BIPEDAL,      PINK   ; MIME_JR_
	body_data   6,  244, BIPEDAL,      PINK   ; HAPPINY
	body_data   6, 1050, BIPEDAL,      BLACK  ; MUNCHLAX
	body_data  10,  650, WINGS,        BLUE   ; MANTYKE
	body_data  11,  340, BIPEDAL_TAIL, BLACK  ; WEAVILE
	body_data  12, 1800, HEAD_ARMS,    GRAY   ; MAGNEZONE
	body_data  17, 1400, BIPEDAL,      PINK   ; LICKILICKY
	body_data  24, 2828, BIPEDAL_TAIL, GRAY   ; RHYPERIOR
	body_data  20, 1286, BIPEDAL,      BLUE   ; TANGROWTH
	body_data  18, 1386, BIPEDAL_TAIL, YELLOW ; ELECTIVIRE
	body_data  16,  680, BIPEDAL_TAIL, RED    ; MAGMORTAR
	body_data  15,  380, WINGS,        WHITE  ; TOGEKISS
	body_data  19,  515, MULTIWINGS,   GREEN  ; YANMEGA
	body_data  10,  255, QUADRUPED,    GREEN  ; LEAFEON
	body_data   8,  259, QUADRUPED,    BLUE   ; GLACEON
	body_data  20,  425, WINGS,        PURPLE ; GLISCOR
	body_data  25, 2910, QUADRUPED,    BROWN  ; MAMOSWINE
	body_data   9,  340, HEAD_ARMS,    RED    ; PORYGON_Z
	body_data  10,  235, QUADRUPED,    PINK   ; SYLVEON
	body_data   8,  280, BIPEDAL_TAIL, BROWN  ; PERRSERKER
	body_data  10,    4, HEAD_ARMS,    WHITE  ; CURSOLA
	body_data   8, 1170, WINGS,        WHITE  ; SIRFETCH_D
	body_data  15,  582, BIPEDAL,      PURPLE ; MR__RIME
	body_data  18,  951, QUADRUPED,    GRAY   ; WYRDEER
	body_data  18,  890, MULTIWINGS,   BROWN  ; KLEAVOR
	body_data  24, 2900, BIPEDAL_TAIL, BROWN  ; URSALUNA
	body_data  13,  430, BIPEDAL_TAIL, GRAY   ; SNEASLER
	body_data  25,  605, FINS,         BLACK  ; OVERQWIL
	body_data  36,  392, SERPENTINE,   YELLOW ; DUDUNSPARCE
	body_data  32, 1600, QUADRUPED,    YELLOW ; FARIGIRAF
	body_data  18, 2230, QUADRUPED,    BROWN  ; CLODSIRE
	body_data  12,  560, BIPEDAL_TAIL, GRAY   ; ANNIHILAPE
	assert_table_length NUM_SPECIES

	body_data  65, 2350, SERPENTINE,   RED    ; GYARADOS (GYARADOS_RED_FORM)

	body_data  22, 1370, BIPEDAL_TAIL, GRAY   ; MEWTWO (MEWTWO_ARMORED_FORM)

	body_data  45,  474, SERPENTINE,   YELLOW ; DUDUNSPARCE (DUDUNSPARCE_THREE_SEGMENT_FORM)

	body_data   4,   45, HEAD_ARMS,    PINK   ; MOTIMON (ALOLAN_FORM)
	body_data   9,  200, BIPEDAL_TAIL, YELLOW ; GABUMON (ALOLAN_FORM)
	body_data  19,  500, MULTIWINGS,   WHITE  ; ANGEWOMON (ALOLAN_FORM)
	body_data  17,  800, QUADRUPED,    WHITE  ; NEFERTIMON (ALOLAN_FORM)
	body_data  42, 6500, QUADRUPED,    BROWN  ; MAMMOTHMON (ALOLAN_FORM)
	body_data  38, 3400, INSECTOID,    BLACK  ; GKUWAGAMON (ALOLAN_FORM)
	body_data  21,  650, WINGS,        WHITE  ; VALKYRIMON (ALOLAN_FORM)
	body_data  20,  550, BIPEDAL,      RED    ; ROSEMON (ALOLAN_FORM)
	body_data  26, 2600, BIPEDAL_TAIL, YELLOW ; WARGREYMON (ALOLAN_FORM)
	body_data  25, 2800, QUADRUPED,    BLUE   ; MTLGARURMN (ALOLAN_FORM)
	body_data  30, 3200, BIPEDAL,      WHITE  ; OMNIMON (ALOLAN_FORM)
	body_data   8,  400, BIPEDAL,      GRAY   ; GOTSUMON (ALOLAN_FORM)
	body_data  24, 3500, QUADRUPED,    BLACK  ; MONOCROMON (ALOLAN_FORM)
	body_data  25, 4000, BIPEDAL,      BROWN  ; GOLEMON (ALOLAN_FORM)
	body_data  10,  350, HEAD_ARMS,    GREEN  ; NUMEMON (ALOLAN_FORM)
	body_data  17, 1400, HEAD_ARMS,    BLUE   ; RAREMON (ALOLAN_FORM)
	body_data  15, 1200, INSECTOID,    YELLOW ; DIGMON (ALOLAN_FORM)
	body_data 110, 7800, SERPENTINE,   YELLOW ; MTLSEADRMN (ALOLAN_FORM)

	body_data  25, 2800, QUADRUPED,    BLUE   ; MTLGARURMN (GALARIAN_FORM)
	body_data  38, 5500, QUADRUPED,    BLACK  ; TRICERAMON (GALARIAN_FORM)
	body_data  36, 2000, BIPEDAL_TAIL, WHITE  ; SKLGREYMON (GALARIAN_FORM)
	body_data   6,  100, HEAD_LEGS,    PURPLE ; OTAMAMON (GALARIAN_FORM)
	body_data  15,  500, BIPEDAL,      GREEN  ; GEKOMON (GALARIAN_FORM)
	body_data  20, 2500, BIPEDAL,      GRAY   ; ANDROMON (GALARIAN_FORM)
	body_data  22,  850, BIPEDAL,      RED    ; MYOTISMON (GALARIAN_FORM)
	body_data  14,  568, BIPEDAL,      WHITE  ; MR__MIME (GALARIAN_FORM)
	body_data  60, 7500, MULTIBODY,    BLACK  ; MILENIUMON (GALARIAN_FORM)
	body_data  45, 3000, MULTIBODY,    PURPLE ; MMILENIUMN (GALARIAN_FORM)
	body_data  70, 8000, MULTIBODY,    BROWN  ; ZMILENIUMN (GALARIAN_FORM)
	body_data  18,  795, BIPEDAL_TAIL, PINK   ; SLOWKING (GALARIAN_FORM)
	body_data   6,    5, INSECTOID,    WHITE  ; CORSOLA (GALARIAN_FORM)

	body_data  15,  350, BIPEDAL,      YELLOW ; RENAMON (HISUIAN_FORM)
	body_data  18,  700, QUADRUPED,    YELLOW ; KYUBIMON (HISUIAN_FORM)
	body_data  30,  900, INSECTOID,    RED    ; INFERMON (HISUIAN_FORM)
	body_data  33, 1500, HEAD_ARMS,    PURPLE ; DIABOROMON (HISUIAN_FORM)
	body_data  28, 2500, BIPEDAL_TAIL, YELLOW ; GREYMON (HISUIAN_FORM)
	body_data  21, 1500, FINS,         BLUE   ; SUBMARIMON (HISUIAN_FORM)
	body_data  20,  700, WINGS,        WHITE  ; SILPHYMON (HISUIAN_FORM)

	body_data   4,  110, HEAD_LEGS,    BROWN  ; WOOPER (PALDEAN_FORM)
	body_data  14, 1150, QUADRUPED,    BLACK  ; TAUROS (PALDEAN_FORM)
	body_data  14,  850, QUADRUPED,    BLACK  ; TAUROS (TAUROS_PALDEAN_FIRE_FORM)
	body_data  14, 1100, QUADRUPED,    BLACK  ; TAUROS (TAUROS_PALDEAN_WATER_FORM)

	body_data  27, 3330, BIPEDAL_TAIL, BROWN  ; URSALUNA (URSALUNA_BLOODMOON_FORM)

	assert_table_length NUM_EXT_POKEMON
