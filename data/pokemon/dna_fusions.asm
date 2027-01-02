; Digimon that can fuse in the party menu (see engine/pokemon/dna_digivolution.asm).
; Both need the level. The leader is the one the player picks DNA on.

MACRO dna_fusion
; leader, partner, level, result
	db \3
	dp \1
	dp \2
	dp \4
ENDM

DNAFusions:
	dna_fusion EXVEEMON,   STINGMON,   40, PAILDRAMON
	dna_fusion STINGMON,   EXVEEMON,   40, DINOBEEMON
	dna_fusion AQUILAMON,  GATOMON,    40, SILPHYMON
	dna_fusion ANKYLOMON,  ANGEMON,    40, SHAKKOUMON
	dna_fusion ANGEMON,    ANKYLOMON,  40, SHAKKOUMON
	dna_fusion GATOMON,    AQUILAMON,  40, SILPHYMON
	dna_fusion KIMERAMON,  MCHNDRAMON, 55, MILENIUMON
	dna_fusion WARGREYMON, MTLGARURMN, 55, OMNIMON
	dna_fusion MTLGARURMN, WARGREYMON, 55, OMNIMON
	dna_fusion MCHNDRAMON, KIMERAMON,  55, MILENIUMON
	db 0 ; end

MACRO dna_group
; level, result, members...
	assert _NARG - 2 <= MAX_DNA_PARTNERS + 1, "too many Digimon to fuse"
	db \1
	db _NARG - 2
	for i, 3, _NARG + 1
		dp \<i>
	endr
	dp \2
ENDM

DNAGroupFusions:
; All of these fuse at once, and any of them can lead.
	dna_group 40, KIMERAMON, DEVIMON, GREYMON, GARURUMON, KABUTRIMON
	dna_group 55, HANGLNGMON, ZHUQIAOMON, AZULONGMON, BAIHUMON, EBONWUMON
	db 0 ; end
