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
	signature_move MTLGARURMN, ICE_BEAM,     ANIM_METAL_WOLF_CLAW, "Metal Wolf Claw"

	; Both
	signature_move OMNIMON,    HYPER_BEAM,   ANIM_SUPREME_CANNON,  "Supreme Cannon"

	db 0 ; end
