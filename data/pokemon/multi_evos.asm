; Used for Lyra to describe multiple evolutions (see engine/phone/scripts/lyra.asm)

MACRO multi_evo
; mon, EVOLVE_* value
	if _NARG == 1
		dp \1, PLAIN_FORM
		db EVOLVE_\1
	elif _NARG == 2
		dp \1
		db \2
	else
		dp \1, \2
		db \3
	endc
ENDM

MultipleEvolutions:
	multi_evo GATOMON
	multi_evo GATOMON, PIKACHU_FLY_FORM, EVOLVE_GATOMON
	multi_evo GATOMON, PIKACHU_SURF_FORM, EVOLVE_GATOMON
	multi_evo OGREMON
	multi_evo TAOMON
	multi_evo OTAMAMON
	multi_evo OTAMAMON, GALARIAN_FORM, EVOLVE_SLOWPOKE_GALARIAN
	multi_evo GUARDROMON
	multi_evo CHUUMON
	multi_evo LADYDVIMON
	multi_evo SABRLEOMON
	multi_evo KUWAGAMON
	multi_evo EEVEE
	multi_evo MIME_JR_
	multi_evo MONZAEMON
	multi_evo STANTLER
	multi_evo KUDAMON, DUDUNSPARCE_TWO_SEGMENT_FORM, EVOLVE_KUDAMON
	multi_evo KUDAMON, DUDUNSPARCE_THREE_SEGMENT_FORM, EVOLVE_KUDAMON
	multi_evo VEEMON
	dw -1
