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
	dna_fusion GREYMON,    DEVIMON,    40, KIMERAMON
	dna_fusion EXVEEMON,   STINGMON,   40, PAILDRAMON
	dna_fusion STINGMON,   EXVEEMON,   40, DINOBEEMON
	dna_fusion AQUILAMON,  GATOMON,    40, SILPHYMON
	dna_fusion ANKYLOMON,  ANGEMON,    40, SHAKKOUMON
	dna_fusion ANGEMON,    ANKYLOMON,  40, SHAKKOUMON
	dna_fusion ANGEMON,    DEVIMON,    40, KIMERAMON
	dna_fusion GATOMON,    AQUILAMON,  40, SILPHYMON
	dna_fusion GARURUMON,  DEVIMON,    40, KIMERAMON
	dna_fusion KABUTRIMON, DEVIMON,    40, KIMERAMON
	dna_fusion KUWAGAMON,  DEVIMON,    40, KIMERAMON
	dna_fusion DEVIMON,    KABUTRIMON, 40, KIMERAMON
	dna_fusion DEVIMON,    GREYMON,    40, KIMERAMON
	dna_fusion DEVIMON,    GARURUMON,  40, KIMERAMON
	dna_fusion DEVIMON,    ANGEMON,    40, KIMERAMON
	dna_fusion DEVIMON,    KUWAGAMON,  40, KIMERAMON
	dna_fusion DEVIMON,    MONOCROMON, 40, KIMERAMON
	dna_fusion MONOCROMON, DEVIMON,    40, KIMERAMON
	dna_fusion KIMERAMON,  MCHNDRAMON, 55, MILENIUMON
	dna_fusion WARGREYMON, MTLGARURMN, 55, OMNIMON
	dna_fusion MTLGARURMN, WARGREYMON, 55, OMNIMON
	dna_fusion MCHNDRAMON, KIMERAMON,  55, MILENIUMON
	db 0 ; end

MACRO dna_group
; level, result, members...
	db \1
	db _NARG - 2
	for i, 3, _NARG + 1
		dp \<i>
	endr
	dp \2
ENDM

DNAGroupFusions:
; All of these fuse at once, and any of them can lead.
	dna_group 55, HANGLNGMON, ZHUQIAOMON, AZULONGMON, BAIHUMON, EBONWUMON
	db 0 ; end
