DisplayCaughtContestMonStats:
	call ClearBGPalettes
	call ClearTileMap
	call ClearSprites
	call LoadFontsBattleExtra
	; This resets the attributes, so it comes before any text.
	ld a, CGB_PLAIN
	call GetCGBLayout

	ld hl, wOptions1
	ld a, [hl]
	push af
	set NO_TEXT_SCROLL, [hl]

	hlcoord 0, 0
	lb bc, 4, 13
	call Textbox

	hlcoord 0, 6
	lb bc, 4, 13
	call Textbox

	hlcoord 2, 0
	ld de, .Stock
	lb bc, CONTEST_LABEL_TILE, CONTEST_TITLE_CELLS
	call PlaceMenuLabel

	hlcoord 2, 6
	ld de, .This
	ld c, CONTEST_TITLE_CELLS
	call PlaceMenuLabel

	hlcoord 5, 4
	ld de, .Health
	ld c, CONTEST_HEALTH_CELLS
	call PlaceMenuLabel

	hlcoord 5, 10
	ld de, .Health
	ld c, CONTEST_HEALTH_CELLS
	call PlaceMenuLabel

	push bc
	ld hl, wNamedObjectIndex
	ld a, [wContestMonSpecies]
	ld [hli], a
	ld a, [wContestMonForm]
	ld [hl], a
	call GetPokemonName
	pop bc
	ld de, wStringBuffer1
	hlcoord 1, 2
	ld c, CONTEST_NAME_CELLS
	call PlaceMenuLabel

	ld de, wEnemyMonNickname
	hlcoord 1, 8
	ld c, CONTEST_NAME_CELLS
	call PlaceMenuLabel

	; The longest names leave no room for a level, so those are above the health.
	hlcoord 11, 3
	ld a, [wContestMonLevel]
	ld [wTempMonLevel], a
	call PrintLevel

	hlcoord 11, 9
	ld a, [wEnemyMonLevel]
	ld [wTempMonLevel], a
	call PrintLevel

	hlcoord 11, 4
	ld de, wContestMonMaxHP
	lb bc, 2, 3
	call PrintNum

	hlcoord 11, 10
	ld de, wEnemyMonMaxHP
	lb bc, 2, 3
	call PrintNum

	ld hl, SwitchMonText
	call PrintText

	pop af
	ld [wOptions1], a

	call ApplyAttrAndTilemapInVBlank
	jmp SetDefaultBGPAndOBP

.Health:
	db "Health@"
.Stock:
	db " Stock Digimon@"
.This:
	db " This Digimon@"

SwitchMonText:
	; Switch #MON?
	text_farend _ContestAskSwitchText
