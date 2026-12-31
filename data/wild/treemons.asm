TreeMons:
; entries correspond to TREEMON_SET_* constants
	table_width 2
	dw TreeMonSet_City
	dw TreeMonSet_Canyon
	dw TreeMonSet_Town
	dw TreeMonSet_Route
	dw TreeMonSet_Kanto
	dw TreeMonSet_Lake
	dw TreeMonSet_Forest
	dw TreeMonSet_Apricorns
	dw TreeMonSet_NoisyForest
	dw TreeMonSet_Rock
	assert_table_length NUM_TREEMON_SETS
	dw TreeMonSet_City ; unused

; Two tables each (normal, rare).

MACRO tree_mon
; %, species, level
	db \1
	if _NARG == 4
		dp \2, \3
		shift
	else
		dp \2
	endc
	db \3
ENDM

TreeMonSet_City:
TreeMonSet_Canyon:
	tree_mon 80, TOKOMON,    10
	tree_mon 20, HAWKMON,    10
	db -1
	; rare
	tree_mon 50, TOKOMON,    10
	tree_mon 30, SHADRAMON,  10
	tree_mon 20, HAWKMON,    10
	db -1

TreeMonSet_Town:
	tree_mon 65, TOKOMON,    10
	tree_mon 15, GAZIMON,    10
	tree_mon 20, HAWKMON,    10
	db -1
	; rare
	tree_mon 60, TOKOMON,    10
	tree_mon 30, SHADRAMON,  10
	tree_mon 10, GABUMON,    10
	db -1

TreeMonSet_Route:
	tree_mon 50, POROMON,    10
	tree_mon 15, KOKOMON,    10
	tree_mon 15, GUMMYMON,   10
	tree_mon 20, CHUUMON,    10
	db -1
	; rare
	tree_mon 40, MURKROW,    10
	tree_mon 40, FANBEEMON,  10
	tree_mon 20, CHUUMON,    10
	db -1

TreeMonSet_Kanto:
	tree_mon 65, POROMON,    10
	tree_mon 15, GAZIMON,    10
	tree_mon 20, CHUUMON,    10
	db -1
	; rare
	tree_mon 40, MURKROW,    10
	tree_mon 40, FANBEEMON,  10
	tree_mon 20, CHUUMON,    10
	db -1

TreeMonSet_Lake:
	tree_mon 65, POROMON,    10
	tree_mon 15, KUNEMON,    10
	tree_mon 20, CHUUMON,    10
	db -1
	; rare
	tree_mon 50, POROMON,    10
	tree_mon 30, FANBEEMON,  10
	tree_mon 20, CHUUMON,    10
	db -1

TreeMonSet_Forest:
	tree_mon 50, POROMON,    10
	tree_mon 30, FANBEEMON,  10
	tree_mon 10, HAWKMON,    10
	tree_mon  5, STINGMON,   10
	tree_mon  5, KABUTRIMON, 10
	db -1
	; rare
	tree_mon 60, POROMON,    10
	tree_mon 15, MINOMON,    10
	tree_mon 15, NYAROMON,   10
	tree_mon  5, WORMMON,    10
	tree_mon  5, TENTOMON,   10
	db -1

TreeMonSet_Apricorns:
	tree_mon 50, TOKOMON,               10
	tree_mon 20, GAZIMON,               10
	tree_mon 20, HAWKMON,               10
	tree_mon 10, KERAMON, PLAIN_FORM,   10
	db -1
	; rare
	tree_mon 40, TOKOMON,               10
	tree_mon 20, KERAMON, PLAIN_FORM,   10
	tree_mon 20, SHADRAMON,             10
	tree_mon 20, GABUMON,               10
	db -1

TreeMonSet_NoisyForest:
	tree_mon 60, FANBEEMON,               LEVEL_FROM_BADGES - 3
	tree_mon  5, WASPMON,                 LEVEL_FROM_BADGES + 2
	tree_mon 35, DIABOROMON, HISUIAN_FORM, LEVEL_FROM_BADGES + 0
	db -1
	; rare
	tree_mon 60, DIABOROMON, HISUIAN_FORM, LEVEL_FROM_BADGES + 0
	tree_mon 30, FANBEEMON,               LEVEL_FROM_BADGES - 2
	tree_mon 10, WASPMON,                 LEVEL_FROM_BADGES + 3
	db -1

TreeMonSet_Rock:
	tree_mon 70, CRABMON,    15
	tree_mon 25, GOTSUMON,   15
	tree_mon  5, SHAKKOUMON, 15
	db -1
