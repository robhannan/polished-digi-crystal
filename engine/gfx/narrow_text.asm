; Message box text in the variable-width font.
;
; The two text lines of a message box (rows 14 and 16) hold a fixed grid of
; bank 1 tiles, one set of 18 tiles per line. Letters are drawn into those
; tiles, so the tilemap does not change while a line is being printed.

DEF NARROW_TILEMAP_TO_ATTRMAP EQUS "(wAttrmap - wTilemap)"

GetNarrowTileBase:
; Return the first of the two sets of line tiles in a and b.
; Battles and evolutions keep Pokémon animation frames where the overworld's set
; would go, and Bill's PC has its icons there.
	ld a, [wNarrowTextTile]
	and a
	ld b, a
	ret nz
	ldh a, [rWBK]
	push af
	ld a, BANK(wBattleMode)
	ldh [rWBK], a
	ld a, [wBattleMode]
	and a
	ld b, NARROW_TEXT_TILE
	jr z, .got_base
	ld b, NARROW_PIC_TEXT_TILE
.got_base
	pop af
	ldh [rWBK], a
	ld a, b
	ret

GetDescriptionTileBase:
; Return the first of the two sets of tiles for a description at hl in a and b.
; Only the summary screen has those at rows 15 and 17.
	ld a, l
	cp LOW(wTilemap + 15 * SCREEN_WIDTH + 1)
	jr z, .summary
	cp LOW(wTilemap + 17 * SCREEN_WIDTH + 1)
	jr nz, GetNarrowTileBase
.summary
	ld a, SUMMARY_TILE_DESCRIPTION
	ld b, a
	ret

_StartNarrowText::
; Prepare both lines of the message box for narrow text. If they already are,
; then this is a continuation, and what they show is kept.
	push hl
	push de
	push bc
	call GetNarrowTileBase
	xor a
	ld [wNarrowTextPos], a
	ld [wNarrowTextPos + 1], a
	ld a, [wNarrowTextCells]
	and a
	jr z, .start
	hlcoord TEXTBOX_INNERX, TEXTBOX_INNERY, wAttrmap
	bit B_BG_BANK1, [hl]
	jr z, .start
	lda_coord TEXTBOX_INNERX, TEXTBOX_INNERY
	sub b
	jr z, .done
	cp TEXTBOX_INNERW
	jr z, .done
.start
	ldh a, [hBGMapMode]
	push af
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	; Take any old line tiles off the screen, if they are about to be hidden.
	call IsTextInstant
	jr nz, .cleared
	ld a, [wNarrowTextCells]
	and a
	jr z, .cleared
	push bc
	call CopyTextboxRowsAtOnce
	pop bc
.cleared
	ld a, b
	push af
	ld c, TEXTBOX_INNERW * 2
	call BlankNarrowTiles
	pop af
	hlcoord TEXTBOX_INNERX, TEXTBOX_INNERY
	call PlaceNarrowTileRow
	hlcoord TEXTBOX_INNERX, TEXTBOX_INNERY + 2
	call PlaceNarrowTileRow
	pop af
	call ShowNarrowTextLines
.done
	jmp PopBCDEHL

_NextNarrowTextLine::
; After scrolling, give the bottom line the set of tiles the top one isn't using.
	ld a, [wNarrowTextCells]
	and a
	ret z
	push hl
	push de
	push bc
	ldh a, [hBGMapMode]
	push af
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	call GetNarrowTileBase
	lda_coord TEXTBOX_INNERX, TEXTBOX_INNERY
	cp b
	ld a, b
	jr nz, .got_tile
	add TEXTBOX_INNERW
.got_tile
	push af
	ld c, TEXTBOX_INNERW
	call BlankNarrowTiles
	pop af
	hlcoord TEXTBOX_INNERX, TEXTBOX_INNERY + 2
	call PlaceNarrowTileRow
	pop af
	call ShowNarrowTextLines
	jmp PopBCDEHL

PlaceNarrowTileRow:
; Place a row of line tiles from a onwards at hl. Advances a.
	ld c, TEXTBOX_INNERW
.loop
	ld [hl], a
	push hl
	ld de, NARROW_TILEMAP_TO_ATTRMAP
	add hl, de
	set B_BG_BANK1, [hl]
	pop hl
	inc hl
	inc a
	dec c
	jr nz, .loop
	ld hl, wNarrowTextSerial
	inc [hl]
	ret

IsTextInstant:
; Return z if PrintLetterDelay will not wait.
	ld a, [wTextboxFlags]
	cpl
	bit FAST_TEXT_DELAY_F, a
	ret nz
	ld a, [wOptions1]
	cpl
	bit NO_TEXT_SCROLL, a
	ret z
	and TEXT_DELAY_MASK
	assert INST_TEXT == TEXT_DELAY_MASK
	ret

ShowNarrowTextLines:
; Show empty lines, and go back to a for [hBGMapMode]. Instant text takes more
; than a frame to draw, so its lines stay hidden until ShowInstantText.
	push af
	call IsTextInstant
	jr z, .hide
	call ShowNarrowTextRows
	pop af
	ldh [hBGMapMode], a
	ret

.hide
	pop af
	ld [wNarrowTextMapMode], a
	ld a, TRUE
	ld [wNarrowTextHidden], a
	ld [wNarrowTextCells], a
	xor a
	ld [wNarrowTextPos], a
	ld [wNarrowTextPos + 1], a
	ret

_ShowInstantText::
	push hl
	push de
	push bc
	xor a
	ld [wNarrowTextHidden], a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	call UpdateNarrowTextCells
	call CopyTextboxRowsAtOnce
	ld a, [wNarrowTextMapMode]
	ldh [hBGMapMode], a
	jmp PopBCDEHL

ShowNarrowTextRows:
	xor a
	ld [wNarrowTextPos], a
	ld [wNarrowTextPos + 1], a
	call UpdateNarrowTextCells
	jmp CopyTextboxRowsAtOnce

BlankNarrowTiles:
; Blank c line tiles from a onwards.
	ld de, NarrowTextBlankTiles
	; fallthrough
UploadNarrowTiles:
; Copy c 1bpp tiles at de (in WRAM0 or this bank) to the line tiles from a onwards.
	ld b, 1
	; fallthrough
UploadNarrowTilesToBank:
; Copy c 1bpp tiles at de to the tiles from a onwards in VRAM bank b.
	; hl = a * TILE_SIZE
	swap a
	ld l, a
	and $f
	ld h, a
	xor l
	ld l, a
	set 7, h ; $8000 + a tiles
	bit 3, h
	jr nz, .got_address
	set 4, h ; tiles below $80 are at $9000
.got_address
	call WaitForNarrowTiles
	ldh a, [hBGMapMode]
	push af
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	ldh a, [rVBK]
	push af
	ld a, b
	ldh [rVBK], a
	ld b, BANK(@)
	call Get1bpp
	pop af
	ldh [rVBK], a
	pop af
	ldh [hBGMapMode], a
	ret

WaitForNarrowTiles:
; Interrupts are off while tiles are copied, but Bill's PC needs them for the palettes of
; its icons, on three lines out of 16. Wait until there's time for c tiles before, between
; or after those.
	ld a, [wNarrowTextTile]
	cp NARROW_PC_TEXT_TILE
	ret nz
	push bc
	ld a, BOX_FIRST_PALETTE_LINE - 3
	sub c
	ld b, a
.wait
	ldh a, [rLY]
	cp b
	jr c, .done
	cp SCREEN_HEIGHT_PX
	jr nc, .wait
	cp $88 ; Request1bpp leaves it to VBlank from here on
	jr nc, .done
	sub BOX_FIRST_PALETTE_LINE % 16
	and 16 - 1
	cp 4
	jr c, .wait
	add c
	cp 16 - 3
	jr nc, .wait
.done
	pop bc
	ret

NarrowTextBlankTiles:
	ds TEXTBOX_INNERW * 2 * TILE_1BPP_SIZE, 0

_PlaceNarrowChar::
; Draw character a at hl, which advances whenever a tile is filled.
; Outside of the line tiles, this places an ordinary letter.
	push bc
	push de
	ld e, a
	ld a, [wNarrowTextEnabled]
	cp NARROW_CELLS
	jmp z, PlaceNarrowCellChar

	; Is this where the last letter left off?
	ld a, [wNarrowTextPos]
	cp l
	jr nz, .new_position
	ld a, [wNarrowTextPos + 1]
	cp h
	jr z, .got_position

.new_position
	push hl
	ld bc, NARROW_TILEMAP_TO_ATTRMAP
	add hl, bc
	bit B_BG_BANK1, [hl]
	pop hl
	jr nz, .is_line_tile
	xor a
	ld [wNarrowTextPos], a
	ld [wNarrowTextPos + 1], a
	ld a, e
	ld [hli], a
	pop de
	pop bc
	ret

.is_line_tile
	; get the column within the text box
	push hl
	ld bc, $10000 - (wTilemap + TEXTBOX_INNERY * SCREEN_WIDTH + TEXTBOX_INNERX)
	add hl, bc
	ld a, l
	sub SCREEN_WIDTH * 2
	jr nc, .got_column
	ld a, l
.got_column
	pop hl
	add a
	add a
	add a
	ld [wNarrowTextStartX], a
	ld [wNarrowTextX], a
	ld a, l
	ld [wNarrowTextStart], a
	ld a, h
	ld [wNarrowTextStart + 1], a
	call ResetNarrowLine

.got_position
	push hl
	ld a, e
	sub FIRST_VWF_CHAR
	jr nc, .valid
	ld a, FAILSAFE_VWF_CHAR - FIRST_VWF_CHAR
.valid
	ld c, a
	ld b, 0
	ld hl, VWFWidths
	add hl, bc
	ld b, [hl]

	; Drop anything that doesn't fit, including any narrower letters after it.
	ld a, [wNarrowTextX]
	add b
	cp TEXTBOX_INNERW * TILE_WIDTH + 1
	jr c, .fits
	ld a, TEXTBOX_INNERW * TILE_WIDTH + 1
	ld [wNarrowTextX], a
	pop hl
	jmp .save_position

.fits
	; Record the character, for text commands that edit the line.
	push bc
	ld hl, wNarrowTextLength
	ld a, [hl]
	cp NARROW_LINE_LENGTH
	jr nc, .recorded
	inc [hl]
	add LOW(wNarrowTextLine + 1)
	ld l, a
	adc HIGH(wNarrowTextLine + 1)
	sub l
	ld h, a
	ld [hl], e
.recorded
	pop bc

	; de = letter graphics
	ld l, c
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	ld de, VWFCharacterGFX
	add hl, de
	ld d, h
	ld e, l

	ld a, [wNarrowTextX]
	and TILE_WIDTH - 1
	ld c, a
	push bc
	ld hl, wNarrowTextTiles
	ld b, TILE_1BPP_SIZE
.row
	ld a, [de]
	inc de
	push de
	ld d, a
	ld e, 0
	ld a, c
	and a
	jr z, .shifted
.shift
	srl d
	rr e
	dec a
	jr nz, .shift
.shifted
	ld a, [hl]
	or d
	ld [hl], a
	push hl
	ld a, l
	add TILE_1BPP_SIZE
	ld l, a
	adc h
	sub l
	ld h, a
	ld a, [hl]
	or e
	ld [hl], a
	pop hl
	inc hl
	pop de
	dec b
	jr nz, .row
	pop bc
	pop hl

	; b = width, c = offset within the tile
	ld a, [wNarrowTextX]
	add b
	ld [wNarrowTextX], a
	ld a, b
	add c
	ld b, a ; pixels used in the two tiles
	cp TILE_WIDTH + 1
	ld c, 1
	jr c, .got_tile_count
	inc c
.got_tile_count
	push bc
	push hl
	ld a, [wNarrowTextEnabled]
	cp NARROW_REDRAWN
	ld a, [hl]
	ld de, wNarrowTextTiles
	call nz, UploadNarrowTiles
	pop hl
	pop bc
	ld a, b
	cp TILE_WIDTH
	jr c, .save_position

	; Move on to the next tile
	inc hl
	push hl
	ld de, wNarrowTextTiles
	ld hl, wNarrowTextTiles + TILE_1BPP_SIZE
	ld b, TILE_1BPP_SIZE
.move
	ld a, [hl]
	ld [de], a
	xor a
	ld [hli], a
	inc de
	dec b
	jr nz, .move
	pop hl

.save_position
	ld a, l
	ld [wNarrowTextPos], a
	ld a, h
	ld [wNarrowTextPos + 1], a
	pop de
	pop bc
	ret

ResetNarrowLine:
	push hl
	push bc
	xor a
	ld [wNarrowTextLength], a
	ld hl, wNarrowTextTiles
	ld bc, TILE_1BPP_SIZE * 2
	rst ByteFill
	ld a, '@'
	ld [wNarrowTextLine], a
	pop bc
	pop hl
	ret

_RewindNarrowText::
; Remove the characters from hl onwards in wNarrowTextLine from the current line.
; Return the coordinates to continue from in hl.
	push bc
	push de
	ld bc, $10000 - (wNarrowTextLine + 1)
	add hl, bc
	ld c, l ; characters to keep
	ld a, [wNarrowTextX]
	ld b, a
	push bc

	ld a, [wNarrowTextStartX]
	ld [wNarrowTextX], a
	ld hl, wNarrowTextStart
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld [wNarrowTextPos], a
	ld a, h
	ld [wNarrowTextPos + 1], a
	call ResetNarrowLine
	ld a, [wNarrowTextEnabled]
	push af
	ld a, NARROW_REDRAWN
	ld [wNarrowTextEnabled], a
	ld de, wNarrowTextLine + 1
	ld a, c
	and a
	jr z, .redrawn
.redraw
	ld a, [de]
	inc de
	call _PlaceNarrowChar
	dec c
	jr nz, .redraw
.redrawn
	pop af
	ld [wNarrowTextEnabled], a
	pop bc

	; Blank what remains of the removed characters.
	push hl
	ld a, [wNarrowTextX]
	cp TEXTBOX_INNERW * TILE_WIDTH
	jr nc, .done
	call .GetColumn
	ld c, a
	ld a, b
	call .GetColumn
	sub c
	ld b, a ; how many more tiles to blank
	inc b
	ld de, wNarrowTextTiles
.blank
	push bc
	push hl
	ld a, [hl]
	ld c, 1
	call UploadNarrowTiles
	pop hl
	inc hl
	pop bc
	ld de, NarrowTextBlankTiles
	dec b
	jr nz, .blank
.done
	pop hl
	pop de
	pop bc
	ret

.GetColumn:
	rrca
	rrca
	rrca
	and %11111
	cp TEXTBOX_INNERW
	ret c
	ld a, TEXTBOX_INNERW - 1
	ret

_TextScroll::
; Move the message box text up by a row.
	ldh a, [hBGMapMode]
	push af
	ld a, [wNarrowTextCells]
	and a
	jr z, .move_tiles
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	hlcoord TEXTBOX_INNERX, TEXTBOX_INNERY, wAttrmap
	decoord TEXTBOX_INNERX, TEXTBOX_INNERY - 1, wAttrmap
	call .MoveRows
	hlcoord TEXTBOX_INNERX, TEXTBOX_INNERY + 2, wAttrmap
	ld c, TEXTBOX_INNERW
.reset_bank
	res B_BG_BANK1, [hl]
	inc hl
	dec c
	jr nz, .reset_bank
.move_tiles
	hlcoord TEXTBOX_INNERX, TEXTBOX_INNERY
	decoord TEXTBOX_INNERX, TEXTBOX_INNERY - 1
	call .MoveRows
	hlcoord TEXTBOX_INNERX, TEXTBOX_INNERY + 2
	ld a, ' '
	ld bc, TEXTBOX_INNERW
	rst ByteFill
	ld a, [wNarrowTextCells]
	and a
	call nz, ShowNarrowTextRows
	pop af
	ldh [hBGMapMode], a
	ld c, 5
	jmp DelayFrames

.MoveRows:
	ld a, TEXTBOX_INNERH - 1
.row
	push af
	ld bc, TEXTBOX_INNERW
	rst CopyBytes
	inc de
	inc de
	inc hl
	inc hl
	pop af
	dec a
	jr nz, .row
	ret

ScrollRadioText::
; Move the bottom line to the top, and leave the bottom line empty.
	ldh a, [hBGMapMode]
	push af
	ld a, [wNarrowTextCells]
	and a
	jr z, .move
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	hlcoord 0, TEXTBOX_INNERY + 1, wAttrmap
	decoord 0, TEXTBOX_INNERY - 1, wAttrmap
	ld bc, SCREEN_WIDTH * 2
	rst CopyBytes
.move
	hlcoord 0, TEXTBOX_INNERY + 1
	decoord 0, TEXTBOX_INNERY - 1
	ld bc, SCREEN_WIDTH * 2
	rst CopyBytes
	call ClearBottomRadioLine
	pop af
	ldh [hBGMapMode], a
	ret

ClearBottomRadioLine::
	hlcoord TEXTBOX_INNERX, TEXTBOX_INNERY + 1
	lb bc, 2, TEXTBOX_INNERW
	call ClearBox
	; The next line gets the tiles that the top one has on screen, so take them
	; off first.
	ld a, [wNarrowTextCells]
	and a
	ret z
	call CopyTextboxRowsWithoutTransfer
	jmp _NextNarrowTextLine

CheckNarrowTextCells::
; Set wNarrowTextCells to whether there are any line tiles on screen.
	xor a
	ld [wNarrowTextCells], a
UpdateNarrowTextCells::
; Find which cells of the text lines have line tiles. Anything else that has been
; placed over them is meant for bank 0.
	xor a
	jr _UpdateNarrowTextCells

KeepNarrowTextCells::
; A new color layout resets the attributes of the whole screen. If the message
; box is still there, then its line tiles need to remain in bank 1.
	ld a, [wNarrowTextCells]
	and a
	ret z
	ld a, TRUE
	call _UpdateNarrowTextCells
	; If the box has changed instead, then its tiles have to change at once too.
	jmp CopyTextboxRowsWithoutTransfer

_UpdateNarrowTextCells:
	push hl
	push de
	push bc
	ld b, a ; whether to keep line tiles in bank 1
	ld a, [wNarrowTextCells]
	and a
	jr nz, .got_map
	; Don't trust the map if something else has filled the screen since.
	ld hl, wNarrowTextCellMap
	ld c, TEXTBOX_INNERW * 2
.clear_map
	ld [hli], a
	dec c
	jr nz, .clear_map
.got_map
	ld de, wNarrowTextCellMap
	hlcoord TEXTBOX_INNERX, TEXTBOX_INNERY
	call .Row
	hlcoord TEXTBOX_INNERX, TEXTBOX_INNERY + 2
	call .Row
	jmp PopBCDEHL

.Row:
	ld c, 0
.loop
	push hl
	ld a, [hl]
	sub c
	cp NARROW_TEXT_TILE
	jr z, .line_tile
	cp NARROW_TEXT_TILE + TEXTBOX_INNERW
	jr z, .line_tile
	cp NARROW_PIC_TEXT_TILE
	jr z, .line_tile
	cp NARROW_PIC_TEXT_TILE + TEXTBOX_INNERW
	jr z, .line_tile
	cp NARROW_PC_TEXT_TILE
	jr z, .maybe_pc_tile
	cp NARROW_PC_TEXT_TILE + TEXTBOX_INNERW
	jr nz, .not_line_tile
.maybe_pc_tile
	ld a, [wNarrowTextTile]
	cp NARROW_PC_TEXT_TILE
	jr z, .line_tile
.not_line_tile
	ld a, [de]
	and a
	jr z, .next
	xor a
	ld [de], a
	or b
	jr nz, .next ; it has just been given its attributes
	call .GetAttributes
	res B_BG_BANK1, [hl]
	jr .next

.line_tile
	call .GetAttributes
	bit B_BG_BANK1, [hl]
	jr nz, .is_in_bank
	ld a, [de]
	and b
	ld [de], a
	jr z, .next
	set B_BG_BANK1, [hl]
.is_in_bank
	ld a, TRUE
	ld [de], a
	ld [wNarrowTextCells], a
.next
	pop hl
	inc hl
	inc de
	inc c
	ld a, c
	cp TEXTBOX_INNERW
	jr nz, .loop
	ret

.GetAttributes:
	push de
	ld de, NARROW_TILEMAP_TO_ATTRMAP
	add hl, de
	pop de
	ret

IsNarrowTextCell:
; Return carry if the tile at hl with the attributes at bc is a line tile.
	ld a, [bc]
	bit B_BG_BANK1, a
	ret z
	ld a, [hl]
	sub NARROW_TEXT_TILE
	cp NARROW_PIC_TEXT_TILE + TEXTBOX_INNERW * 2 - NARROW_TEXT_TILE
	ret

SaveNarrowTextCells::
; Remember which cells have line tiles in wTempTileMap, which has no attributes.
	ld a, [wNarrowTextCells]
	ld [wNarrowTextSaved], a
	and a
	ret z
	ld a, [wNarrowTextSerial]
	ld [wNarrowTextSavedSerial], a
	hlcoord TEXTBOX_INNERX, TEXTBOX_INNERY, wAttrmap
	ld de, wNarrowTextSavedCells
	ld bc, TEXTBOX_INNERW
	rst CopyBytes
	hlcoord TEXTBOX_INNERX, TEXTBOX_INNERY + 2, wAttrmap
	ld bc, TEXTBOX_INNERW
	rst CopyBytes
	ret

LoadNarrowTextCells::
; Apply the above after loading wTempTileMap. Lines that have since been
; replaced by other text become blank.
	ld hl, wNarrowTextCells
	ld a, [wNarrowTextSaved]
	or [hl]
	ret z
	hlcoord TEXTBOX_INNERX, TEXTBOX_INNERY
	ld de, wNarrowTextSavedCells
	call .Row
	hlcoord TEXTBOX_INNERX, TEXTBOX_INNERY + 2
	call .Row
	jmp UpdateNarrowTextCells

.Row:
	ld c, TEXTBOX_INNERW
.loop
	push hl
	ld a, [wNarrowTextSaved]
	and a
	jr z, .ordinary
	ld a, [de]
	bit B_BG_BANK1, a
	jr z, .ordinary
	push hl
	ld hl, wNarrowTextSavedSerial
	ld a, [wNarrowTextSerial]
	cp [hl]
	pop hl
	jr nz, .replaced
	push de
	ld de, NARROW_TILEMAP_TO_ATTRMAP
	add hl, de
	pop de
	set B_BG_BANK1, [hl]
	jr .next

.replaced
	ld [hl], ' '
.ordinary
	push de
	ld de, NARROW_TILEMAP_TO_ATTRMAP
	add hl, de
	pop de
	res B_BG_BANK1, [hl]
.next
	pop hl
	inc hl
	inc de
	dec c
	jr nz, .loop
	ret

SetBattleTextboxAttributes::
; Give the battle text box its palette, but leave any line tiles as such.
	hlcoord TEXTBOX_X, TEXTBOX_Y
	ld de, (TEXTBOX_INNERH + 2) * SCREEN_WIDTH
.loop
	push hl
	ld bc, NARROW_TILEMAP_TO_ATTRMAP
	add hl, bc
	ld b, h
	ld c, l
	pop hl
	call IsNarrowTextCell
	sbc a
	and BG_BANK1
	or PAL_BATTLE_BG_TEXT
	ld [bc], a
	inc hl
	dec de
	ld a, d
	or e
	jr nz, .loop
	ret

GetNarrowCharWidth::
; Return the width in pixels of character a in a.
	sub FIRST_VWF_CHAR
	jr nc, .valid
	ld a, FAILSAFE_VWF_CHAR - FIRST_VWF_CHAR
.valid
	push hl
	add LOW(VWFWidths)
	ld l, a
	adc HIGH(VWFWidths)
	sub l
	ld h, a
	ld a, [hl]
	pop hl
	ret

GetNarrowTextX::
; Return in a how many pixels of the text line come before coordinates de.
	ld a, [wNarrowTextPos]
	cp e
	jr nz, .new_position
	ld a, [wNarrowTextPos + 1]
	cp d
	ld a, [wNarrowTextX]
	ret z
.new_position
	ld a, e
	sub LOW(wTilemap + TEXTBOX_INNERY * SCREEN_WIDTH + TEXTBOX_INNERX)
	cp SCREEN_WIDTH * 2
	jr c, .got_column
	sub SCREEN_WIDTH * 2
.got_column
	add a
	add a
	add a
	ret

PlaceNarrowCellChar:
; Continue _PlaceNarrowChar by drawing character e into wNarrowCellTiles. The
; coordinates in hl stay the same until the string goes on to another line.
	push hl
	ld a, [wNarrowCellPos]
	cp l
	jr nz, .new_line
	ld a, [wNarrowCellPos + 1]
	cp h
	jr z, .got_line
.new_line
	call StartNarrowCells
	ld a, [wNarrowCellCount]
	add a
	add a
	add a
	ld [wNarrowCellOffset], a
.got_line
	ld a, e
	call GetNarrowCharWidth
	ld d, a

	; Drop anything that doesn't fit, including any narrower letters after it.
	; The last column of a letter is blank, so it doesn't have to.
	ld a, [wNarrowCellCount]
	add a
	add a
	add a
	add 2
	ld b, a
	ld a, [wNarrowCellX]
	ld c, a
	add d
	cp b
	jr c, .fits
	ld a, $ff - TILE_WIDTH
	ld [wNarrowCellX], a
	jr .done

.fits
	ld [wNarrowCellX], a
	; de = letter graphics
	ld a, e
	sub FIRST_VWF_CHAR
	jr nc, .valid
	ld a, FAILSAFE_VWF_CHAR - FIRST_VWF_CHAR
.valid
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	ld de, VWFCharacterGFX
	add hl, de
	ld d, h
	ld e, l
	; hl = the tile that the letter starts in
	ld a, c
	and TILE_WIDTH - 1
	ld b, a
	xor c
	ld hl, wNarrowCellOffset
	add [hl]
	ld l, a
	assert LOW(wNarrowCellTiles) == 0
	adc HIGH(wNarrowCellTiles)
	sub l
	ld h, a

	ldh a, [rWBK]
	push af
	ld a, BANK(wNarrowCellTiles)
	ldh [rWBK], a
	; Draw the letter from where it starts in that tile.
	ld a, b
	ld bc, .drawn
	push bc
	push hl
	add a
	add LOW(.Shifts)
	ld l, a
	adc HIGH(.Shifts)
	sub l
	ld h, a
	ld a, [hli]
	ld b, [hl]
	ld c, a
	pop hl
	push bc
	ret ; jumps to one of .Shifts, which returns to .drawn

.drawn
	pop af
	ldh [rWBK], a

.done
	pop hl
	pop de
	pop bc
	ret

.Shifts:
for x, TILE_WIDTH
	dw .Shift{d:x}
endr

for x, TILE_WIDTH
.Shift{d:x}:
	if x
		push de
	endc
.left_row{d:x}
	ld a, [de]
	inc de
	if x >= 4
		swap a
		and $0f
		rept x - 4
			srl a
		endr
	else
		rept x
			srl a
		endr
	endc
	or [hl]
	ld [hli], a
	ld a, l
	and TILE_1BPP_SIZE - 1
	jr nz, .left_row{d:x}
	if x
		pop de
		; Most letters fit in one tile. wNarrowCellX is already at the next one.
		ld a, [wNarrowCellX]
		dec a
		and TILE_WIDTH - 1
		cp x
		ret nc
.right_row{d:x}
		ld a, [de]
		inc de
		rept TILE_WIDTH - x
			add a
		endr
		or [hl]
		ld [hli], a
		ld a, l
		and TILE_1BPP_SIZE - 1
		jr nz, .right_row{d:x}
	endc
	ret
endr

StartNarrowCells:
; Go to the cells at hl for the next letter.
	ld a, l
	ld [wNarrowCellPos], a
	ld a, h
	ld [wNarrowCellPos + 1], a
	xor a
	ld [wNarrowCellX], a
	ret

UploadNarrowCells::
; Show what has been drawn for c cells at hl, including those on a second line.
; The cells tell which tiles to use, so they should already be in place.
	ld a, [hl]
	push af
	ld de, NARROW_TILEMAP_TO_ATTRMAP
	add hl, de
	ld b, 0
	bit B_BG_BANK1, [hl]
	jr z, .got_bank
	inc b
.got_bank
	ldh a, [rWBK]
	ld h, a
	ld a, BANK(wNarrowCellTiles)
	ldh [rWBK], a
	pop af
	push hl
	ld de, wNarrowCellTiles
	call UploadNarrowTilesToBank
	pop af
	ldh [rWBK], a
	ret

EnableNarrowCells::
; Draw strings in lines of up to c cells, the first of which is at hl.
	ld a, c
	ld [wNarrowCellCount], a
	xor a
	ld [wNarrowCellOffset], a
	call StartNarrowCells
	ld a, NARROW_CELLS
	ld [wNarrowTextEnabled], a
	push hl
	ldh a, [rWBK]
	push af
	ld a, BANK(wNarrowCellTiles)
	ldh [rWBK], a
	ld hl, wNarrowCellTiles
	ld bc, (TEXTBOX_INNERW * 2 + 1) * TILE_1BPP_SIZE
	xor a
	rst ByteFill
	pop af
	ldh [rWBK], a
	pop hl
	ret

_StartNarrowDescription::
; Prepare two lines of cells for a description at hl. If they are still there
; from the last one, then only their tiles have to change.
	push de
	push bc
	call CheckNarrowDescription
	ld a, FALSE ; no-optimize a = 0
	jr z, .got_cells
	push hl
	call GetDescriptionTileBase
	call PlaceNarrowTileRow
	pop hl
	push hl
	ld de, SCREEN_WIDTH * 2
	add hl, de
	call PlaceNarrowTileRow
	pop hl
	ld a, TRUE
.got_cells
	ld [wNarrowDescriptionIsNew], a
	ld c, TEXTBOX_INNERW
	call EnableNarrowCells
	pop bc
	pop de
	ret

_FinishNarrowDescription::
	push hl
	push de
	push bc
	xor a
	ld [wNarrowTextEnabled], a
	ld hl, wNarrowCellPos
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, [wNarrowCellOffset]
	and a
	jr z, .got_first_line
	ld de, -SCREEN_WIDTH * 2
	add hl, de
.got_first_line
	push hl
	call GetDescriptionTileBase
	cp SUMMARY_TILE_DESCRIPTION
	jr z, .summary
	; The text that this replaces might still be on screen. Copying a tile takes a
	; scanline, so finish that before the lines are drawn, or start after them.
.wait
	ldh a, [rLY]
	cp (TEXTBOX_INNERY + 2) * TILE_WIDTH - TEXTBOX_INNERW * 2 - 4
	jr c, .not_drawn
	cp (TEXTBOX_INNERY + 3) * TILE_WIDTH
	jr c, .wait
.not_drawn
	ld c, TEXTBOX_INNERW * 2
	call UploadNarrowCells
.uploaded
	pop hl
	ld a, [wNarrowDescriptionIsNew]
	and a
	jr z, .done
	; Cells in a message box have to appear along with their attributes.
	ld a, l
	cp LOW(wTilemap + TEXTBOX_INNERY * SCREEN_WIDTH + TEXTBOX_INNERX)
	call z, CopyTextboxRowsWithoutTransfer
.done
	jmp PopBCDEHL

.summary
	lb bc, SUMMARY_TILE_DESCRIPTION, SUMMARY_CELLS_DESCRIPTION
	call FinishSummaryString
	; The tiles are in bank 0 there, where no other text needs letters.
	pop hl
	ld de, NARROW_TILEMAP_TO_ATTRMAP
	add hl, de
	call .ResetBank
	ld de, SCREEN_WIDTH * 2 - TEXTBOX_INNERW
	add hl, de
	call .ResetBank
	jr .done

.ResetBank:
	ld c, TEXTBOX_INNERW
.reset_bank
	res B_BG_BANK1, [hl]
	inc hl
	dec c
	jr nz, .reset_bank
	ret

FinishSummaryString::
; Keep what has been drawn for c cells with tiles from b onwards in wSummaryScreenTiles
; until the summary screen replaces the last page.
	push hl
	push de
	push bc
	xor a
	ld [wNarrowTextEnabled], a
	ld hl, wSummaryScreenNewText
	ld a, b
	cp SUMMARY_TILE_SIDE_TEXT
	jr c, .bottom
	set SUMMARY_NEW_SIDE_TEXT_F, [hl]
	jr .got_panel
.bottom
	set SUMMARY_NEW_TEXT_F, [hl]
.got_panel
	; hl = wSummaryScreenTiles + (b - $80) * TILE_SIZE
	swap a
	ld l, a
	and $f
	ld h, a
	xor l
	ld l, a
	ld a, h
	assert LOW(wSummaryScreenTiles) == 0
	add HIGH(wSummaryScreenTiles) - 8
	ld h, a
	ldh a, [rWBK]
	push af
	ld a, BANK(wSummaryScreenTiles)
	assert BANK(wSummaryScreenTiles) == BANK(wNarrowCellTiles)
	ldh [rWBK], a
	ld de, wNarrowCellTiles
.tile
	ld b, TILE_1BPP_SIZE
.row
	ld a, [de]
	inc de
	ld [hli], a
	ld [hli], a
	dec b
	jr nz, .row
	dec c
	jr nz, .tile
	pop af
	ldh [rWBK], a
	jmp PopBCDEHL

CheckDescriptionBox::
; Return z if there is a message box with cells for a description.
	lda_coord TEXTBOX_X, TEXTBOX_Y
	cp '┌'
	ret nz
	lda_coord SCREEN_WIDTH - 1, SCREEN_HEIGHT - 1
	cp '┘'
	ret nz
	hlcoord TEXTBOX_INNERX, TEXTBOX_INNERY
	; fallthrough
CheckNarrowDescription:
; Return z if both lines at hl have the cells of a description.
	push hl
	push bc
	call GetDescriptionTileBase
	call .Row
	ld bc, SCREEN_WIDTH * 2 - TEXTBOX_INNERW
	add hl, bc
	call z, .Row
	pop bc
	pop hl
	ret

.Row:
	ld c, TEXTBOX_INNERW
.loop
	cp [hl]
	ret nz
	push hl
	ld de, NARROW_TILEMAP_TO_ATTRMAP
	add hl, de
	bit B_BG_BANK1, [hl]
	pop hl
	jr z, .no
	inc hl
	inc a
	dec c
	jr nz, .loop
	ret

.no
	or 1
	ret

StartMenuString::
; Draw the next string for c cells at hl.
	push de
	push bc
	call EnableNarrowCells
	jr FinishMenuString.popped

FinishMenuString::
; Show the string in the c cells at hl, which already have their tiles.
	push de
	push bc
	xor a
	ld [wNarrowTextEnabled], a
	; A prompt may be on screen already, so don't change its tiles while it is drawn.
	ld a, l
	cp LOW(wTilemap + (TEXTBOX_INNERY + 2) * SCREEN_WIDTH + TEXTBOX_INNERX)
	jr nz, .not_drawn
.wait
	ldh a, [rLY]
	cp (TEXTBOX_INNERY + 2) * TILE_WIDTH - TEXTBOX_INNERW - 1
	jr c, .not_drawn
	cp (TEXTBOX_INNERY + 3) * TILE_WIDTH
	jr c, .wait
.not_drawn
	push hl
	call UploadNarrowCells
	pop hl
.popped
	pop bc
	pop de
	ret

PlaceNarrowMenuItem::
; Print wMenuItemName at hl with tiles from the set that [wMenuTileSet] gives, and return
; carry. If it starts with a number, or there are no tiles left, then do nothing.
	ld a, [wMenuItemName]
	cp ' '
	ret z
	cp '×' ; digits come after it
	ret nc
	push hl
	push de
	push bc
	ld c, TEXTBOX_INNERW
	call EnableNarrowCells
	push hl
	ld de, wMenuItemName
	rst PlaceString
	xor a
	ld [wNarrowTextEnabled], a
	; The last column of a letter is blank.
	ld a, [wNarrowCellX]
	add TILE_WIDTH - 2
	rrca
	rrca
	rrca
	and %11111
	ld c, a
	call .GetTiles
	pop hl
	jr nc, .done
	ld a, [wMenuTileSet]
	bit MENU_TILES_ONLY_F, a
	jr nz, .only_tiles
	call PlaceNarrowCellsInBank1
	call UploadNarrowCells
	; These can be where a message was, so don't let it take their attributes. Cells
	; that still have its tiles will be found again.
	ld hl, wNarrowTextCellMap
	ld bc, TEXTBOX_INNERW * 2
	xor a
	rst ByteFill
.narrow
	scf
.done
	jmp PopBCDEHL

.only_tiles
	ldh a, [rWBK]
	push af
	ld a, BANK(wNarrowCellTiles)
	ldh [rWBK], a
	ld a, b
	ld b, 1
	ld de, wNarrowCellTiles
	call UploadNarrowTilesToBank
	pop af
	ldh [rWBK], a
	jr .narrow

.GetTiles:
; Return the first of c tiles in b, and carry if there are that many.
	ld a, [wMenuTileSet]
	and ~(1 << MENU_TILES_ONLY_F)
	dec a
	add a
	add a
	ld e, a
	ld d, 0
	ld hl, NarrowMenuTiles
	add hl, de
	ld de, wMenuTilesUsed
	call .TryRange
	ret c
	inc de
.TryRange:
	ld a, [hli]
	ld b, a
	ld a, [de]
	add c
	cp [hl]
	jr c, .fits
	jr z, .fits
	inc hl
	and a
	ret

.fits
	push af
	ld a, [de]
	add b
	ld b, a
	pop af
	ld [de], a
	scf
	ret

NarrowMenuTiles:
; two ranges for each set: first tile, how many
	table_width 4
	db NARROW_MAP_TILE,    16, NARROW_MAP_TILE_2, 9
	db NARROW_ROOM_TILE,   50, 0, 0
	db NARROW_MAIL_TILE,   35, 0, 0
	db NARROW_PC_TILE,     26, NARROW_PC_TILE_2, 15
	db NARROW_SCREEN_TILE, 61, 0, 0
	db NARROW_PARTY_TILE,  11, 0, 0
	db BOX_MENU_TILE,      24, BOX_MENU_TILE_2, 22
	db DECO_MENU_TILE,     10, DECO_MENU_TILE_2, 5
	assert_table_length NUM_MENU_TILE_SETS

PlaceCenteredLabel::
; Print string de, which has to be in RAM, in the middle of the c cells at hl, with
; bank 1 tiles from b onwards.
	call PlaceNarrowCellsInBank1
	call DrawCenteredLabel
	jmp FinishMenuString

DrawCenteredLabel::
; Draw that string for c cells at hl, but don't show it yet.
	push hl
	push bc
	push de
	call EnableNarrowCells
	ld a, [wNarrowCellCount]
	add a
	add a
	add a
	inc a ; the last column of a letter is blank
	ld b, a
	pop de
	push de
.loop
	ld a, [de]
	inc de
	cp '@'
	jr z, .got_width
	call GetNarrowCharWidth
	ld c, a
	ld a, b
	sub c
	ld b, a
	jr .loop
.got_width
	srl b
	ld a, b
	ld [wNarrowCellX], a
	pop de
	rst PlaceString
	pop bc
	pop hl
	ret

PlaceNarrowCells::
; Place c cells at hl, with tiles from b onwards. Advances b.
	push hl
	push bc
	ld a, b
.loop
	ld [hli], a
	inc a
	dec c
	jr nz, .loop
	pop bc
	ld b, a
	pop hl
	ret

InitNarrowListNames::
; Use the tiles from b onwards for a list with names in c slots. That has to be one
; more than can be on screen, so that a name which scrolls in has one to itself.
	ld e, NARROW_LIST_NAME_TILES
	jr _InitNarrowListNames

InitBoxListNames::
	lb bc, BOX_LIST_TILE, BOX_LIST_ROWS + 1
	ld e, BOX_LIST_CELLS
	jr _InitNarrowListNames

InitFloorListNames::
	lb bc, FLOOR_TILE, FLOOR_SLOTS
	ld e, FLOOR_CELLS
	jr InitNarrowListNamesInBank1

InitDecorationListNames::
	lb bc, 0, DECO_LIST_SLOTS
	ld e, DECO_LIST_CELLS
	call InitNarrowListNamesInBank1
	ld hl, wNarrowListNames + 2
	ld de, .DecorationTiles
	ld c, DECO_LIST_SLOTS
.decoration_loop
	ld a, [de]
	inc de
	ld [hli], a
	inc hl
	inc hl
	dec c
	jr nz, .decoration_loop
	ret

.DecorationTiles:
; These fit between the tiles of the map, those of a message, and the blank one at $7f.
; They're used from the last one on, and the menus behind the list have the first five.
; A list that's long enough to use those covers the entries that have the same tiles.
	table_width 1
	db $9c, $aa, $8e, $80, $67
	db DECO_LIST_TILE_0, $59, $e1, $ef
	assert_table_length DECO_LIST_SLOTS

InitNarrowListNamesInBank1::
; The same for names of e cells each, with bank 1 tiles that don't go past $7f or $ff.
	set 7, e
_InitNarrowListNames:
	ld a, e
	ld [wNarrowListNameCells], a
	res 7, e
	ld a, c
	ld [wNarrowListNameCount], a
	ld hl, wNarrowListNames
.loop
	ld a, -1
	ld [hli], a
	ld [hli], a
	ld a, b
	ld [hli], a
	add e
	ld b, a
	dec c
	jr nz, .loop
	ret

PlaceNarrowListName::
; Place the name with index e (or -1 for "Cancel") of kind d at hl in a list. It's
; only drawn if that hasn't been done since it was last on screen.
	push hl
	ld hl, wNarrowListNames
	ld a, [wNarrowListNameCount]
	ld b, a
	ld c, 0
.find
	ld a, [hli]
	cp d
	jr nz, .next
	ld a, [hl]
	cp e
	jr z, .found
.next
	inc hl
	inc hl
	ld a, c
	add NARROW_LIST_NAME_ENTRY
	ld c, a
	dec b
	jr nz, .find

	; Replace the name that hasn't been used for the longest time.
	dec hl
	ld b, [hl]
	ld a, c
	sub NARROW_LIST_NAME_ENTRY
	ld c, a
	call .MoveToFront
	push bc
	push de
	call .GetName
.got_name
	pop de
	pop bc
	pop hl
	call .PlaceCells
	push bc
	push hl
	call EnableNarrowCells
	ld de, wStringBuffer1
	rst PlaceString
	pop hl
	pop bc
	jmp FinishMenuString

.found
	dec hl
	ld a, [hli]
	ld d, a
	inc hl
	ld b, [hl]
	call .MoveToFront
	pop hl
	; fallthrough

.PlaceCells:
; Place cells for the first name, with tiles from b onwards, and return how many in c.
	ld a, [wNarrowListNames]
	cp NARROW_LIST_MOVE
	ld c, NARROW_LIST_MOVE_CELLS
	jmp z, PlaceNarrowCells
	ld a, [wNarrowListNameCells]
	ld c, a
	res 7, c
	add a
	jmp nc, PlaceNarrowCells
	ld a, [wNarrowListNames]
	cp NARROW_LIST_DECORATION
	jmp nz, PlaceNarrowCellsInBank1
	ld a, b
	cp DECO_LIST_TILE_0
	jmp nz, PlaceNarrowCellsInBank1
	; The menu behind may have had bank 1 tiles in the same place.
	push hl
	push bc
	ld de, NARROW_TILEMAP_TO_ATTRMAP
	add hl, de
.bank0_loop
	res B_BG_BANK1, [hl]
	inc hl
	dec c
	jr nz, .bank0_loop
	pop bc
	pop hl
	jmp PlaceNarrowCells

.MoveToFront:
; Put entry deb first, and the c bytes before the one that ends at hl after it.
	ld a, c
	and a
	jr z, .moved
.move
	dec hl
	dec hl
	dec hl
	ld a, [hli]
	inc hl
	inc hl
	ld [hld], a
	dec c
	jr nz, .move
.moved
	ld a, b
	ld [hld], a
	ld a, e
	ld [hld], a
	ld [hl], d
	ret

.GetName:
; Get name e of kind d in wStringBuffer1.
	ld a, e
	inc a
	jr z, .cancel
	dec a
	ld [wNamedObjectIndex], a
	ld a, d
	call StackJumpTable

.Jumptable:
	table_width 2
	dw GetItemName
	dw GetKeyItemName
	dw GetExpCandyName
	dw GetTMHMName
	dw GetMoveName
	dw .GetMailAuthor
	dw GetApricornName
	dw .GetBoxName
	dw .GetBoxThemeName
	dw .GetFloorName
	dw .GetDecorationName
	assert_table_length NUM_NARROW_LIST_KINDS

.GetMailAuthor:
	ld a, e
	farcall MailboxPC_GetMailAuthor
	ld hl, wStringBuffer1
	jmp CopyName2

.GetBoxName:
	ld b, e
	farjp GetBoxName

.GetFloorName:
	farjp GetFloorName

.GetDecorationName:
	farjp GetDecorationListName

.GetBoxThemeName:
	farjp GetBoxThemeName

.cancel
	ld hl, .CancelString
	ld de, wStringBuffer1
	ld bc, .CancelStringEnd - .CancelString
	rst CopyBytes
	ret

.CancelString:
	db "Cancel@"
.CancelStringEnd:

PlaceNarrowMoveList::
; List the moves in wListMoves_MoveIndicesBuffer on four rows at hl, in a box that
; has just been drawn, and put it on screen. Expects [hBGMapMode] to be off.
	; The box has replaced any message, so its lines don't need their attributes.
	call CheckNarrowTextCells
	push hl
	ld de, wListMoves_MoveIndicesBuffer
	lb bc, NARROW_MOVE_TILE, 0
.loop
	push bc
	push de
	push hl
	ld a, [de]
	ld de, .NoMove
	and a
	jr z, .got_name
	ld [wNamedObjectIndex], a
	ld a, c
	ld [wNumMoves], a
	push bc
	ld a, [wMoveSelectionMenuType]
	and a
	jr nz, .party
	farcall GetUserMoveName
	jr .named
.party
	farcall GetPartyMoveName
.named
	pop bc
.got_name
	ld c, NARROW_MOVE_CELLS
	call PlaceNarrowCellsInBank1
	push bc
	push hl
	call EnableNarrowCells
	rst PlaceString
	pop hl
	pop bc
	; These tiles might already be on screen, if the order of the moves has changed.
.wait
	ldh a, [rLY]
	cp (17 - NUM_MOVES * 2) * TILE_WIDTH - NARROW_MOVE_CELLS - 1
	jr c, .not_drawn
	cp 17 * TILE_WIDTH
	jr c, .wait
.not_drawn
	call FinishMenuString
	pop hl
	ld de, SCREEN_WIDTH
	add hl, de
	pop de
	inc de
	pop bc
	ld a, b
	add NARROW_MOVE_CELLS
	ld b, a
	inc c
	ld a, c
	cp NUM_MOVES
	jr nz, .loop
	pop hl
	ld a, l
	cp LOW(wTilemap + (17 - NUM_MOVES) * SCREEN_WIDTH + 6)
	jr z, .in_message_box
	ld b, 0
	jmp SafeCopyTilemapAtOnce
.in_message_box
	jmp CopyTextboxRowsAtOnce

.NoMove:
	db "-@"

CloseNarrowMoveList::
; Bring back what was in the message box before the above, along with its attributes.
	hlcoord 6, 17 - NUM_MOVES, wAttrmap
	bit B_BG_BANK1, [hl]
	ret z
	ldh a, [hBGMapMode]
	push af
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	ld b, NUM_MOVES
.row
	ld c, NARROW_MOVE_CELLS
.cell
	res B_BG_BANK1, [hl]
	inc hl
	dec c
	jr nz, .cell
	ld de, SCREEN_WIDTH - NARROW_MOVE_CELLS
	add hl, de
	dec b
	jr nz, .row
	call LoadTempTileMapToTileMap
	call CopyTextboxRowsAtOnce
	pop af
	ldh [hBGMapMode], a
	ret

PlaceNarrowCellsInBank1::
; Place c cells at hl, with bank 1 tiles from b onwards.
	push hl
	push de
	push bc
	call PlaceNarrowCells
	ld de, NARROW_TILEMAP_TO_ATTRMAP
	add hl, de
.loop
	set B_BG_BANK1, [hl]
	inc hl
	dec c
	jr nz, .loop
	jmp PopBCDEHL

DEF NARROW_DIGIT_WIDTH EQU 5
DEF NARROW_SLASH_WIDTH EQU 4

InitHUDNames::
; There are no names beside the HP bars yet.
	ld a, BANK("HUD Names")
	call StackCallInWRAMBankA
.Function:
	xor a
	ld [wEnemyHUDName], a
	ld [wPlayerHUDName], a
	ret

RestoreHUDNames::
; Draw the names beside the HP bars again if loading the font has replaced them. Do this
; before their cells are back on screen.
	ld a, BANK("HUD Names")
	call StackCallInWRAMBankA
.Function:
	ld a, [wPlayerHUDName]
	and a
	ld a, [wPlayerHUDNameLost]
	call nz, .RestorePlayer
	ld a, [wEnemyHUDName]
	and a
	ret z
	ld a, [wEnemyHUDNameLost]
	and a
	ret z
	jr DrawEnemyHUDName

.RestorePlayer:
	and a
	ret z
	jr DrawPlayerHUDName

PlacePlayerHUDName::
; Show the name of the player's Pokémon above its HP bar.
	hlcoord HUD_PLAYER_X, 7
	lb bc, HUD_PLAYER_TILE, HUD_PLAYER_TILES
	call PlaceNarrowCells
	hlcoord HUD_PLAYER_X + HUD_PLAYER_TILES, 7
	lb bc, HUD_PLAYER_TILE_2, HUD_NAME_CELLS - HUD_PLAYER_TILES
	call PlaceNarrowCells
	ld a, BANK("HUD Names")
	call StackCallInWRAMBankA
.Function:
	ld hl, wPlayerHUDNameLost
	ld de, wBattleMonNickname
	call UpdateHUDName
	ret z
DrawPlayerHUDName:
	xor a
	ld [wPlayerHUDNameLost], a
	ld de, wPlayerHUDName
.got_name
	; The last column of a letter is blank.
	lb bc, HUD_NAME_CELLS * TILE_WIDTH + 1, HUD_PLAYER_INDENT
	call GetNarrowIndent
	call DrawHUDName
	ld a, HUD_PLAYER_TILE
	ld c, HUD_PLAYER_TILES
	call UploadHUDNameTiles
	ld a, HUD_PLAYER_TILE_2
	ld c, HUD_NAME_CELLS - HUD_PLAYER_TILES
	ld de, wNarrowCellTiles + HUD_PLAYER_TILES * TILE_1BPP_SIZE
	jr UploadHUDNameTiles

GetNarrowIndent:
; Return in a how many pixels to leave in front of string de, which has to end within b pixels.
; This is c, or less for strings that are too long for that.
	push de
.loop
	ld a, [de]
	inc de
	cp '@'
	jr z, .got_width
	call GetNarrowCharWidth
	cpl
	inc a
	add b
	ld b, a
	jr .loop
.got_width
	pop de
	ld a, b
	cp c
	ret c
	ld a, c
	ret

PlaceEnemyHUDName::
; Show the name of the enemy Pokémon above its HP bar.
	hlcoord 1, 0
	lb bc, HUD_ENEMY_TILE, HUD_NAME_CELLS
	call PlaceNarrowCells
	ld a, [wBattleType]
	cp BATTLETYPE_GHOST
	ld de, GhostNicknameText
	jr z, .got_name
	ld de, wEnemyMonNickname
.got_name
	ld a, BANK("HUD Names")
	call StackCallInWRAMBankA
.Function:
	ld hl, wEnemyHUDNameLost
	call UpdateHUDName
	ret z
DrawEnemyHUDName:
	xor a
	ld [wEnemyHUDNameLost], a
	ld de, wEnemyHUDName
.got_name
	xor a
	call DrawHUDName
	ld a, HUD_ENEMY_TILE
	ld c, HUD_NAME_CELLS
	; fallthrough

UploadHUDNameTiles:
; Copy c tiles at de to those from a onwards.
	ld h, a
	ldh a, [rWBK]
	push af
	ld a, BANK(wNarrowCellTiles)
	ldh [rWBK], a
	ld a, h
	ld b, 0
	call UploadNarrowTilesToBank
	pop af
	ldh [rWBK], a
	ret

UpdateHUDName:
; Return z if the tiles still show string de, which is then after hl. Otherwise copy it there.
	ld a, [hli]
	ld b, a
	ld c, MON_NAME_LENGTH
.loop
	ld a, [de]
	inc de
	cp [hl]
	jr z, .same
	inc b
.same
	ld [hli], a
	cp '@'
	jr z, .done
	dec c
	jr nz, .loop
	; always end the copy
	dec hl
	ld [hl], '@'
.done
	ld a, b
	and a
	ret

DrawHUDName:
; Draw string de, a pixels to the right of its first cell, and wait until neither name is being
; drawn on screen. Return the tiles in de.
	ld b, a
	ld a, [wNarrowTextEnabled]
	push af ; this can be in the middle of a message
	push bc
	ld c, HUD_NAME_CELLS
	hlcoord 1, 0 ; only tells lines apart
	call EnableNarrowCells
	pop bc
	ld a, b
	ld [wNarrowCellX], a
	rst PlaceString
	pop af
	ld [wNarrowTextEnabled], a
	ld de, wNarrowCellTiles
	ldh a, [rLCDC]
	bit B_LCDC_ENABLE, a
	ret z
	; The tiles take less than 24 lines.
.wait
	ldh a, [rLY]
	sub 8 * TILE_WIDTH
	cp $88 - 24 - 8 * TILE_WIDTH
	jr nc, .wait
	ret

PlaceFameSpecies::
; Print species name de for the Hall of Fame, in cells from hl on. The longest ones start
; further to the left, so that they don't touch the gender symbol.
	lb bc, FAME_SPECIES_TILE, FAME_SPECIES_CELLS
	call PlaceNarrowCells
	lb bc, FAME_SPECIES_CELLS * TILE_WIDTH - FAME_SPECIES_GAP, FAME_SPECIES_INDENT
	call GetNarrowIndent
	ld c, FAME_SPECIES_CELLS
	push hl
	push bc
	push de
	push af
	call EnableNarrowCells
	pop af
	ld [wNarrowCellX], a
	pop de
	rst PlaceString
	pop bc
	pop hl
	jmp FinishMenuString

PlacePartyMonHP::
; Print the HP and max HP at de, which are both big-endian, for party slot a.
; The string buffers can have a name for the message that comes next.
	push af
	add sp, -8
	ld hl, sp + 0
	push hl
	push de
	ld a, ' '
	ld bc, STRLEN("nnn/nnn")
	rst ByteFill
	ld [hl], '@'
	pop de
	pop hl
	push hl
	push de
	lb bc, 2, 3
	call PrintNum
	pop de
	ld a, '/'
	ld [hli], a
	inc de
	inc de
	lb bc, 2, 3
	call PrintNum
	pop de ; string
	ld hl, sp + 9
	ld a, [hl] ; party slot
	push af
	hlcoord SCREEN_WIDTH - PARTY_HP_CELLS, 1
	ld bc, 2 * SCREEN_WIDTH
	rst AddNTimes
	pop af
	assert PARTY_HP_CELLS == 5
	ld b, a
	add a
	add a
	add b
	add PARTY_HP_TILE
	ld b, a
	ld c, PARTY_HP_CELLS
	call PlaceNarrowCells
	call StartMenuString
	; Spaces are narrower than digits, so every character gets a position of its
	; own to line the numbers up.
	ld a, PARTY_HP_CELLS * TILE_WIDTH - 6 * NARROW_DIGIT_WIDTH - NARROW_SLASH_WIDTH
.loop
	ld [wNarrowCellX], a
	ld b, a
	ld a, [de]
	inc de
	cp '@'
	jr z, .done
	ld c, NARROW_DIGIT_WIDTH
	cp '/'
	jr nz, .got_width
	ld c, NARROW_SLASH_WIDTH
.got_width
	cp ' '
	call nz, _PlaceNarrowChar
	ld a, b
	add c
	jr .loop

.done
	; HP can change while they are on screen, so don't copy tiles while they are drawn:
	; slot a is on lines a * 16 + 8 to a * 16 + 15, and the tiles take up to 8 lines.
	push hl
	ld hl, sp + 11
	ld a, [hl] ; party slot
	pop hl
	swap a
	ld b, a
	ldh a, [rLCDC]
	bit B_LCDC_ENABLE, a
	jr z, .not_drawn
.wait
	ldh a, [rLY]
	and $f0
	cp b
	jr z, .wait
.not_drawn
	ld c, PARTY_HP_CELLS
	call FinishMenuString
	add sp, 8
	pop af
	ret

PlaceNarrowPrompt::
; Place cells for a single line of text in the box at the bottom, which can be
; lower than a message box, and return them in hl and c for PlaceMenuString.
	push de
	ld a, [wNarrowTextCells]
	push af
	call GetNarrowTileBase
	add TEXTBOX_INNERW
	ld b, a
	ld c, TEXTBOX_INNERW
	hlcoord TEXTBOX_INNERX, TEXTBOX_INNERY + 2
	call PlaceNarrowCellsInBank1
	ld hl, wNarrowTextSerial
	inc [hl]
	call UpdateNarrowTextCells
	; If another message is on screen, then don't let this one show up inside it.
	pop af
	and a
	jr z, .done
	push bc
	ld a, b
	call BlankNarrowTiles
	pop bc
	push bc
	call CopyTextboxRowsAtOnce
	pop bc
.done
	hlcoord TEXTBOX_INNERX, TEXTBOX_INNERY + 2
	pop de
	ret
