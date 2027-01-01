PlaceMenuKeyItemName:
; If it's registered, show how below the end of the name, where other items have a count.
	push hl
	push de
	ld hl, SCREEN_WIDTH + NARROW_LIST_NAME_TILES - 1
	add hl, de
	ld d, h
	ld e, l
	ld a, [wMenuSelection]
	push bc
	and a
	jr z, .not_registered
	ld b, a
	ld hl, wRegisteredItems
	ld a, [hli]
	cp b
	ld c, '▲'
	jr z, .registered
	ld a, [hli]
	cp b
	ld c, '◀'
	jr z, .registered
	ld a, [hli]
	cp b
	ld c, '▶'
	jr z, .registered
	ld a, [hli]
	cp b
	ld c, '▼'
	jr nz, .not_registered
.registered
	push bc
	push de
	farcall CheckRegisteredItem
	pop de
	pop bc
	dec a
	jr nz, .not_unique
	ld c, '★'
.not_unique
	ld a, c
	ld [de], a
.not_registered
	pop bc
	pop de
	pop hl

	; Now, handle the item name itself.
	ld a, [wMenuSelection]
	and a
	jr nz, .got_name
	dec a
.got_name
	ld h, d
	ld l, e
	ld d, NARROW_LIST_KEY_ITEM
	jr PlaceMenuNarrowName

PlaceMenuNarrowItemName:
	ld h, d
	ld l, e
	ld d, NARROW_LIST_ITEM
	jr PlaceMenuNarrowSelection

PlaceMenuExpCandyName:
	ld h, d
	ld l, e
	ld d, NARROW_LIST_EXP_CANDY
	jr PlaceMenuNarrowSelection

PlaceMenuTMHMName:
	ld h, d
	ld l, e
	ld d, NARROW_LIST_TMHM
PlaceMenuNarrowSelection:
	ld a, [wMenuSelection]
PlaceMenuNarrowName:
	ld e, a
	farjp PlaceNarrowListName

PlaceMenuItemName:
; for lists on top of a map, which don't have tiles for the narrow font
	push de
	ld de, ScrollingMenu_CancelString ; found in scrolling_menu.asm
	ld a, [wMenuSelection]
	cp CANCEL
	jr z, .got_string
	ld [wNamedObjectIndex], a
	call GetItemName
.got_string
	pop hl
	rst PlaceString
	ret

PlaceMenuApricornQuantity:
	ld a, [wMenuSelection]
	ld [wCurItem], a
	and a
	ret nz
	ld l, e
	ld h, d
	jr _PlaceMenuQuantity

PlaceMenuItemQuantity:
	ld a, [wMenuSelection]
	ld [wCurItem], a
	push de
	pop hl
_PlaceMenuQuantity:
	ld de, SCREEN_WIDTH + 1
	add hl, de
	ld a, '×'
	ld [hli], a
	ld de, wMenuSelectionQuantity
	lb bc, 1, 2
	jmp PrintNum

PlaceMoneyTopRight:
	ld hl, MoneyTopRightMenuHeader
	call CopyMenuHeader
	jr PlaceMoneyDataHeader

PlaceMoneyBottomLeft:
	ld hl, MoneyBottomLeftMenuHeader
	call CopyMenuHeader
	jr PlaceMoneyDataHeader

PlaceMoneyAtTopLeftOfTextbox:
	ld hl, MoneyTopRightMenuHeader
	lb de, 0, 11
	call OffsetMenuDataHeader

PlaceMoneyDataHeader:
	call MenuBox
	call MenuBoxCoord2Tile
	ld de, SCREEN_WIDTH + 1
	add hl, de
	ld de, wMoney
	lb bc, PRINTNUM_MONEY | 3, 7
	jmp PrintNum

MoneyTopRightMenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 10, 0, 19, 2
	dw NULL
	db 1 ; default option

MoneyBottomLeftMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 11, 9, 13
	dw NULL
	db 1 ; default option

PlaceBlueCardPointsTopRight:
	hlcoord 11, 0
	lb bc, 1, 7
	call Textbox
	hlcoord 12, 1
	ld de, wBlueCardBalance
	lb bc, 1, 3
	call PrintNum
	ld de, .PointsString
	rst PlaceString
	ret

.PointsString:
	db " Pts@"

PlaceBattlePointsTopRight:
	hlcoord 10, 0
	lb bc, 1, 8
	call Textbox
	hlcoord 11, 1
	ld de, wBattlePoints
	lb bc, 2, 5
	call PrintNum
	ld de, .BPString
	rst PlaceString
	ret

.BPString:
	db " BP@"

Special_DisplayCoinCaseBalance:
	; Place a text box of size 1x7 at 11, 0.
	hlcoord 11, 0
	lb bc, 1, 7
	call Textbox
	hlcoord 12, 0
	ld de, CoinString
	rst PlaceString
	ld de, wCoins
	lb bc, 2, 5
	hlcoord 13, 1
	jmp PrintNum

Special_DisplayMoneyAndCoinBalance:
	hlcoord 5, 0
	lb bc, 3, 13
	call Textbox
	hlcoord 6, 1
	ld de, MoneyString
	rst PlaceString
	hlcoord 11, 1
	ld de, wMoney
	lb bc, PRINTNUM_MONEY | 3, 7
	call PrintNum
	hlcoord 6, 3
	ld de, CoinString
	rst PlaceString
	hlcoord 14, 3
	ld de, wCoins
	lb bc, 2, 5
	jmp PrintNum

MoneyString:
	db "Money@"
CoinString:
	db "Coin@"

StartMenu_DrawBugContestStatusBox:
	hlcoord 0, 0
	lb bc, 5, 17
	jmp Textbox

StartMenu_PrintBugContestStatus:
	ld hl, wOptions1
	ld a, [hl]
	push af
	set NO_TEXT_SCROLL, [hl]
	call StartMenu_DrawBugContestStatusBox
	hlcoord 1, 5
	ld de, .Balls
	rst PlaceString
	hlcoord 8, 5
	ld de, wParkBallsRemaining
	lb bc, PRINTNUM_LEFTALIGN | 1, 2
	call PrintNum
	hlcoord 1, 1
	ld de, .Caught
	rst PlaceString
	ld a, [wContestMonSpecies]
	and a
	ld de, .None
	jr z, .no_contest_mon
	ld [wNamedObjectIndex], a
	ld a, [wContestMonForm]
	ld [wNamedObjectIndex+1], a
	call GetPokemonName

.no_contest_mon
	hlcoord 8, 1
	rst PlaceString
	ld a, [wContestMon]
	and a
	jr z, .skip_level
	hlcoord 1, 3
	ld de, .Level
	rst PlaceString
	ld a, [wContestMonLevel]
	ld h, b
	ld l, c
	inc hl
	ld c, 3
	call Print8BitNumRightAlign

.skip_level
	pop af
	ld [wOptions1], a
	ret

.Caught:
	db "Caught@"
.Balls:
	db "Balls:@"
.None:
	db "None@"
.Level:
	db "Level@"
