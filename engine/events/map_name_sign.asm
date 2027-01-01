DEF POPUP_MAP_NAME_START  EQU $e0
DEF POPUP_MAP_NAME_SIZE   EQU 18
DEF POPUP_MAP_FRAME_START EQU $f3
DEF POPUP_MAP_FRAME_SPACE EQU $fb
; The logo is on the left of a mail sign, and as high as the sign
DEF POPUP_MAIL_LOGO_START EQU $d7
DEF POPUP_MAIL_LOGO_WIDTH EQU 3
DEF POPUP_MAIL_NAME_SIZE  EQU POPUP_MAP_NAME_SIZE - POPUP_MAIL_LOGO_WIDTH - 1

; wLandmarkSignTimer
DEF MAPSIGNSTAGE_1_SLIDEOLD EQU $74
DEF MAPSIGNSTAGE_2_LOADGFX  EQU $68
DEF MAPSIGNSTAGE_3_SLIDEIN  EQU $65
DEF MAPSIGNSTAGE_4_VISIBLE  EQU $59
DEF MAPSIGNSTAGE_5_SLIDEOUT EQU $0c

ShowMailSign::
; Tell the player that contact c sent a mail. This doesn't stop them from walking.
	ld a, c
	ld [wMailSignSender], a
	jr InitMapNameSign.start_sign

InitMapNameSign::
	ld a, [wMapGroup]
	ld b, a
	ld a, [wMapNumber]
	ld c, a
	call GetWorldMapLocation
	ld [wCurLandmark], a
	call .CheckExcludedMap
	jr z, .excluded_map

	call GetMapEnvironment
	cp GATE
	jr nz, .not_gate

.excluded_map
	ld a, -1
	ld [wCurLandmark], a

.not_gate
	ld hl, wEnteredMapFromContinue
	bit 1, [hl]
	res 1, [hl]
	jr nz, .dont_do_map_sign

	call .CheckMovingWithinLandmark
	jr z, .dont_do_map_sign
	ld a, [wCurLandmark]
	ld [wPrevLandmark], a

	call .CheckSpecialLandmark
	jr z, .dont_do_map_sign

	ld a, [wCurLandmark]
	cp LUCKY_ISLAND
	jr nz, .not_lucky_island
	eventflagcheck EVENT_LUCKY_ISLAND_CIVILIANS
	jr nz, .dont_do_map_sign
.not_lucky_island

; Vermilion City runs a scene_script by default
	ld a, [wCurLandmark]
	cp VERMILION_CITY
	jr nz, .not_vermilion_city
	ld a, [wVermilionCitySceneID]
	and a
	jr z, .dont_do_map_sign
.not_vermilion_city

	xor a
	ld [wMailSignSender], a
.start_sign
; Landmark sign timer: descends $74-$00
; $73-$68: Sliding out (old sign)
; $67-$65: Loading new graphics
; $64-$59: Sliding in
; $58-$0c: Remains visible
; $0b-$00: Sliding out
	ld a, [wLandmarkSignTimer]
	sub MAPSIGNSTAGE_2_LOADGFX
	jr nc, .stage_1_sliding_out
	add MAPSIGNSTAGE_2_LOADGFX
	cp MAPSIGNSTAGE_5_SLIDEOUT
	jr c, .stage_1_sliding_out
	sub MAPSIGNSTAGE_4_VISIBLE
	jr c, .stage_4_visible
	cp MAPSIGNSTAGE_5_SLIDEOUT
	jr c, .stage_3_sliding_in
	; was in stage 2, loading new graphics; just reload them again
	ld a, MAPSIGNSTAGE_2_LOADGFX
	jr .value_ok

.stage_1_sliding_out
	add MAPSIGNSTAGE_2_LOADGFX
	jr .value_ok

.stage_3_sliding_in
	cpl
	add MAPSIGNSTAGE_1_SLIDEOLD + 1 ; a = MAPSIGNSTAGE_1_SLIDEOLD - a
	jr .value_ok

.stage_4_visible
	ld a, MAPSIGNSTAGE_1_SLIDEOLD
.value_ok
	ld [wLandmarkSignTimer], a
	ret

.dont_do_map_sign
	ld a, [wCurLandmark]
	ld [wPrevLandmark], a
	ld a, SCREEN_HEIGHT_PX
	ldh [rWY], a
	ldh [hWY], a
	ld hl, rIE
	res B_IE_STAT, [hl]
	xor a
	ldh [hLCDCPointer], a
	ret

.CheckMovingWithinLandmark:
	ld a, [wCurLandmark]
	ld c, a
	ld a, [wPrevLandmark]
	cp c
	ret z
	and a ; cp SPECIAL_MAP
	ret

.CheckSpecialLandmark:
	cp -1
	ret z
	and a ; cp SPECIAL_MAP
	ret z
	cp RADIO_TOWER
	ret z
	cp LAV_RADIO_TOWER
	ret z
	cp UNDERGROUND_PATH
	ret z
	cp POWER_PLANT
	ret z
	cp SOUL_HOUSE
	ret z
	cp CINNABAR_LAB
	ret z
	ld a, $1
	and a
	ret

.CheckExcludedMap:
	ld a, [wMapGroup]
	assert GROUP_ROUTE_35_NATIONAL_PARK_GATE == GROUP_ROUTE_36_NATIONAL_PARK_GATE
	cp GROUP_ROUTE_35_NATIONAL_PARK_GATE
	jr nz, .not_national_park_gate
	ld a, [wMapNumber]
	cp MAP_ROUTE_35_NATIONAL_PARK_GATE
	ret z
	cp MAP_ROUTE_36_NATIONAL_PARK_GATE
	ret
.not_national_park_gate
	assert GROUP_OLIVINE_PORT == GROUP_VERMILION_PORT
	cp GROUP_OLIVINE_PORT
	jr nz, .not_port
	ld a, [wMapNumber]
	cp MAP_OLIVINE_PORT
	ret z
	cp MAP_VERMILION_PORT
	ret
.not_port
	cp GROUP_CHERRYGROVE_TRAIN_TRACK
	ret nz
	ld a, [wMapNumber]
	cp MAP_CHERRYGROVE_TRAIN_TRACK
	ret

PlaceMapNameSign::
	; Sign is slightly delayed to move it away from the map connection setup
	ld hl, wLandmarkSignTimer
	ld a, [hl]
	and a
	jr z, .stage_5_sliding_out
	dec [hl]
	sub MAPSIGNSTAGE_2_LOADGFX
	jr nc, .stage_5_sliding_out
	add MAPSIGNSTAGE_2_LOADGFX
	cp MAPSIGNSTAGE_2_LOADGFX - 1
	ret nc
	sub MAPSIGNSTAGE_3_SLIDEIN
	jr c, .graphics_ok
	jr nz, LoadMapNameSignGFX
	push hl
	call InitMapNameFrame
	farcall HDMATransfer_OnlyTopFourRows
	pop hl

.graphics_ok
	ld a, [hl]
	cp MAPSIGNSTAGE_4_VISIBLE
	jr nc, .stage_3_sliding_in
	cp MAPSIGNSTAGE_5_SLIDEOUT
	jr c, .stage_5_sliding_out
	ld a, SCREEN_HEIGHT_PX - 3 * TILE_WIDTH
	jr .got_value

.stage_3_sliding_in
	sub MAPSIGNSTAGE_4_VISIBLE
	add a
	add SCREEN_HEIGHT_PX - 3 * TILE_WIDTH
	jr .got_value

.stage_5_sliding_out
	add a
	cpl
	add SCREEN_HEIGHT_PX + 1 ; a = SCREEN_HEIGHT_PX - a
.got_value
	ldh [rWY], a
	ldh [hWY], a
	sub SCREEN_HEIGHT_PX
	ret nz
	ld hl, rIE
	res B_IE_STAT, [hl]
	ldh [hLCDCPointer], a
	ld hl, wWeatherFlags
	res OW_WEATHER_LIGHTNING_DISABLED_F, [hl]
	ret

LoadMapNameSignGFX:
	ld hl, wWeatherFlags
	set OW_WEATHER_LIGHTNING_DISABLED_F, [hl]
	; load opaque space
	ld hl, vTiles0 tile POPUP_MAP_FRAME_SPACE
	call GetOpaque1bppSpaceTile
	; load sign frame
	call .GetSign
	add a
	add LOW(Signs)
	ld l, a
	adc HIGH(Signs)
	sub l
	ld h, a
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld de, vTiles0 tile POPUP_MAP_FRAME_START
	lb bc, BANK("Map Name Sign Graphics"), 8
	call DecompressRequest2bpp
	ld a, [wMailSignSender]
	and a
	jr z, .no_logo
	ld hl, MailSignLogoGFX
	ld de, vTiles0 tile POPUP_MAIL_LOGO_START
	lb bc, BANK("Map Name Sign Graphics"), POPUP_MAIL_LOGO_WIDTH * 3
	call DecompressRequest2bpp
.no_logo
	; clear landmark name area
	ld hl, vTiles0 tile POPUP_MAP_NAME_START
	ld e, POPUP_MAP_NAME_SIZE
.clear_loop
	push hl
	push de
	call GetOpaque1bppSpaceTile
	pop de
	pop hl
	ld bc, TILE_SIZE
	add hl, bc
	dec e
	jr nz, .clear_loop
	; wStringBuffer1 = what the sign says
	call .GetSignText
	ld a, [wMailSignSender]
	and a
	jmp nz, .mail_text
	; c = length of landmark name
	ld c, a ; 0
	push hl
	ld hl, wStringBuffer1
.length_loop
	ld a, [hli]
	cp '@'
	jr z, .got_length
	inc c
	jr .length_loop
.got_length
	pop hl
	; a = tile offset to center landmark name
	ld a, SCREEN_WIDTH - 2
	sub c
	srl a
	; bc = byte offset to center landmark name (a * 16, assumes a < 16)
	swap a
	ld c, a
	ld b, 0
	; de = start of vram buffer
	ld hl, vTiles3 tile POPUP_MAP_NAME_START
	add hl, bc
	ld d, h
	ld e, l
	; hl = start of landmark name
	ld hl, wStringBuffer1
.loop
	; a = tile offset into font graphic
	ld a, [hli]
	cp '@'
	jr nz, .continue

.load_palette
	; copy sign palette for PAL_BG_TEXT
	ld hl, SignPals
	ld bc, 1 palettes
	call .GetSign
	rst AddNTimes ; preserves bc
	ld de, wBGPals1 palette PAL_BG_TEXT
	call FarCopyColorWRAM
	ld hl, wBGPals1 palette PAL_BG_TEXT
	ld de, wBGPals2 palette PAL_BG_TEXT
	ld bc, 1 palettes
	call FarCopyColorWRAM

	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

.continue
	; save position in landmark name
	push hl
	; spaces are unique
	cp '¯'
	jr z, .space
	cp ' '
	jr nz, .not_space
.space
	ld hl, TextboxSpaceGFX
	jr .got_tile
.not_space
	sub $80
	; bc = byte offset into font graphic (a * 8)
	push hl
	ld h, 0
	ld l, a
	add hl, hl
	add hl, hl
	add hl, hl
	ld b, h
	ld c, l
	pop hl
	; hl = start of font tile graphic
	push bc
	farcall LoadStandardFontPointer
	pop bc
	add hl, bc
.got_tile
	; swap hl and de, so de = font tile graphic, and hl = vram
	call SwapHLDE
	; get font tile into vram
	push hl
	call GetOpaque1bppFontTile
	pop hl
	; increment position in vram
	ld bc, TILE_SIZE
	add hl, bc
	; de = position in vram
	ld d, h
	ld e, l
	; restore hl = position in landmark name
	pop hl
	jr .loop

.mail_text
	; Draw the text once to get its width, and then in the middle.
	xor a
	call .DrawMailText
	ld a, [wNarrowCellX]
	cpl
	add POPUP_MAIL_NAME_SIZE * TILE_WIDTH + 2 ; the last column of a letter is blank
	srl a
	call .DrawMailText
	ldh a, [rWBK]
	push af
	ld a, BANK(wNarrowCellTiles)
	ldh [rWBK], a
	ld a, TRUE
	ldh [hRequestOpaque1bpp], a
	ld hl, vTiles0 tile (POPUP_MAP_NAME_START + POPUP_MAP_NAME_SIZE - POPUP_MAIL_NAME_SIZE)
	ld de, wNarrowCellTiles
	lb bc, BANK(@), POPUP_MAIL_NAME_SIZE
	call GetMaybeOpaque1bpp
	pop af
	ldh [rWBK], a
	jr .load_palette

.DrawMailText:
; Draw wStringBuffer1 in the narrow font, starting a pixels into wNarrowCellTiles.
	push af
	hlcoord 0, 0 ; only tells the lines of a string apart
	ld c, POPUP_MAIL_NAME_SIZE
	farcall EnableNarrowCells
	pop af
	ld [wNarrowCellX], a
	ld de, wStringBuffer1
	rst PlaceString
	xor a
	ld [wNarrowTextEnabled], a
	ret

.GetSign:
	ld a, [wMailSignSender]
	and a
	ld a, SIGN_MAIL
	ret nz
	ld a, [wSign]
	ret

.GetSignText:
	ld a, [wMailSignSender]
	and a
	jr nz, .mail
	ld a, [wCurLandmark]
	ld e, a
	farjp GetLandmarkName

.mail
	ld c, a
	farcall CopyCallerName
	ld hl, .NewMailFrom
	ld de, wStringBuffer1
	call .CopyString
	ld hl, wStringBuffer2
.CopyString:
	ld a, [hli]
	ld [de], a
	cp '@'
	ret z
	inc de
	jr .CopyString

.NewMailFrom: db "New mail from @"

INCLUDE "data/maps/map_name_signs.asm"

InitMapNameFrame:
; InitMapSignAttrMap
	hlcoord 0, 0
	ld de, wAttrmap - wTilemap
	add hl, de
	; top row
	ld a, OAM_PRIO | PAL_BG_TEXT
	ld bc, SCREEN_WIDTH - 1
	rst ByteFill
	or OAM_XFLIP
	ld [hli], a
	; middle row
	and ~OAM_XFLIP
	ld [hli], a
	ld bc, SCREEN_WIDTH - 2
	rst ByteFill
	or OAM_XFLIP
	ld [hli], a
	; bottom row
	and ~OAM_XFLIP
	ld bc, SCREEN_WIDTH - 1
	rst ByteFill
	or OAM_XFLIP
	ld [hl], a
; PlaceMapNameFrame
	hlcoord 0, 0
	; top left
	ld a, POPUP_MAP_FRAME_START ; $f3
	ld [hli], a
	; top row
	inc a ; $f4
	call .FillTopBottom
	; top right
	dec a ; $f3
	ld [hli], a
	; middle left
	ld a, POPUP_MAP_FRAME_START + 3 ; $f6
	ld [hli], a
	; middle row
	ld a, POPUP_MAP_NAME_START
	ld c, SCREEN_WIDTH - 2
.middleloop
	ld [hli], a
	inc a
	dec c
	jr nz, .middleloop
	; middle right
	ld a, POPUP_MAP_FRAME_START + 4 ; $f7
	ld [hli], a
	; bottom left
	inc a ; $f8
	ld [hli], a
	; bottom
	inc a ; $f9
	call .FillTopBottom
	; bottom right
	dec a ; $f8
	ld [hl], a
; PlaceMailLogo
	ld a, [wMailSignSender]
	and a
	ret z
	hlcoord 1, 0
	ld a, POPUP_MAIL_LOGO_START
	ld b, 3
.logo_row
	ld c, POPUP_MAIL_LOGO_WIDTH
.logo_tile
	ld [hli], a
	inc a
	dec c
	jr nz, .logo_tile
	ld de, SCREEN_WIDTH - POPUP_MAIL_LOGO_WIDTH
	add hl, de
	dec b
	jr nz, .logo_row
	ret

.FillTopBottom:
	ld c, 5
	jr .enterloop

.continueloop
	ld [hli], a
	ld [hli], a

.enterloop
	inc a
	ld [hli], a
	ld [hli], a
	dec a
	dec c
	jr nz, .continueloop
	ret
