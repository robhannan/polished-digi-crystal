SummaryScreen_OrangePage:
	ld a, SUMMARY_TILE_OAM_MET_TITLE
	call SummaryScreen_UpdateTabTitle
	call .TN_PrintMet
	call .TN_PrintLocation
	ld a, [wTextboxFlags]
	set USE_BG_MAP_WIDTH_F, a
	ld [wTextboxFlags], a
	call .PlaceNatureInfo
	call .TN_PrintCharacteristics
	ld a, [wTextboxFlags]
	res USE_BG_MAP_WIDTH_F, a
	ld [wTextboxFlags], a
	ld hl, wTempMonPersonality
	ld a, [wTempMonSpecies]
	ld c, a
	call GetAbility

.PlaceNatureInfo:
	ld de, .NatureString
	hlbgcoord 0, 0, wSummaryScreenWindowBuffer
	summary_text NATURE_LABEL
	call SummaryScreen_PlaceText
	ld de, .CharacterString
	hlbgcoord 0, 2, wSummaryScreenWindowBuffer
	summary_text CHARACTER_LABEL
	call SummaryScreen_PlaceText
	hlbgcoord 1, 1, wSummaryScreenWindowBuffer
	summary_text NATURE
	call SummaryScreen_StartText
	push hl
	ld a, [wTempMonNature]
	ld b, a
	call GetNature
	pop hl
	farcall PrintNature
	summary_text NATURE
	call SummaryScreen_FinishText

	ld hl, .OrangePalettes
	ld bc, 1 palettes
	ld de, wSummaryScreenPals palette SUMMARY_PAL_LOWER_WINDOW
	rst CopyBytes
	ld bc, 1 palettes
	ld de, wSummaryScreenPals palette SUMMARY_PAL_SIDE_WINDOW
	rst CopyBytes

	ret

.OrangePalettes:
INCLUDE "gfx/stats/orange_page.pal"

.NatureString:
	db "Nature/@"

.CharacterString:
	db "Character/@"

.TN_PrintLocation:
	farcall BT_InRentalMode
	ld de, .battle_factory
	jr z, .print
	ld a, [wTempMonCaughtLocation]
	and a
	ret z
	ld de, .event
	cp LANDMARK_EVENT
	jr z, .print
	ld e, a
	farcall GetLandmarkName
	ld de, wStringBuffer1
.print
	hlcoord 1, 17
	summary_text LOCATION
	jmp SummaryScreen_PlaceText

.battle_factory
	db "Battle Factory@"

.event
	db "Event Digimon@"

.TN_PrintMet:
	hlcoord 1, 14
	summary_text MET
	call SummaryScreen_StartText
	push bc
	push hl
	ld a, [wTempMonCaughtTime]
	farcall PlaceCaughtTimeOfDayString
	pop hl
	push hl
	call .PrintHow
	pop hl
	pop bc
	call SummaryScreen_FinishText
	ld a, [wTempMonCaughtLevel]
	and a
	ret z
	inc a
	ret z
	; The level goes in the next cells, in the regular font.
	ld a, [wNarrowCellX]
	add TILE_WIDTH - 1
	rrca
	rrca
	rrca
	and %11111
	ld c, a
	ld b, 0
	add hl, bc
	ld a, '<LV>'
	ld [hli], a
	ld de, wSummaryCaughtLevel
	lb bc, PRINTNUM_LEFTALIGN | 1, 3
	jmp PrintNum

.PrintHow:
	ld a, [wTempMonCaughtLevel]
	inc a
	jr z, .hatched
	dec a
	jr z, .traded
	ld [wSummaryCaughtLevel], a
	ld de, .str_level
	rst PlaceString
	ret
.hatched
	ld de, .str_hatched
	rst PlaceString
	ret
.traded
	ld de, .str_traded
	rst PlaceString
	ret

.str_level
	db " at @"

.str_hatched
	db " from a Digi-egg@"

.str_traded
	db " by trade@"

.TN_PrintCharacteristics:
	; b = value of best DV, c = index of best DV
	ld hl, wTempMonDVs
	; Atk
	ld c, 1
	ld a, [hl]
	and $f
	ld b, a
	; HP
	ld a, [hli]
	swap a
	and $f
	cp b
	jr z, .atk_beats_hp ; tie
	jr c, .atk_beats_hp
	ld c, 0
	ld b, a
.atk_beats_hp
	; Spe
	ld a, [hl]
	and $f
	cp b
	jr z, .last_beats_spe ; tie
	jr c, .last_beats_spe
	ld c, 5
	ld b, a
.last_beats_spe
	; Def
	ld a, [hli]
	swap a
	and $f
	cp b
	jr z, .last_beats_def ; tie
	jr c, .last_beats_def
	ld c, 2
	ld b, a
.last_beats_def
	; SDf
	ld a, [hl]
	and $f
	cp b
	jr z, .last_beats_sdf ; tie
	jr c, .last_beats_sdf
	ld c, 4
	ld b, a
.last_beats_sdf
	; SAt
	ld a, [hl]
	swap a
	and $f
	cp b
	jr z, .last_beats_sat ; tie
	jr c, .last_beats_sat
	ld c, 3
	ld b, a
.last_beats_sat

; DVs are 0-15, but Gen 3+ IVs are 0-31.
; Stats are calculated so that a DV of N acts like an IV of 2*N+1.
; To keep characteristics consistent with the apparent IV values,
; this conversion is actually done.
	ld a, b
	add b
	inc a
	ld b, a
	; a = 5 * c + b % 5
.mod_5
	cp 5
	jr c, .modded_5
	sub 5
	jr .mod_5
.modded_5
	ld b, a
	ld a, 5
	call SimpleMultiply
	add b

	ld l, a
	ld h, 0
	ld bc, Characteristics
	add hl, hl
	add hl, bc
	ld a, [hli]
	ld d, [hl]
	ld e, a
	; Place the second line first, so that the strings start on the other one.
	hlbgcoord 1, 4, wSummaryScreenWindowBuffer
	lb bc, SUMMARY_TILE_CHARACTER + SUMMARY_CELLS_CHARACTER, SUMMARY_CELLS_CHARACTER
	call SummaryScreen_StartText
	hlbgcoord 1, 3, wSummaryScreenWindowBuffer
	summary_text CHARACTER
	call SummaryScreen_StartText
	rst PlaceString
	lb bc, SUMMARY_TILE_CHARACTER, 2 * SUMMARY_CELLS_CHARACTER
	jmp SummaryScreen_FinishText

INCLUDE "data/characteristics.asm"
