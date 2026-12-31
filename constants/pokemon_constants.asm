; pokemon ids
; indexes for (only species):
; - PokemonNames (see data/pokemon/names.asm)
; - PokemonCries (see data/pokemon/cries.asm)
; - AlphabeticalPokedexOrder (see data/pokemon/dex_order_alpha.asm)
; - NewPokedexOrder (see data/pokemon/dex_order_new.asm)
; - ValidPokemonLevels (see data/pokemon/valid_levels.asm)
; indexes for (species + non-cosmetic variants):
; - BaseData (see data/pokemon/base_stats.asm)
; - EvosAttacksPointers (see data/pokemon/evos_attacks_pointers.asm)
; - EggSpeciesMovesPointers (see data/pokemon/egg_move_pointers.asm)
; - EvolutionMoves (see data/pokemon/evolution_moves.asm)
; - PokemonBodyData (see data/pokemon/body_data.asm)
; - PokemonPalettes (see data/pokemon/palettes.asm)
; - PokedexDataPointerTable (see data/pokemon/dex_entry_pointers.asm)
; - FootprintPointers (see data/pokemon/footprint_pointers.asm)
; indexes for (species + all variants):
; - MiniIconPointers (see data/pokemon/mini_icon_pointers.asm)
; - OverworldMonIconColors (see data/pokemon/overworld_icon_pals.asm)
; - PokemonPicPointers (see data/pokemon/pic_pointers.asm)
; - PokemonPicSizes (see data/pokemon/pic_sizes.asm)
; - AnimationPointers (see gfx/pokemon/anim_pointers.asm)
; - AnimationIdlePointers (see gfx/pokemon/extra_pointers.asm)
; - BitmasksPointers (see gfx/pokemon/bitmask_pointers.asm)
	const_def 1
	const NYOKOMON   ; 01
	const PUNIMON    ; 02
	const BOTAMON    ; 03
	const GUILMON    ; 04
	const GROWLMON   ; 05
	const TYRANNOMON ; 06
	const GARURUMON  ; 07
	const WRGARURMON ; 08
	const SHELLMON   ; 09
	const MINOMON    ; 0a
	const WORMMON    ; 0b
	const STINGMON   ; 0c
	const NYAROMON   ; 0d
	const TENTOMON   ; 0e
	const KABUTRIMON ; 0f
	const MKABUTRMON ; 10
	const ANGEMON    ; 11
	const PEGASUSMON ; 12
	const MOTIMON    ; 13
	const GABUMON    ; 14
	const TOKOMON    ; 15
	const PATAMON    ; 16
	const GAZIMON    ; 17
	const ETEMON     ; 18
	const GATOMON    ; 19
	const ANGEWOMON  ; 1a
	const NEFERTIMON ; 1b
	const MAMMOTHMON ; 1c
	const MEGADRAMON ; 1d
	const RAPIDMON   ; 1e
	const ANTYLAMON  ; 1f
	const MGNANGEMON ; 20
	const OKUWAMON   ; 21
	const WRGROWLMON ; 22
	const MCHNDRAMON ; 23
	const MTLTYRNMON ; 24
	const GKUWAGAMON ; 25
	const VALKYRIMON ; 26
	const CANDLEMON  ; 27
	const MERAMON    ; 28
	const PAGUMON    ; 29
	const DMIDEVIMON ; 2a
	const GOBLIMON   ; 2b
	const OGREMON    ; 2c
	const HKABUTRMON ; 2d
	const MUSHROOMON ; 2e
	const PHOENIXMON ; 2f
	const KUNEMON    ; 30
	const VIKEMON    ; 31
	const ROSEMON    ; 32
	const WARGREYMON ; 33
	const MTLGARURMN ; 34
	const OMNIMON    ; 35
	const SERAPHIMON ; 36
	const HOLYDRAMON ; 37
	const OPHANIMON  ; 38
	const GALLANTMON ; 39
	const RENAMON    ; 3a
	const KYUBIMON   ; 3b
	const BETAMON    ; 3c
	const TAOMON     ; 3d
	const SAKUYAMON  ; 3e
	const WIZARDMON  ; 3f
	const PHANTOMON  ; 40
	const MGARGOMON  ; 41
	const MEGIDRAMON ; 42
	const STRKDRAMON ; 43
	const CYBRDRAMON ; 44
	const LALAMON    ; 45
	const WOODMON    ; 46
	const CHERRYMON  ; 47
	const UVEEDRAMON ; 48
	const PLESIOMON  ; 49
	const GOTSUMON   ; 4a
	const MONOCROMON ; 4b
	const GOLEMON    ; 4c
	const TRICERAMON ; 4d
	const SKLGREYMON ; 4e
	const OTAMAMON   ; 4f
	const GEKOMON    ; 50
	const HAGURUMON  ; 51
	const GUARDROMON ; 52
	const ANDROMON   ; 53
	const SHGNGKOMON ; 54
	const CHERUBIMON ; 55
	const ALGOMON    ; 56
	const WHAMON     ; 57
	const NUMEMON    ; 58
	const RAREMON    ; 59
	const DATAMON    ; 5a
	const MTLETEMON  ; 5b
	const TSUMEMON   ; 5c
	const KERAMON    ; 5d
	const KRYSALIMON ; 5e
	const ARMDILOMON ; 5f
	const TAPIRMON   ; 60
	const BOARMON    ; 61
	const CRABMON    ; 62
	const COELAMON   ; 63
	const INFERMON   ; 64
	const DIABOROMON ; 65
	const CHUUMON    ; 66
	const DIGMON     ; 67
	const SABRLEOMON ; 68
	const MTLSEADRMN ; 69
	const SUKEMON    ; 6a
	const CORALMON   ; 6b
	const GESOMON    ; 6c
	const LADYDVIMON ; 6d
	const MYOTISMON  ; 6e
	const MRNKIMERAM ; 6f
	const APOCALYMON ; 70
	const EATER      ; 71
	const SHURIMON   ; 72
	const AQUILAMON  ; 73
	const HORSEA     ; 74
	const SEADRA     ; 75
	const GIZAMON    ; 76
	const SEAKING    ; 77
	const STARYU     ; 78
	const STARMIE    ; 79
	const MR__MIME   ; 7a
	const KUWAGAMON  ; 7b
	const JYNX       ; 7c
	const ELECTABUZZ ; 7d
	const MAGMAR     ; 7e
	const PINSIR     ; 7f
	const TAUROS     ; 80
	const SWIMMON    ; 81
	const GYARADOS   ; 82
	const SEADRAMON  ; 83
	const DITTO      ; 84
	const EEVEE      ; 85
	const VAPOREON   ; 86
	const JOLTEON    ; 87
	const FLAREON    ; 88
	const PORYMON    ; 89
	const OMANYTE    ; 8a
	const OMASTAR    ; 8b
	const KABUTO     ; 8c
	const KABUTOPS   ; 8d
	const AERODACTYL ; 8e
	const SNORLAX    ; 8f
	const MILENIUMON ; 90
	const MMILENIUMN ; 91
	const ZMILENIUMN ; 92
	const DRATINI    ; 93
	const DRAGONAIR  ; 94
	const KIMERAMON  ; 95
	const MEWTWO     ; 96
	const MEW        ; 97
	const TANEMON    ; 98
	const PALMON     ; 99
	const TOGEMON    ; 9a
	const KOROMON    ; 9b
	const AGUMON     ; 9c
	const GREYMON    ; 9d
	const BUKAMON    ; 9e
	const GOMAMON    ; 9f
	const IKKAKUMON  ; a0
	const TSUNOMON   ; a1
	const SALAMON    ; a2
	const POROMON    ; a3
	const HAWKMON    ; a4
	const GUMMYMON   ; a5
	const TERRIERMON ; a6
	const KOKOMON    ; a7
	const LOPMON     ; a8
	const DEVIMON    ; a9
	const ENDIGOMON  ; aa
	const ZUDOMON    ; ab
	const MTLGREYMON ; ac
	const GARGOMON   ; ad
	const LILYMON    ; ae
	const DEMIVEEMON ; af
	const VEEMON     ; b0
	const VEEDRAMON  ; b1
	const EXVEEMON   ; b2
	const FLAMEDRMON ; b3
	const RAIDRAMON  ; b4
	const PAILDRAMON ; b5
	const DINOBEEMON ; b6
	const IMPDRMONDM ; b7
	const IMPDRMONFM ; b8
	const MAGNAMON   ; b9
	const AEROVDRMON ; ba
	const YOKOMON    ; bb
	const BIYOMON    ; bc
	const BIRDRAMON  ; bd
	const GARUDAMON  ; be
	const SUNKERN    ; bf
	const SUNFLORA   ; c0
	const YANMA      ; c1
	const WOOPER     ; c2
	const QUAGSIRE   ; c3
	const ESPEON     ; c4
	const UMBREON    ; c5
	const MURKROW    ; c6
	const SLOWKING   ; c7
	const MISDREAVUS ; c8
	const UNOWN      ; c9
	const WOBBUFFET  ; ca
	const GIRAFARIG  ; cb
	const FANBEEMON  ; cc
	const WASPMON    ; cd
	const KUDAMON    ; ce
	const GLIGAR     ; cf
	const ANKYLOMON  ; d0
	const ELECMON    ; d1
	const LEOMON     ; d2
	const SUBMARIMON ; d3
	const HUNYBEEMON ; d4
	const SHAKKOUMON ; d5
	const SHADRAMON  ; d6
	const SILPHYMON  ; d7
	const IMPMON     ; d8
	const MONZAEMON  ; d9
	const MSEADRAMON ; da
	const MAGCARGO   ; db
	const FRIGIMON   ; dc
	const PILOSWINE  ; dd
	const CORSOLA    ; de
	const REMORAID   ; df
	const OCTILLERY  ; e0
	const DELIBIRD   ; e1
	const MANTINE    ; e2
	const HALSEMON   ; e3
	const HOUNDOUR   ; e4
	const HOUNDOOM   ; e5
	const KINGDRA    ; e6
	const PHANPY     ; e7
	const DONPHAN    ; e8
	const WARPORYMON ; e9
	const STANTLER   ; ea
	const SMEARGLE   ; eb
	const KURAMON    ; ec
	const HITMONTOP  ; ed
	const FLORAMON   ; ee
	const KIWIMON    ; ef
	const PARROTMON  ; f0
	const MILTANK    ; f1
	const BLISSEY    ; f2
	const RAIKOU     ; f3
	const ENTEI      ; f4
	const BAIHUMON   ; f5
	const LARVITAR   ; f6
	const PUPITAR    ; f7
	const EBONWUMON  ; f8
	const AZULONGMON ; f9
	const ZHUQIAOMON ; fa
	const HANGLNGMON ; fb
	const AZURILL    ; fc
	const WYNAUT     ; fd
	const AMBIPOM    ; fe
	const EGG        ; ff
	const_skip       ; 100 is unused
	const MISMAGIUS  ; 101
	const HONCHKROW  ; 102
	const BONSLY     ; 103
	const MIME_JR_   ; 104
	const HAPPINY    ; 105
	const MUNCHLAX   ; 106
	const MANTYKE    ; 107
	const WEAVILE    ; 108
	const MAGNEZONE  ; 109
	const RAPIDMON_A ; 10a
	const RHYPERIOR  ; 10b
	const TANGROWTH  ; 10c
	const ELECTIVIRE ; 10d
	const MAGMORTAR  ; 10e
	const TOGEKISS   ; 10f
	const YANMEGA    ; 110
	const LEAFEON    ; 111
	const GLACEON    ; 112
	const GLISCOR    ; 113
	const MAMOSWINE  ; 114
	const PORYGON_Z  ; 115
	const SYLVEON    ; 116
	const PERRSERKER ; 117
	const CURSOLA    ; 118
	const SIRFETCH_D ; 119
	const MR__RIME   ; 11a
	const WYRDEER    ; 11b
	const KLEAVOR    ; 11c
	const URSALUNA   ; 11d
	const SNEASLER   ; 11e
	const OVERQWIL   ; 11f
	const DUDUNSPARCE ; 120
	const FARIGIRAF  ; 121
	const CLODSIRE   ; 122
	const ANNIHILAPE ; 123
DEF NUM_SPECIES EQU const_value - 1 ; 123
DEF NUM_POKEMON EQU NUM_SPECIES - (2 * HIGH(NUM_SPECIES)) ; 121

DEF CANCEL EQU -1

; form values
; related to:
; - CosmeticSpeciesAndFormTable (see data/pokemon/variant_forms.asm)
; - ValidVariantRanges (see data/pokemon/valid_variants.asm)

MACRO ext_const_def
	if _NARG >= 1
		def ext_const_value = \1
	else
		def ext_const_value = 0
	endc
	if _NARG >= 2
		DEF \2 EQU ext_const_value
		redef ext_const_value += const_inc
	endc
ENDM

MACRO ext_const
	const_skip
	DEF \1 EQU ext_const_value
	redef ext_const_value += const_inc
ENDM

DEF NO_FORM EQU 0
DEF PLAIN_FORM EQU 1

DEF FIRST_COSMETIC_FORM_MON EQU const_value ; 124

; unown
	ext_const_def 1, UNOWN_A_FORM    ;     (01)
	ext_const UNOWN_B_FORM           ; 124 (02)
	ext_const UNOWN_C_FORM           ; 125 (03)
	ext_const UNOWN_D_FORM           ; 126 (04)
	ext_const UNOWN_E_FORM           ; 127 (05)
	ext_const UNOWN_F_FORM           ; 128 (06)
	ext_const UNOWN_G_FORM           ; 129 (07)
	ext_const UNOWN_H_FORM           ; 12a (08)
	ext_const UNOWN_I_FORM           ; 12b (09)
	ext_const UNOWN_J_FORM           ; 12c (0a)
	ext_const UNOWN_K_FORM           ; 12d (0b)
	ext_const UNOWN_L_FORM           ; 12e (0c)
	ext_const UNOWN_M_FORM           ; 12f (0d)
	ext_const UNOWN_N_FORM           ; 130 (0e)
	ext_const UNOWN_O_FORM           ; 131 (0f)
	ext_const UNOWN_P_FORM           ; 132 (10)
	ext_const UNOWN_Q_FORM           ; 133 (11)
	ext_const UNOWN_R_FORM           ; 134 (12)
	ext_const UNOWN_S_FORM           ; 135 (13)
	ext_const UNOWN_T_FORM           ; 136 (14)
	ext_const UNOWN_U_FORM           ; 137 (15)
	ext_const UNOWN_V_FORM           ; 138 (16)
	ext_const UNOWN_W_FORM           ; 139 (17)
	ext_const UNOWN_X_FORM           ; 13a (18)
	ext_const UNOWN_Y_FORM           ; 13b (19)
	ext_const UNOWN_Z_FORM           ; 13c (1a)
	ext_const UNOWN_EXCLAMATION_FORM ; 13d (1b)
	ext_const UNOWN_QUESTION_FORM    ; 13e (1c)
DEF NUM_UNOWN EQU ext_const_value - 1

; arbok
	ext_const_def 1, ARBOK_JOHTO_FORM ; (1)
	ext_const ARBOK_KANTO_FORM    ; 13f (2)
	ext_const ARBOK_ORANGE_FORM   ; 140 (3)
	ext_const ARBOK_KOGA_FORM     ; 141 (4)
	ext_const ARBOK_AGATHA_FORM   ; 142 (5)
	ext_const ARBOK_ARIANA_FORM   ; 143 (6)
DEF NUM_ARBOK EQU ext_const_value - 1

; pikachu
	ext_const_def 2
	ext_const PIKACHU_FLY_FORM    ; 144 (2)
	ext_const PIKACHU_SURF_FORM   ; 145 (3)
	ext_const PIKACHU_RED_FORM    ; 146 (4)
	ext_const PIKACHU_YELLOW_FORM ; 147 (5)
	ext_const PIKACHU_SPARK_FORM  ; 148 (6)
DEF NUM_PIKACHU EQU ext_const_value - 1

; pichu
	ext_const_def 2
	ext_const PICHU_SPIKY_EARED_FORM ; 149 (2)

; magikarp
	ext_const_def 2
	ext_const MAGIKARP_SKELLY_FORM    ; 14a (02)
	ext_const MAGIKARP_CALICO1_FORM   ; 14b (03)
	ext_const MAGIKARP_CALICO2_FORM   ; 14c (04)
	ext_const MAGIKARP_CALICO3_FORM   ; 14d (05)
	ext_const MAGIKARP_TWO_TONE_FORM  ; 14e (06)
	ext_const MAGIKARP_ORCA_FORM      ; 14f (07)
	ext_const MAGIKARP_DAPPLES_FORM   ; 150 (08)
	ext_const MAGIKARP_TIGER_FORM     ; 151 (09)
	ext_const MAGIKARP_ZEBRA_FORM     ; 152 (0a)
	ext_const MAGIKARP_STRIPE_FORM    ; 153 (0b)
	ext_const MAGIKARP_BUBBLES_FORM   ; 154 (0c)
	ext_const MAGIKARP_DIAMONDS_FORM  ; 155 (0d)
	ext_const MAGIKARP_PATCHES_FORM   ; 156 (0e)
	ext_const MAGIKARP_FOREHEAD1_FORM ; 157 (0f)
	ext_const MAGIKARP_MASK1_FORM     ; 158 (10)
	ext_const MAGIKARP_FOREHEAD2_FORM ; 159 (11)
	ext_const MAGIKARP_MASK2_FORM     ; 15a (12)
	ext_const MAGIKARP_SAUCY_FORM     ; 15b (13)
	ext_const MAGIKARP_RAINDROP_FORM  ; 15c (14)
DEF NUM_MAGIKARP EQU ext_const_value - 1 ; 14

DEF NUM_COSMETIC_FORMS EQU const_value - FIRST_COSMETIC_FORM_MON ; 38

DEF FIRST_VARIANT_FORM_MON EQU const_value ; 15d

; gyarados
	ext_const_def NUM_MAGIKARP + 1
	ext_const GYARADOS_RED_FORM ; 15d (15)

; mewtwo
	ext_const_def 2
	ext_const MEWTWO_ARMORED_FORM ; 15e (2)

; dudunsparce
	ext_const_def 1, DUDUNSPARCE_TWO_SEGMENT_FORM ;     (1)
	ext_const DUDUNSPARCE_THREE_SEGMENT_FORM      ; 15f (2)

; alolan forms
DEF ALOLAN_FORM EQU 2
	const_skip ; 160 punimon
	const_skip ; 161 tsunomon
	const_skip ; 162 raichu
	const_skip ; 163 sandshrew
	const_skip ; 164 sandslash
	const_skip ; 165 vulpix
	const_skip ; 166 ninetales
	const_skip ; 167 diglett
	const_skip ; 168 dugtrio
	const_skip ; 169 meowth
	const_skip ; 16a persian
	const_skip ; 16b geodude
	const_skip ; 16c graveler
	const_skip ; 16d golem
	const_skip ; 16e grimer
	const_skip ; 16f muk
	const_skip ; 170 exeggutor
	const_skip ; 171 marowak

; galarian forms
DEF GALARIAN_FORM EQU 3
	const_skip ; 172 meowth
	const_skip ; 173 ponyta
	const_skip ; 174 rapidash
	const_skip ; 175 slowpoke
	const_skip ; 176 slowbro
	const_skip ; 177 farfetch'd
	const_skip ; 178 weezing
	const_skip ; 179 mr. mime
	const_skip ; 17a articuno
	const_skip ; 17b zapdos
	const_skip ; 17c moltres
	const_skip ; 17d slowking
	const_skip ; 17e corsola

; hisuian forms
DEF HISUIAN_FORM EQU 4
	const_skip ; 17f growlithe
	const_skip ; 180 arcanine
	const_skip ; 181 voltorb
	const_skip ; 182 electrode
	const_skip ; 183 typhlosion
	const_skip ; 184 qwilfish
	const_skip ; 185 sneasel

; paldean forms
DEF PALDEAN_FORM EQU 5
	const_skip ; 186 wooper
	const_skip ; 187 tauros

; tauros
	ext_const_def 2
	ext_const TAUROS_PALDEAN_FIRE_FORM  ; 188 (2)
	ext_const TAUROS_PALDEAN_WATER_FORM ; 189 (3)

; ursaluna
	ext_const_def 2
	ext_const URSALUNA_BLOODMOON_FORM ; 18a (2)

DEF NUM_VARIANT_FORMS EQU const_value - FIRST_VARIANT_FORM_MON ; 2f

; these constants include EGG and a dummy entry as species
DEF NUM_UNIQUE_POKEMON EQU const_value - 1 ; 18a
DEF NUM_EXT_POKEMON EQU NUM_UNIQUE_POKEMON - NUM_COSMETIC_FORMS ; 150

; padding for wDexMons
; NUM_POKEMON_PADDED % DEXLIST_WIDTH == 0
DEF NUM_POKEMON_PADDED EQU NUM_POKEMON
if FMOD(NUM_POKEMON, DEXLIST_WIDTH)
	REDEF NUM_POKEMON_PADDED EQU NUM_POKEMON + DEXLIST_WIDTH - FMOD(NUM_POKEMON, DEXLIST_WIDTH)
endc
