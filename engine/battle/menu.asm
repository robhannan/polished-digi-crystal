LoadBattleMenu:
	ld hl, BattleMenuDataHeader
	jr _BattleMenuCommon

ContestBattleMenu:
	ld hl, ContestBattleMenuDataHeader
	jr _BattleMenuCommon

SafariBattleMenu:
	ld hl, SafariBattleMenuDataHeader
_BattleMenuCommon:
	call LoadMenuHeader
	ld a, [wBattleMenuCursorBuffer]
	ld [wMenuCursorBuffer], a
	ld b, QUICK_B
	ld a, [wBattleType]
	cp BATTLETYPE_SAFARI
	jr z, .ok
	cp BATTLETYPE_CONTEST
	jr z, .ok
	ld b, QUICK_B | QUICK_START | QUICK_SELECT
	ld a, [wBattleMode]
	dec a
	ld a, QUICK_START | QUICK_SELECT
	jr nz, .ok2
.ok
	ld a, b
.ok2
	ld [wBattleMenuFlags], a
	call _2DMenu
	ld a, [wBattleMenuFlags]
	and QUICK_PACK
	ld [wBattleMenuFlags], a
	ld a, [wMenuCursorBuffer]
	ld [wBattleMenuCursorBuffer], a
	call ExitMenu
	; The cells of the words lose their attributes along with their tiles.
	farjp CopyTextboxAtOnce

; The words are in the narrow font, and drawn when the game is built, because this menu comes
; up on every turn. Each menu has them in the same tiles.

; battle_menu_words first column, second column, words...
; Words go on two rows, from left to right. Every letter of the narrow font is in a tile of
; its own, and has to be moved to where the last one ends.
MACRO battle_menu_words
	REDEF _GLYPHS EQUS READFILE("gfx/font/vwf.vwf.1bpp")
	REDEF _WIDTHS EQUS READFILE("gfx/font/vwf.vwf.widths")
	DEF _SPACES = BYTELEN(READFILE("gfx/font/space.vwf.widths"))
	DEF _TOTAL = 0
	for _w, 4
		DEF _ARG = _w + 3
		REDEF _WORD EQUS \<_ARG>
		DEF _X = 0
		for _y, TILE_WIDTH
			DEF _ROW{d:_y} = 0
		endr
		for _i, CHARLEN(#_WORD)
			DEF _GLYPH = CHARVAL(STRCHAR(#_WORD, _i)) - ' ' - _SPACES
			for _y, TILE_WIDTH
				DEF _ROW{d:_y} |= (STRBYTE(#_GLYPHS, _GLYPH * TILE_1BPP_SIZE + _y) << 24) >>> _X
			endr
			DEF _X += STRBYTE(#_WIDTHS, _GLYPH)
		endr
		; The last column of a letter is blank.
		DEF _CELLS{d:_w} = (_X + TILE_WIDTH - 2) / TILE_WIDTH
		assert _CELLS{d:_w} <= 4, "a word is too long"
		for _c, _CELLS{d:_w}
			for _y, TILE_WIDTH
				DEF _BYTE{d:_TOTAL}_{d:_y} = (_ROW{d:_y} >>> (24 - 8 * _c)) & $ff
			endr
			DEF _TOTAL += 1
		endr
	endr
	assert _TOTAL <= BATTLE_MENU_TILES, "too many tiles in this menu"
	for _w, 4
		DEF _ARG = _w % 2 + 1
		db _CELLS{d:_w}
		dwcoord \<_ARG>, 14 + _w / 2 * 2
	endr
	db 0
	for _c, BATTLE_MENU_TILES
		for _y, TILE_WIDTH
			if _c < _TOTAL
				db _BYTE{d:_c}_{d:_y}
			else
				db 0
			endc
		endr
	endr
ENDM

PlaceBattleMenuWords:
; Place the words at hl, which the tiles for them come after.
	ld b, BATTLE_MENU_TILE
.word
	ld a, [hli]
	and a
	jr z, .placed
	ld c, a
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	push hl
	ld hl, wAttrmap - wTilemap
	add hl, de
.cell
	ld a, b
	ld [de], a
	set B_BG_BANK1, [hl]
	inc b
	inc de
	inc hl
	dec c
	jr nz, .cell
	pop hl
	jr .word

.placed
	ld d, h
	ld e, l
	ldh a, [rVBK]
	push af
	ld a, 1
	ldh [rVBK], a
	ld hl, vTiles1 tile (BATTLE_MENU_TILE - $80)
	lb bc, BANK(@), BATTLE_MENU_TILES
	call Get1bpp
	pop af
	ldh [rVBK], a
	ret

; What the menus print by themselves
BattleMenuStrings:
	db "@@@@"

BattleMenuDataHeader:
	db MENU_BACKUP_TILES
	menu_coords 8, 12, 19, 17
	dw .MenuData2
	db 1 ; default option

.MenuData2:
	db $87 ; flags
	dn 2, 2 ; rows, columns
	db 5 ; spacing
	dba BattleMenuStrings
	dba .PlaceWords

.PlaceWords:
	ld hl, .Words
	jr PlaceBattleMenuWords

.Words:
	battle_menu_words 10, 15, "Fight", "Digimon", "Bag", "Run"

ContestBattleMenuDataHeader:
	db MENU_BACKUP_TILES
	menu_coords 5, 12, 19, 17
	dw .MenuData2
	db 1 ; default option

.MenuData2:
	db $81 ; flags
	dn 2, 2 ; rows, columns
	db 8 ; spacing
	dba BattleMenuStrings
	dba .PlaceWords

.PlaceWords:
	ld hl, .Words
	call PlaceBattleMenuWords
	hlcoord 9, 16
	ld de, wParkBallsRemaining
	jmp PrintBallsRemaining

.Words:
	battle_menu_words 7, 15, "Fight", "Digimon", "Ball", "Run"

SafariBattleMenuDataHeader:
	db MENU_BACKUP_TILES
	menu_coords 4, 12, 19, 17
	dw .MenuData2
	db 1 ; default option

.MenuData2:
	db $81 ; flags
	dn 2, 2 ; rows, columns
	db 8 ; spacing
	dba BattleMenuStrings
	dba .PlaceWords

.PlaceWords:
	ld hl, .Words
	call PlaceBattleMenuWords
	hlcoord 8, 14
	ld de, wSafariBallsRemaining
	jr PrintBallsRemaining

.Words:
	battle_menu_words 6, 14, "Ball", "Bait", "Rock", "Run"

PrintBallsRemaining:
; Print the number at de right after the word "Ball", which has two cells.
	ld a, '×'
	ld [hli], a
	lb bc, PRINTNUM_LEADINGZEROS | 1, 2
	jmp PrintNum
