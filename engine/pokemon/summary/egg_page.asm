SummaryScreen_Egg:
	ld a, SUMMARY_TILE_OAM_EGG_TITLE
	call SummaryScreen_UpdateTabTitle

	ld a, ' '
	hlcoord 11, 0
	ld [hl], a
	hlcoord 19, 0
	ld [hl], a

	ld a, 240
	ld hl, wSummaryScreenOAMSprite00YCoord
	ld [hl], a
	ld hl, wSummaryScreenOAMSprite01YCoord
	ld [hl], a
	ld hl, wSummaryScreenOAMSprite02YCoord
	ld [hl], a
	ld hl, wSummaryScreenOAMSprite03YCoord
	ld [hl], a

	; This needs wDecompressScratch, where the text goes after it.
	ld a, [wCurPartySpecies]
	push af
	ld a, EGG
	ld [wCurPartySpecies], a
	hlcoord 0, 1
	call PrepMonFrontpic
	call .AnimateEgg
	pop af
	ld [wCurPartySpecies], a

	ld de, .NoString
	hlbgcoord 0, 0, wSummaryScreenWindowBuffer
	summary_text EGG_NUMBER
	call SummaryScreen_PlaceText
	ld de, .EggString
	hlbgcoord 0, 1, wSummaryScreenWindowBuffer
	summary_text EGG_NAME
	call SummaryScreen_PlaceText
	ld de, .OTString
	hlbgcoord 0, 4, wSummaryScreenWindowBuffer
	summary_text EGG_OT
	call SummaryScreen_PlaceText
	ld de, .IDString
	hlbgcoord 1, 5, wSummaryScreenWindowBuffer
	summary_text EGG_ID
	call SummaryScreen_PlaceText

	; Place the second line first, so that the strings start on the other one.
	hlcoord 1, 15
	lb bc, SUMMARY_TILE_EGG_STATUS + SUMMARY_CELLS_EGG_STATUS, SUMMARY_CELLS_EGG_STATUS
	call SummaryScreen_StartText
	hlcoord 1, 13
	summary_text EGG_STATUS
	call SummaryScreen_StartText
	ld a, [wTempMonHappiness] ; egg status
	ld de, .SoonString
	cp $6
	jr c, .picked
	ld de, .CloseString
	cp $b
	jr c, .picked
	ld de, .MoreTimeString
	cp $29
	jr c, .picked
	ld de, .ALotMoreTimeString
.picked
	rst PlaceString
	lb bc, SUMMARY_TILE_EGG_STATUS, 2 * SUMMARY_CELLS_EGG_STATUS
	call SummaryScreen_FinishText

	ld hl, .EggPalettes
	ld bc, 1 palettes
	ld de, wSummaryScreenPals palette SUMMARY_PAL_LOWER_WINDOW
	rst CopyBytes
	ld bc, 1 palettes
	ld de, wSummaryScreenPals palette SUMMARY_PAL_SIDE_WINDOW
	rst CopyBytes
	ld bc, 1 palettes
	ld de, wSummaryScreenPals palette SUMMARY_PAL_SHINY_POKERUS
	rst CopyBytes

	ld a, [wTempMonHappiness]
	cp 6
	ret nc
	ld de, SFX_2_BOOPS
	jmp PlaySFX

.EggPalettes:
INCLUDE "gfx/stats/egg_page.pal"

.NoString:
	db "No. ???@"

.EggString:
	db "Digi-egg@"

.OTString:
	db "OT/ ?????@"

.IDString:
	db " ID No. ?????@"

.SoonString:
	db   "It's making sounds inside."
	next "It's going to hatch soon!@"

.CloseString:
	db   "It moves around sometimes."
	next "It's close to hatching.@"

.MoreTimeString:
	db   "Wonder what's inside?"
	next "It needs more time, though.@"

.ALotMoreTimeString:
	db   "This Digi-egg needs a lot more"
	next "time to hatch.@"

.AnimateEgg:
	call SummaryScreen_GetAnimationParam
	ret nc
	ld a, [wTempMonHappiness]
	ld e, $7
	cp 6
	jr c, .animate
	ld e, $8
	cp 11
	ret nc
.animate
	push de
	ld a, $1
	ld [wBoxAlignment], a
	call SummaryScreen_LoadTextboxSpaceGFX
	ld de, vTiles2 tile $00
	farcall PrepareAnimatedFrontpic
	pop de
	hlcoord 0, 1
	ld d, $0
	farcall LoadFrontpicAnim
	ld hl, wSummaryScreenFlags
	set SUMMARY_FLAGS_DO_ANIM_F, [hl]
	ret
