MACRO body_data
	db \1 ; height
	dw \2 ; weight
	dn SHAPE_\3, BODY_COLOR_\4
ENDM

PokemonBodyData:
; entries correspond to constants/pokemon_constants.asm
	table_width BODY_DATA_SIZE
	body_data   7,   69, QUADRUPED,    GREEN  ; NYOKOMON
	body_data  10,  130, QUADRUPED,    GREEN  ; PUNIMON
	body_data  20, 1000, QUADRUPED,    GREEN  ; BOTAMON
	body_data   6,   85, BIPEDAL_TAIL, RED    ; GUILMON
	body_data  11,  190, BIPEDAL_TAIL, RED    ; GROWLMON
	body_data  17,  905, BIPEDAL_TAIL, RED    ; TYRANNOMON
	body_data   5,   90, BIPEDAL_TAIL, BLUE   ; GARURUMON
	body_data  10,  225, BIPEDAL_TAIL, BLUE   ; WRGARURMON
	body_data  16,  855, BIPEDAL_TAIL, BLUE   ; SHELLMON
	body_data   3,   29, INSECTOID,    GREEN  ; MINOMON
	body_data   7,   99, SERPENTINE,   GREEN  ; WORMMON
	body_data  11,  320, MULTIWINGS,   WHITE  ; STINGMON
	body_data   3,   32, INSECTOID,    BROWN  ; NYAROMON
	body_data   6,  100, SERPENTINE,   YELLOW ; TENTOMON
	body_data  10,  295, MULTIWINGS,   YELLOW ; KABUTRIMON
	body_data   3,   18, WINGS,        BROWN  ; MKABUTRMON
	body_data  11,  300, WINGS,        BROWN  ; ANGEMON
	body_data  15,  395, WINGS,        BROWN  ; PEGASUSMON
	body_data   3,   35, QUADRUPED,    PURPLE ; MOTIMON
	body_data   7,  185, QUADRUPED,    BROWN  ; GABUMON
	body_data   3,   20, WINGS,        BROWN  ; TOKOMON
	body_data  12,  380, WINGS,        BROWN  ; PATAMON
	body_data  20,   69, SERPENTINE,   PURPLE ; GAZIMON
	body_data  35,  650, SERPENTINE,   PURPLE ; ETEMON
	body_data   4,   60, QUADRUPED,    YELLOW ; GATOMON
	body_data   8,  300, BIPEDAL_TAIL, YELLOW ; ANGEWOMON
	body_data   6,  120, BIPEDAL_TAIL, YELLOW ; NEFERTIMON
	body_data  10,  295, BIPEDAL_TAIL, YELLOW ; MAMMOTHMON
	body_data   4,   70, QUADRUPED,    BLUE   ; MEGADRAMON
	body_data   8,  200, QUADRUPED,    BLUE   ; RAPIDMON
	body_data  13,  600, BIPEDAL_TAIL, BLUE   ; ANTYLAMON
	body_data   5,   90, QUADRUPED,    PURPLE ; MGNANGEMON
	body_data   9,  195, QUADRUPED,    PURPLE ; OKUWAMON
	body_data  14,  620, BIPEDAL_TAIL, PURPLE ; WRGROWLMON
	body_data   6,   75, BIPEDAL_TAIL, PINK   ; MCHNDRAMON
	body_data  13,  400, BIPEDAL_TAIL, PINK   ; MTLTYRNMON
	body_data   6,   99, QUADRUPED,    BROWN  ; GKUWAGAMON
	body_data  11,  199, QUADRUPED,    YELLOW ; VALKYRIMON
	body_data   5,   55, BIPEDAL,      PINK   ; CANDLEMON
	body_data  10,  120, BIPEDAL,      PINK   ; MERAMON
	body_data   8,   75, WINGS,        PURPLE ; PAGUMON
	body_data  16,  550, WINGS,        PURPLE ; DMIDEVIMON
	body_data   5,   54, HEAD_LEGS,    BLUE   ; GOBLIMON
	body_data   8,   86, BIPEDAL,      BLUE   ; OGREMON
	body_data  12,  186, BIPEDAL,      RED    ; HKABUTRMON
	body_data   3,   54, INSECTOID,    RED    ; MUSHROOMON
	body_data  10,  295, INSECTOID,    RED    ; PHOENIXMON
	body_data  10,  300, BIPEDAL,      PURPLE ; KUNEMON
	body_data  15,  125, MULTIWINGS,   PURPLE ; VIKEMON
	body_data   2,    8, HEAD_BASE,    BROWN  ; ROSEMON
	body_data   7,  333, MULTIBODY,    BROWN  ; WARGREYMON
	body_data   4,   42, QUADRUPED,    YELLOW ; MTLGARURMN
	body_data  10,  320, QUADRUPED,    YELLOW ; OMNIMON
	body_data   8,  196, BIPEDAL_TAIL, YELLOW ; SERAPHIMON
	body_data  17,  766, BIPEDAL_TAIL, BLUE   ; HOLYDRAMON
	body_data   5,  280, BIPEDAL_TAIL, BROWN  ; OPHANIMON
	body_data  10,  320, BIPEDAL_TAIL, BROWN  ; GALLANTMON
	body_data   7,  190, QUADRUPED,    BROWN  ; RENAMON
	body_data  19, 1550, QUADRUPED,    BROWN  ; KYUBIMON
	body_data   6,  124, HEAD_LEGS,    BLUE   ; BETAMON
	body_data  10,  200, BIPEDAL,      BLUE   ; TAOMON
	body_data  13,  540, BIPEDAL,      BLUE   ; SAKUYAMON
	body_data   9,  195, BIPEDAL_TAIL, BROWN  ; WIZARDMON
	body_data  13,  565, BIPEDAL_TAIL, BROWN  ; PHANTOMON
	body_data  15,  480, BIPEDAL,      BROWN  ; MGARGOMON
	body_data   8,  195, BIPEDAL_TAIL, GRAY   ; MEGIDRAMON
	body_data  15,  705, BIPEDAL,      GRAY   ; STRKDRAMON
	body_data  16, 1300, BIPEDAL,      GRAY   ; CYBRDRAMON
	body_data   7,   40, BIPEDAL,      GREEN  ; LALAMON
	body_data  10,   64, HEAD_BASE,    GREEN  ; WOODMON
	body_data  17,  155, HEAD_BASE,    GREEN  ; CHERRYMON
	body_data   9,  455, TENTACLES,    BLUE   ; UVEEDRAMON
	body_data  16,  550, TENTACLES,    BLUE   ; PLESIOMON
	body_data   4,  200, HEAD_ARMS,    BROWN  ; GOTSUMON
	body_data  10, 1050, BIPEDAL,      BROWN  ; MONOCROMON
	body_data  14, 3000, BIPEDAL,      BROWN  ; GOLEMON
	body_data  10,  300, QUADRUPED,    YELLOW ; TRICERAMON
	body_data  17,  950, QUADRUPED,    YELLOW ; SKLGREYMON
	body_data  12,  360, QUADRUPED,    PINK   ; OTAMAMON
	body_data  16,  785, BIPEDAL_TAIL, PINK   ; GEKOMON
	body_data   3,   60, HEAD_ARMS,    GRAY   ; HAGURUMON
	body_data  10,  600, MULTIBODY,    GRAY   ; GUARDROMON
	body_data   8,  150, WINGS,        BROWN  ; ANDROMON
	body_data  14,  392, HEAD_LEGS,    BROWN  ; SHGNGKOMON
	body_data  18,  852, HEAD_LEGS,    BROWN  ; CHERUBIMON
	body_data  11,  900, FINS,         WHITE  ; ALGOMON
	body_data  17, 1200, FINS,         WHITE  ; WHAMON
	body_data   9,  300, HEAD_ARMS,    PURPLE ; NUMEMON
	body_data  12,  300, HEAD_ARMS,    PURPLE ; RAREMON
	body_data   3,   40, HEAD,         PURPLE ; DATAMON
	body_data  15, 1325, HEAD,         PURPLE ; MTLETEMON
	body_data  13,    1, HEAD,         PURPLE ; TSUMEMON
	body_data  16,    1, HEAD_ARMS,    PURPLE ; KERAMON
	body_data  15,  405, BIPEDAL_TAIL, PURPLE ; KRYSALIMON
	body_data  88, 2100, SERPENTINE,   GRAY   ; ARMDILOMON
	body_data  10,  324, BIPEDAL,      YELLOW ; TAPIRMON
	body_data  16,  756, BIPEDAL,      YELLOW ; BOARMON
	body_data   4,   65, INSECTOID,    RED    ; CRABMON
	body_data  13,  600, INSECTOID,    RED    ; COELAMON
	body_data   5,  104, HEAD,         RED    ; INFERMON
	body_data  12,  666, HEAD,         RED    ; DIABOROMON
	body_data   4,   25, MULTIBODY,    PINK   ; CHUUMON
	body_data  20, 1200, HEAD_LEGS,    YELLOW ; DIGMON
	body_data   4,   65, BIPEDAL_TAIL, BROWN  ; SABRLEOMON
	body_data  10,  450, BIPEDAL_TAIL, BROWN  ; MTLSEADRMN
	body_data  15,  498, BIPEDAL,      BROWN  ; SUKEMON
	body_data  14,  502, BIPEDAL,      BROWN  ; CORALMON
	body_data  12,  655, BIPEDAL_TAIL, PINK   ; GESOMON
	body_data   6,   10, HEAD,         PURPLE ; LADYDVIMON
	body_data  12,   95, MULTIBODY,    PURPLE ; MYOTISMON
	body_data  10, 1150, QUADRUPED,    GRAY   ; MRNKIMERAM
	body_data  19, 1200, BIPEDAL_TAIL, GRAY   ; APOCALYMON
	body_data  11,  346, BIPEDAL_TAIL, PINK   ; EATER
	body_data  10,  350, HEAD_LEGS,    BLUE   ; SHURIMON
	body_data  22,  800, BIPEDAL_TAIL, BROWN  ; KANGASKHAN
	body_data   4,   80, HEAD_BASE,    BLUE   ; HORSEA
	body_data  12,  250, HEAD_BASE,    BLUE   ; SEADRA
	body_data   6,  150, FINS,         RED    ; GIZAMON
	body_data  13,  390, FINS,         RED    ; SEAKING
	body_data   8,  345, HEAD_BASE,    BROWN  ; STARYU
	body_data  11,  800, HEAD_BASE,    PURPLE ; STARMIE
	body_data  13,  545, BIPEDAL,      PINK   ; MR__MIME
	body_data  15,  560, MULTIWINGS,   GREEN  ; KUWAGAMON
	body_data  14,  406, BIPEDAL,      RED    ; JYNX
	body_data  11,  300, BIPEDAL_TAIL, YELLOW ; ELECTABUZZ
	body_data  13,  445, BIPEDAL_TAIL, RED    ; MAGMAR
	body_data  15,  550, BIPEDAL,      BROWN  ; PINSIR
	body_data  14,  884, QUADRUPED,    BROWN  ; TAUROS
	body_data   9,  100, FINS,         RED    ; SWIMMON
	body_data  65, 2350, SERPENTINE,   BLUE   ; GYARADOS
	body_data  25, 2200, FINS,         BLUE   ; SEADRAMON
	body_data   3,   40, HEAD,         PURPLE ; DITTO
	body_data   3,   65, QUADRUPED,    BROWN  ; EEVEE
	body_data  10,  290, QUADRUPED,    BLUE   ; VAPOREON
	body_data   8,  245, QUADRUPED,    YELLOW ; JOLTEON
	body_data   9,  250, QUADRUPED,    RED    ; FLAREON
	body_data   8,  365, HEAD_LEGS,    PINK   ; PORYMON
	body_data   4,   75, TENTACLES,    BLUE   ; OMANYTE
	body_data  10,  350, TENTACLES,    BLUE   ; OMASTAR
	body_data   5,  115, INSECTOID,    BROWN  ; KABUTO
	body_data  13,  405, BIPEDAL_TAIL, BROWN  ; KABUTOPS
	body_data  18,  590, WINGS,        PURPLE ; AERODACTYL
	body_data  21, 4600, BIPEDAL,      BLACK  ; SNORLAX
	body_data  17,  554, WINGS,        BLUE   ; MILENIUMON
	body_data  16,  526, WINGS,        YELLOW ; MMILENIUMN
	body_data  20,  600, WINGS,        YELLOW ; ZMILENIUMN
	body_data  18,   33, SERPENTINE,   BLUE   ; DRATINI
	body_data  40,  165, SERPENTINE,   BLUE   ; DRAGONAIR
	body_data  22, 2100, BIPEDAL_TAIL, BROWN  ; KIMERAMON
	body_data  20, 1220, BIPEDAL_TAIL, PURPLE ; MEWTWO
	body_data   4,   40, BIPEDAL_TAIL, PINK   ; MEW
	body_data   9,   64, QUADRUPED,    GREEN  ; TANEMON
	body_data  12,  158, QUADRUPED,    GREEN  ; PALMON
	body_data  18, 1005, QUADRUPED,    GREEN  ; TOGEMON
	body_data   5,   79, BIPEDAL,      YELLOW ; KOROMON
	body_data   9,  190, QUADRUPED,    YELLOW ; AGUMON
	body_data  17,  795, QUADRUPED,    YELLOW ; GREYMON
	body_data   6,   95, BIPEDAL_TAIL, BLUE   ; BUKAMON
	body_data  11,  250, BIPEDAL_TAIL, BLUE   ; GOMAMON
	body_data  23,  888, BIPEDAL_TAIL, BLUE   ; IKKAKUMON
	body_data   8,   60, QUADRUPED,    BROWN  ; TSUNOMON
	body_data  18,  325, QUADRUPED,    BROWN  ; SALAMON
	body_data   7,  212, WINGS,        BROWN  ; POROMON
	body_data  16,  408, WINGS,        BROWN  ; HAWKMON
	body_data  10,  108, WINGS,        RED    ; GUMMYMON
	body_data  14,  356, WINGS,        RED    ; TERRIERMON
	body_data   5,   85, INSECTOID,    GREEN  ; KOKOMON
	body_data  11,  335, INSECTOID,    RED    ; LOPMON
	body_data  18,  750, MULTIWINGS,   PURPLE ; DEVIMON
	body_data   5,  120, FINS,         BLUE   ; ENDIGOMON
	body_data  12,  225, FINS,         BLUE   ; ZUDOMON
	body_data   3,   20, QUADRUPED,    YELLOW ; MTLGREYMON
	body_data   3,   30, BIPEDAL_TAIL, PINK   ; GARGOMON
	body_data   3,   10, BIPEDAL,      PINK   ; LILYMON
	body_data   3,   15, BIPEDAL,      WHITE  ; DEMIVEEMON
	body_data   6,   32, BIPEDAL,      WHITE  ; VEEMON
	body_data   2,   20, WINGS,        GREEN  ; VEEDRAMON
	body_data  15,  150, WINGS,        GREEN  ; EXVEEMON
	body_data   6,   78, QUADRUPED,    WHITE  ; FLAMEDRMON
	body_data   8,  133, BIPEDAL_TAIL, PINK   ; RAIDRAMON
	body_data  14,  615, BIPEDAL_TAIL, YELLOW ; PAILDRAMON
	body_data   4,   58, BIPEDAL,      GREEN  ; DINOBEEMON
	body_data   4,   85, BIPEDAL_TAIL, BLUE   ; IMPDRMONDM
	body_data   8,  285, BIPEDAL_TAIL, BLUE   ; IMPDRMONFM
	body_data  12,  380, BIPEDAL,      BROWN  ; MAGNAMON
	body_data  11,  339, BIPEDAL,      GREEN  ; AEROVDRMON
	body_data   4,    5, BIPEDAL_TAIL, PINK   ; YOKOMON
	body_data   6,   10, BIPEDAL_TAIL, GREEN  ; BIYOMON
	body_data   8,   30, BIPEDAL_TAIL, BLUE   ; BIRDRAMON
	body_data   8,  115, BIPEDAL_TAIL, PURPLE ; GARUDAMON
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
	body_data   6,   72, HEAD,         GRAY   ; FANBEEMON
	body_data  12, 1258, HEAD,         PURPLE ; WASPMON
	body_data  15,  140, SERPENTINE,   YELLOW ; KUDAMON
	body_data  11,  648, WINGS,        PURPLE ; GLIGAR
	body_data  92, 4000, SERPENTINE,   GRAY   ; ANKYLOMON
	body_data   6,   78, BIPEDAL,      PINK   ; ELECMON
	body_data  14,  487, BIPEDAL_TAIL, PURPLE ; LEOMON
	body_data   5,   39, FINS,         GRAY   ; SUBMARIMON
	body_data  18, 1180, MULTIWINGS,   RED    ; HUNYBEEMON
	body_data   6,  205, INSECTOID,    YELLOW ; SHAKKOUMON
	body_data  15,  540, BIPEDAL,      BLUE   ; SHADRAMON
	body_data   9,  280, BIPEDAL_TAIL, BLACK  ; SILPHYMON
	body_data   6,   88, BIPEDAL_TAIL, BROWN  ; IMPMON
	body_data  18, 1258, BIPEDAL_TAIL, BROWN  ; MONZAEMON
	body_data   7,  350, SERPENTINE,   RED    ; MSEADRAMON
	body_data   8,  550, SERPENTINE,   RED    ; MAGCARGO
	body_data   4,   65, QUADRUPED,    BROWN  ; FRIGIMON
	body_data  11,  558, QUADRUPED,    BROWN  ; PILOSWINE
	body_data   6,   50, INSECTOID,    PINK   ; CORSOLA
	body_data   6,  120, FINS,         GRAY   ; REMORAID
	body_data   9,  285, TENTACLES,    RED    ; OCTILLERY
	body_data   9,  160, WINGS,        RED    ; DELIBIRD
	body_data  21, 2200, WINGS,        PURPLE ; MANTINE
	body_data  17,  505, WINGS,        GRAY   ; HALSEMON
	body_data   6,  108, QUADRUPED,    BLACK  ; HOUNDOUR
	body_data  14,  350, QUADRUPED,    BLACK  ; HOUNDOOM
	body_data  18, 1520, HEAD_BASE,    BLUE   ; KINGDRA
	body_data   5,  335, QUADRUPED,    BLUE   ; PHANPY
	body_data  11, 1200, QUADRUPED,    GRAY   ; DONPHAN
	body_data   6,  325, HEAD_LEGS,    RED    ; WARPORYMON
	body_data  14,  712, QUADRUPED,    BROWN  ; STANTLER
	body_data  12,  580, BIPEDAL_TAIL, WHITE  ; SMEARGLE
	body_data   7,  210, BIPEDAL,      PURPLE ; KURAMON
	body_data  14,  480, BIPEDAL_TAIL, BROWN  ; HITMONTOP
	body_data   4,   60, BIPEDAL,      PINK   ; FLORAMON
	body_data   6,  235, BIPEDAL,      YELLOW ; KIWIMON
	body_data   7,  214, BIPEDAL_TAIL, RED    ; PARROTMON
	body_data  12,  755, BIPEDAL_TAIL, PINK   ; MILTANK
	body_data  15,  468, BIPEDAL,      PINK   ; BLISSEY
	body_data  19, 1780, QUADRUPED,    YELLOW ; RAIKOU
	body_data  21, 1980, QUADRUPED,    BROWN  ; ENTEI
	body_data  20, 1870, QUADRUPED,    BLUE   ; BAIHUMON
	body_data   6,  720, BIPEDAL_TAIL, GREEN  ; LARVITAR
	body_data  12, 1520, SERPENTINE,   GRAY   ; PUPITAR
	body_data  20, 2020, BIPEDAL_TAIL, GREEN  ; EBONWUMON
	body_data  52, 2160, WINGS,        WHITE  ; AZULONGMON
	body_data  38, 1990, WINGS,        RED    ; ZHUQIAOMON
	body_data   6,   50, BIPEDAL,      GREEN  ; HANGLNGMON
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

	body_data   3,   35, QUADRUPED,    PURPLE ; MOTIMON (ALOLAN_FORM)
	body_data   7,  185, QUADRUPED,    BROWN  ; GABUMON (ALOLAN_FORM)
	body_data   8,  300, BIPEDAL_TAIL, YELLOW ; ANGEWOMON (ALOLAN_FORM)
	body_data   6,  120, BIPEDAL_TAIL, YELLOW ; NEFERTIMON (ALOLAN_FORM)
	body_data  10,  295, BIPEDAL_TAIL, YELLOW ; MAMMOTHMON (ALOLAN_FORM)
	body_data   6,   99, QUADRUPED,    BROWN  ; GKUWAGAMON (ALOLAN_FORM)
	body_data  11,  199, QUADRUPED,    YELLOW ; VALKYRIMON (ALOLAN_FORM)
	body_data   2,    8, HEAD_BASE,    BROWN  ; ROSEMON (ALOLAN_FORM)
	body_data   7,  333, MULTIBODY,    BROWN  ; WARGREYMON (ALOLAN_FORM)
	body_data   4,   42, QUADRUPED,    YELLOW ; MTLGARURMN (ALOLAN_FORM)
	body_data  10,  320, QUADRUPED,    YELLOW ; OMNIMON (ALOLAN_FORM)
	body_data   4,  200, HEAD_ARMS,    BROWN  ; GOTSUMON (ALOLAN_FORM)
	body_data  10, 1050, BIPEDAL,      BROWN  ; MONOCROMON (ALOLAN_FORM)
	body_data  14, 3000, BIPEDAL,      BROWN  ; GOLEMON (ALOLAN_FORM)
	body_data   9,  300, HEAD_ARMS,    PURPLE ; NUMEMON (ALOLAN_FORM)
	body_data  12,  300, HEAD_ARMS,    PURPLE ; RAREMON (ALOLAN_FORM)
	body_data  20, 1200, HEAD_LEGS,    YELLOW ; DIGMON (ALOLAN_FORM)
	body_data  10,  450, BIPEDAL_TAIL, BROWN  ; MTLSEADRMN (ALOLAN_FORM)

	body_data   4,   42, QUADRUPED,    YELLOW ; MTLGARURMN (GALARIAN_FORM)
	body_data  10,  300, QUADRUPED,    YELLOW ; TRICERAMON (GALARIAN_FORM)
	body_data  17,  950, QUADRUPED,    YELLOW ; SKLGREYMON (GALARIAN_FORM)
	body_data  12,  360, QUADRUPED,    PINK   ; OTAMAMON (GALARIAN_FORM)
	body_data  16,  785, BIPEDAL_TAIL, PINK   ; GEKOMON (GALARIAN_FORM)
	body_data   8,  150, WINGS,        BROWN  ; ANDROMON (GALARIAN_FORM)
	body_data  12,   95, MULTIBODY,    PURPLE ; MYOTISMON (GALARIAN_FORM)
	body_data  14,  568, BIPEDAL,      WHITE  ; MR__MIME (GALARIAN_FORM)
	body_data  17,  554, WINGS,        BLUE   ; MILENIUMON (GALARIAN_FORM)
	body_data  16,  526, WINGS,        YELLOW ; MMILENIUMN (GALARIAN_FORM)
	body_data  20,  600, WINGS,        YELLOW ; ZMILENIUMN (GALARIAN_FORM)
	body_data  18,  795, BIPEDAL_TAIL, PINK   ; SLOWKING (GALARIAN_FORM)
	body_data   6,    5, INSECTOID,    WHITE  ; CORSOLA (GALARIAN_FORM)

	body_data   7,  190, QUADRUPED,    BROWN  ; RENAMON (HISUIAN_FORM)
	body_data  19, 1550, QUADRUPED,    BROWN  ; KYUBIMON (HISUIAN_FORM)
	body_data   5,  104, HEAD,         RED    ; INFERMON (HISUIAN_FORM)
	body_data  12,  666, HEAD,         RED    ; DIABOROMON (HISUIAN_FORM)
	body_data  17,  795, QUADRUPED,    YELLOW ; GREYMON (HISUIAN_FORM)
	body_data   5,   39, FINS,         GRAY   ; SUBMARIMON (HISUIAN_FORM)
	body_data   9,  280, BIPEDAL_TAIL, BLACK  ; SILPHYMON (HISUIAN_FORM)

	body_data   4,  110, HEAD_LEGS,    BROWN  ; WOOPER (PALDEAN_FORM)
	body_data  14, 1150, QUADRUPED,    BLACK  ; TAUROS (PALDEAN_FORM)
	body_data  14,  850, QUADRUPED,    BLACK  ; TAUROS (TAUROS_PALDEAN_FIRE_FORM)
	body_data  14, 1100, QUADRUPED,    BLACK  ; TAUROS (TAUROS_PALDEAN_WATER_FORM)

	body_data  27, 3330, BIPEDAL_TAIL, BROWN  ; URSALUNA (URSALUNA_BLOODMOON_FORM)

	assert_table_length NUM_EXT_POKEMON
