; What the D-Terminal's screen looks like. Every page has the tabs on rows 0 and 1.

LoadPokegearScreenGFX:
; Expects the LCD to be off.
	ld hl, PokegearGFX
	ld de, vTiles2 tile GEAR_BLANK_TILE
	ld a, BANK(PokegearGFX)
	call FarDecompressToDE
	ld a, 1
	ldh [rVBK], a
	ld hl, PokegearTabsGFX
	ld de, vTiles0 tile GEAR_TABS_TILE
	ld a, BANK(PokegearTabsGFX)
	call FarDecompressToDE
	ld hl, PokegearDialGFX
	ld de, vTiles0 tile GEAR_PHONE_TILE
	ld a, BANK(PokegearDialGFX)
	call FarDecompressToDE
	xor a
	ldh [rVBK], a
	ret

LoadPokegearFrame:
; The selected frame and the arrow for more text come back with the font.
	ld hl, vTiles0 tile '┌'
	ld de, PokegearFrameGFX
	lb bc, BANK(PokegearFrameGFX), TEXTBOX_FRAME_TILES
	call Get2bpp
	ld hl, vTiles0 tile '▼'
	ld de, PokegearFrameGFX tile TEXTBOX_FRAME_TILES
	lb bc, BANK(PokegearFrameGFX), 1
	jmp Get2bpp

PlacePokegearPageTabs:
	ld a, [wPokegearFlags]
	ld b, 1 << POKEGEARCARD_CLOCK
	bit POKEGEAR_MAP_CARD_F, a
	jr z, .no_map
	set POKEGEARCARD_MAP, b
.no_map
	bit POKEGEAR_PHONE_CARD_F, a
	jr z, .no_phone
	set POKEGEARCARD_PHONE, b
.no_phone
	bit POKEGEAR_RADIO_CARD_F, a
	jr z, .no_radio
	set POKEGEARCARD_RADIO, b
.no_radio
	ld a, [wPokegearCard]
	ld c, a
	jr PlacePokegearTabs

PlaceTownMapTab:
; The town map has no other pages when it isn't in the D-Terminal.
	lb bc, 1 << POKEGEARCARD_MAP, POKEGEARCARD_MAP
	; fallthrough

PlacePokegearTabs:
; Place the tabs that are set in b. The one for page c is filled in.
	push bc
	ld hl, PokegearTabsTilemap
	decoord 0, 0
	ld bc, SCREEN_WIDTH * 2
	rst CopyBytes
	ld hl, PokegearTabsAttrmap
	decoord 0, 0, wAttrmap
	ld bc, SCREEN_WIDTH * 2
	rst CopyBytes
	pop bc
	ld d, 0
.loop
	srl b
	call c, .PlaceTab
	inc d
	ld a, d
	cp NUM_POKEGEAR_CARDS
	jr nz, .loop
	ret

.PlaceTab:
; The maps have both rows without tabs, then with all of them, and then with them filled in.
	push bc
	push de
	ld a, d
	cp c
	ld bc, SCREEN_WIDTH * 2
	jr nz, .got_style
	ld bc, SCREEN_WIDTH * 4
.got_style
	ld hl, .Columns
	ld e, d
	ld d, 0
	add hl, de
	ld a, [hli]
	ld e, a
	ld a, [hl]
	sub e
	ld hl, PokegearTabsTilemap
	add hl, bc
	add hl, de
	ld c, a
	push hl
	hlcoord 0, 0
	add hl, de
	ld d, h
	ld e, l
	pop hl
	call .CopyBothRows
	push de
	ld de, PokegearTabsAttrmap - PokegearTabsTilemap - SCREEN_WIDTH * 2
	add hl, de
	pop de
	push hl
	ld hl, wAttrmap - wTilemap - SCREEN_WIDTH * 2
	add hl, de
	ld d, h
	ld e, l
	pop hl
	call .CopyBothRows
	pop de
	pop bc
	ret

.CopyBothRows:
	call .CopyRow
.CopyRow:
	push bc
	push hl
	push de
.copy
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .copy
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	ld d, h
	ld e, l
	pop hl
	add hl, bc
	pop bc
	ret

.Columns:
	db 1, 6, 10, 15, 19

PlacePokegearTextbox::
; The message box, which goes up to the edges of the screen.
	hlcoord TEXTBOX_X, TEXTBOX_Y
	lb de, GEAR_TEXT_SIDE_TILE, GEAR_TEXT_TOP_TILE
	call PlacePokegearRow
	ld b, TEXTBOX_INNERH
.loop
	push bc
	call PlaceBlankPokegearRow
	pop bc
	dec b
	jr nz, .loop
	; fallthrough

PlacePokegearBottomRow:
	lb de, GEAR_CORNER_TILE, GEAR_BOTTOM_TILE
	jr PlacePokegearRow

PlaceBlankPokegearRow:
	lb de, GEAR_SIDE_TILE, ' '
	; fallthrough

PlacePokegearRow:
; Fill the row at hl with e, and with d on both sides. Go to the next row.
	ld a, d
	ld [hli], a
	ld a, e
	ld bc, SCREEN_WIDTH - 2
	rst ByteFill
	ld [hl], d
	push hl
	ld bc, wAttrmap - wTilemap - (SCREEN_WIDTH - 1)
	add hl, bc
	xor a
	assert PAL_GEAR == 0
	ld bc, SCREEN_WIDTH - 1
	rst ByteFill
	ld [hl], BG_XFLIP
	pop hl
	inc hl
	ret

PlaceTownMapFrame:
; Put the town map in the D-Terminal's screen, and place cells for the name of a place.
	hlcoord 0, 2
	call PlaceBlankPokegearRow
	ld b, SCREEN_HEIGHT - 4
.loop
	ld [hl], GEAR_SIDE_TILE
	ld de, SCREEN_WIDTH - 1
	add hl, de
	ld [hl], GEAR_SIDE_TILE
	push hl
	ld de, wAttrmap - wTilemap
	add hl, de
	ld [hl], BG_XFLIP
	ld de, -(SCREEN_WIDTH - 1)
	add hl, de
	ld [hl], PAL_GEAR
	pop hl
	inc hl
	dec b
	jr nz, .loop
	call PlacePokegearBottomRow
	hlcoord 1, 2
	ld [hl], GEAR_ARROWS_TILE
	ret

PlacePokegearPage:
; Place the rows below the tabs. The tilemap is at hl, and the attributes come after it.
	decoord 0, 2
	call CopyRLE
	decoord 0, 2, wAttrmap
	jmp CopyRLE

PlaceClockPage:
	ld hl, PokegearClockTilemap
	call PlacePokegearPage
	hlcoord 17, 16
	lb bc, 1, 2
	ld e, GEAR_SMALL_LOGO_TILE
	call PlacePokegearLogo
	jmp PlaceClockDigits

PlacePokegearLogo:
; Place b rows of c tiles at hl, counting up from tile e. Their colors are in the palette
; for what is selected.
	push bc
	push hl
.tile
	ld a, e
	inc e
	ld [hl], a
	push hl
	push bc
	ld bc, wAttrmap - wTilemap
	add hl, bc
	ld [hl], BG_BANK1 | PAL_GEAR_INVERTED
	pop bc
	pop hl
	inc hl
	dec c
	jr nz, .tile
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop bc
	dec b
	jr nz, PlacePokegearLogo
	ret

PlacePhonePage:
	ld hl, PokegearPhoneTilemap
	call PlacePokegearPage
	hlcoord 17, 2
	ld a, GEAR_SIGNAL_TILE
	ld [hli], a
	inc a
	ld [hl], a
	push hl
	call GetMapPhoneService
	pop hl
	and a
	ret z
	ld a, GEAR_NO_SIGNAL_TILE + 1
	ld [hld], a
	dec a
	ld [hl], a
	ret

PlaceRadioPage:
	ld hl, PokegearRadioTilemap
	call PlacePokegearPage
	hlcoord 14, 3
	ld [hl], GEAR_ARROWS_TILE
	ret

PlaceRadioLabels:
	hlcoord STATION_NAME_X, STATION_NAME_Y
	lb bc, STATION_NAME_TILE, STATION_NAME_CELLS
	ld de, EmptyString
	call PlaceMenuLabel
	hlcoord 1, 3
	ld c, 4
	ld de, .Station
	call PlaceMenuLabel
	hlcoord 15, 3
	ld c, 3
	ld de, .Tune
	call PlaceMenuLabel
	hlcoord 1, STATION_NAME_Y
	ld c, 4
	ld de, .OnAir
	jmp PlaceMenuLabel

.Station: db "Station@"
.Tune:    db "Tune@"
.OnAir:   db "On air@"

PlaceClockDigits:
	ldh a, [hHours]
	ld b, a
	hlcoord 5, 7
	ld a, [wOptions2]
	bit CLOCK_FORMAT, a
	ld a, b
	jr nz, .got_hours
	dec hl ; leave room for AM or PM
	and a
	jr nz, .not_midnight
	ld a, 12
.not_midnight
	cp 12 + 1
	jr c, .got_hours
	sub 12
.got_hours
	call .GetDigits
	ld a, b
	and a
	jr nz, .got_tens
	ld a, [wOptions2]
	bit CLOCK_FORMAT, a
	ld a, b
	jr nz, .got_tens
	ld a, -1
.got_tens
	call .PlaceDigit
	ld a, c
	call .PlaceDigit
	push hl
	ld de, PokegearColonTilemap
	ld b, 4
.colon
	ld a, [de]
	inc de
	ld [hl], a
	push de
	ld de, SCREEN_WIDTH
	add hl, de
	pop de
	dec b
	jr nz, .colon
	pop hl
	inc hl
	ldh a, [hMinutes]
	call .GetDigits
	ld a, b
	call .PlaceDigit
	ld a, c
	; fallthrough

.PlaceDigit:
; Place digit a at hl, or nothing if it's -1. Go to the next one.
	push bc
	push hl
	ld b, 4
	cp -1
	jr z, .blank
	; de = digits + a * 8
	add a
	add a
	add a
	add LOW(PokegearDigitsTilemap)
	ld e, a
	adc HIGH(PokegearDigitsTilemap)
	sub e
	ld d, a
.row
	ld a, [de]
	inc de
	ld [hli], a
	ld a, [de]
	inc de
	ld [hl], a
	push de
	ld de, SCREEN_WIDTH - 1
	add hl, de
	pop de
	dec b
	jr nz, .row
.done
	pop hl
	inc hl
	inc hl
	pop bc
	ret

.blank
	ld a, ' '
	ld de, SCREEN_WIDTH - 1
.blank_row
	ld [hli], a
	ld [hl], a
	add hl, de
	dec b
	jr nz, .blank_row
	jr .done

.GetDigits:
; Return the digits of a in b and c.
	ld b, -1
.tens
	inc b
	sub 10
	jr nc, .tens
	add 10
	ld c, a
	ret

PlaceClockLabels:
; Everything that changes at most twice a day. Returns z if it's all there already.
	call GetWeekday
	add a
	add a
	ld b, a
	ld a, [wTimeOfDay]
	or b
	add a
	ld b, a
	ldh a, [hHours]
	cp 12
	ccf
	ld a, b
	adc 0
	ld hl, wPokegearClockLabels
	cp [hl]
	ret z
	ld [hl], a

	; Highlight the weekday
	hlcoord 1, 3, wAttrmap
	ld bc, SCREEN_WIDTH - 2
	xor a
	assert PAL_GEAR == 0
	rst ByteFill
	call GetWeekday
	ld d, a
	add a
	hlcoord 3, 3, wAttrmap
	ld c, a
	ld b, 0
	add hl, bc
	ld a, PAL_GEAR_INVERTED
	ld [hli], a
	ld [hl], a

	hlcoord 2, 14
	lb bc, GEAR_LABEL_TILE, 6
	farcall PlaceNarrowWeekday

	ld a, [wTimeOfDay]
	push bc
	ld hl, TimeOfDayStrings
	ld b, 0
	ld c, a
	add GEAR_TIME_TILE
	ldcoord_a 11, 14
	add hl, bc
	ld c, [hl]
	add hl, bc
	ld d, h
	ld e, l
	pop bc
	hlcoord 13, 14
	ld c, 6
	call PlaceMenuLabel

	ld a, [wOptions2]
	bit CLOCK_FORMAT, a
	jr nz, .no_am_pm
	ldh a, [hHours]
	cp 12
	ld de, .AM
	jr c, .got_am_pm
	ld de, .PM
.got_am_pm
	hlcoord 14, 10
	ld c, 2
	call PlaceMenuLabel
.no_am_pm

	hlcoord 1, 16
	ld c, 16
	ld de, .PressAnyButton
	call PlaceMenuLabel
	or 1
	ret

.AM: db "AM@"
.PM: db "PM@"
.PressAnyButton: db "Press any button to exit.@"

PokegearTabsTilemap: INCBIN "gfx/pokegear/tabs.tilemap"
PokegearTabsAttrmap: INCBIN "gfx/pokegear/tabs.attrmap"

PokegearDigitsTilemap: INCBIN "gfx/pokegear/digits.tilemap", 0, 10 * 8
PokegearColonTilemap:  INCBIN "gfx/pokegear/digits.tilemap", 10 * 8

PokegearClockTilemap:
	INCBIN "gfx/pokegear/clock.tilemap.rle"
	INCBIN "gfx/pokegear/clock.attrmap.rle"
PokegearPhoneTilemap:
	INCBIN "gfx/pokegear/phone.tilemap.rle"
	INCBIN "gfx/pokegear/phone.attrmap.rle"
PokegearRadioTilemap:
	INCBIN "gfx/pokegear/radio.tilemap.rle"
	INCBIN "gfx/pokegear/radio.attrmap.rle"
