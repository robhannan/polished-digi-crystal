_TitleScreen:

	call ClearBGPalettes
	call ClearSprites
	call ClearTileMap

; Turn BG Map update off
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a

; Reset timing variables
	ld hl, wJumptableIndex
	ld [hli], a ; wJumptableIndex
	ld [hli], a ; wIntroSceneFrameCounter
	ld [hli], a ; wTitleScreenTimer
	ld [hl], a  ; wTitleScreenTimer+1

; Turn LCD off
	call DisableLCD

; VRAM bank 1
	ld a, 1
	ldh [rVBK], a

; Decompress running Suicune and floating Unown gfx
	ld hl, TitleSuicuneUnownsGFX0
	ld de, vTiles2
	call Decompress
	ld hl, TitleSuicuneUnownsGFX1
	ld de, vTiles1
	call Decompress

; Clear screen palettes
	hlbgcoord 0, 0
	ld bc, SCREEN_WIDTH * TILEMAP_WIDTH
	xor a
	rst ByteFill

; Fill tile palettes:

; BG Map 1:

; line 0 (copyright)
	hlbgcoord 0, 0, vBGMap1
	ld bc, TILEMAP_WIDTH
	ld a, 7 ; palette
	rst ByteFill

; BG Map 0:

; Apply logo gradient:

; lines 3-5
	hlbgcoord 0, 3
	ld bc, 3 * TILEMAP_WIDTH
	ld a, 2
	rst ByteFill
; line 6
	hlbgcoord 0, 6
	ld bc, TILEMAP_WIDTH
	ld a, 3
	rst ByteFill
; line 7
	hlbgcoord 0, 7
	ld bc, TILEMAP_WIDTH
	ld a, 5
	rst ByteFill
; lines 8-9
	hlbgcoord 0, 8
	ld bc, 2 * TILEMAP_WIDTH
	ld a, 6
	rst ByteFill

; 'POLISHED CRYSTAL'
	hlbgcoord 5, 9
	ld bc, 11
	ld a, 1
	rst ByteFill

; Suicune and Unown gfx
	hlbgcoord 1, 11
	lb bc, 7, 18
	ld a, 0 | BG_BANK1
	call DrawTitleBGBox

; Suicune palette
	hlbgcoord 6, 12
	lb bc, 6, 8
	ld a, 4 | BG_BANK1
	call DrawTitleBGBox

; Back to VRAM bank 0
	xor a
	ldh [rVBK], a

; Decompress logo
	ld hl, TitleLogoGFX
	ld de, vTiles1
	call Decompress

; Decompress version
	ld hl, TitleVersionGFX
	ld de, vTiles2
	call Decompress

; Decompress background Digivice
	ld hl, TitleDigiviceGFX
	ld de, vTiles0
	call Decompress

; Clear screen tiles
	hlbgcoord 0, 0
	ld bc, 64 * TILEMAP_WIDTH
	ld a, ' '
	rst ByteFill

; Draw Digimon logo
	hlcoord 1, 3
	lb bc, 7, 18
	lb de, $80, 18
	call DrawTitleGraphic

; Draw copyright text
	hlbgcoord 0, 0, vBGMap1
	lb bc, 1, SCREEN_WIDTH
	lb de, $00, 0
	call DrawTitleGraphic

; Initialize background Digivice
	call InitializeDigiviceSprites

; Save WRAM bank
	ldh a, [rWBK]
	push af
; WRAM bank 5
	ld a, 5
	ldh [rWBK], a

; Update palette colors
	ld hl, TitleScreenPalettes
	ld de, wBGPals1
	ld bc, 16 palettes
	rst CopyBytes

	ld hl, TitleScreenPalettes
	ld de, wBGPals2
	ld bc, 16 palettes
	rst CopyBytes

; Restore WRAM bank
	pop af
	ldh [rWBK], a

; LY/SCX trickery starts here

	push af
	ld a, BANK(wLYOverrides)
	ldh [rWBK], a

; Make sure the LYOverrides buffer is empty
	ld hl, wLYOverrides
	xor a
	ld bc, wLYOverridesEnd - wLYOverrides
	rst ByteFill

; Let LCD Stat know we're messing around with SCX
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, rSCX - rJOYP
	ldh [hLCDCPointer], a

	pop af
	ldh [rWBK], a

; Reset audio
	call ChannelsOff
	call EnableLCD

	ldh a, [rLCDC]
	set B_LCDC_OBJ_SIZE, a
	ldh [rLCDC], a

	ld a, +112
	ldh [hSCX], a
	ld a, 8
	ldh [hSCY], a
	ld a, 7
	ldh [hWX], a
	ld a, -112
	ldh [hWY], a

	ld a, 1
	ldh [hCGBPalUpdate], a

	assert TRANSFER_TILEMAP == 1
	ldh [hBGMapMode], a

	xor a
	ld [wSuicuneFrame], a

; Play starting sound effect
	call SFXChannelsOff
	ld de, SFX_TITLE_SCREEN_ENTRANCE
	jmp PlaySFX

SuicuneFrameIterator:
	ld hl, wSuicuneFrame
	ld a, [hl]
	ld c, a
	inc [hl]

; Only do this once every eight frames
	and (1 << 3) - 1
	ret nz

	ld a, c
	and 3 << 3
	add a
	swap a
	ld hl, SuicuneUnownsTilemaps
	ld bc, 18 * 7
	rst AddNTimes

	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a

	decoord 1, 11
	ld b, 7
.bgrows
	ld c, 18
.col
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .col
rept SCREEN_WIDTH - 18
	inc de
endr
	dec b
	jr nz, .bgrows

	ld a, TRANSFER_TILEMAP
	ldh [hBGMapMode], a
	ldh [hBGMapHalf], a
	ret

DrawTitleGraphic:
; input:
;   hl: draw location
;   b: height
;   c: width
;   d: tile to start drawing from
;   e: number of tiles to advance for each bgrows
.bgrows
	push de
	push bc
	push hl
.col
	ld a, d
	ld [hli], a
	inc d
	dec c
	jr nz, .col
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop bc
	pop de
	ld a, e
	add d
	ld d, a
	dec b
	jr nz, .bgrows
	ret

DrawTitleBGBox:
; input:
;   hl: draw location
;   b: height
;   c: width
;   a: tile or attribute value
.row
	push bc
	push hl
.col
	ld [hli], a
	dec c
	jr nz, .col
	pop hl
	ld bc, TILEMAP_WIDTH
	add hl, bc
	pop bc
	dec b
	jr nz, .row
	ret

; The Digivice is made of 8x16 sprites. A row can't be wider than 10 of them.
DEF DIGIVICE_ROWS EQU 4
DEF DIGIVICE_COLS EQU 9
DEF DIGIVICE_X EQU $34 ; OAM X coord of the left column
DEF DIGIVICE_Y EQU 13 + $10 ; OAM Y coord of the top row, which centers the screen behind the logo
; The Digivice moves by 2 pixels while the logo's hSCX goes from 112 to 0 by 4
DEF DIGIVICE_START_Y EQU DIGIVICE_Y - 112 / 4 * 2

InitializeDigiviceSprites:
	ld hl, wShadowOAM
	ld de, .Palettes
	lb bc, LOW(DIGIVICE_START_Y), 0 ; Y coord, tile ID
.row
	ld a, DIGIVICE_X
.col
	push af
	ld a, b
	ld [hli], a ; Y coord
	pop af
	push af
	ld [hli], a ; X coord
	ld a, c
	ld [hli], a ; tile ID
	inc c
	inc c
	ld a, [de]
	inc de
	ld [hli], a ; attribute
	pop af
	add 8 ; increment X coord
	cp DIGIVICE_X + DIGIVICE_COLS * 8
	jr nz, .col
	ld a, $10 ; increment Y coord
	add b
	ld b, a
	cp LOW(DIGIVICE_START_Y + DIGIVICE_ROWS * $10)
	jr nz, .row
	ret

.Palettes:
; 0: body, 1: buttons, 2: screen
	table_width DIGIVICE_COLS
for y, DIGIVICE_ROWS
	if y == 1 || y == 2
		db 1 | OAM_PRIO, 1 | OAM_PRIO, 0 | OAM_PRIO
		db 2 | OAM_PRIO, 2 | OAM_PRIO, 2 | OAM_PRIO
		db 1 | OAM_PRIO, 1 | OAM_PRIO, 1 | OAM_PRIO
	else
		ds DIGIVICE_COLS, 0 | OAM_PRIO
	endc
endr
	assert_table_length DIGIVICE_ROWS

AnimateTitleDigivice:
; Move the title screen Digivice downward until it's fully visible

	ld hl, wShadowOAM
	ld a, [hl]
	cp DIGIVICE_Y
	ret z

; Move all parts of the Digivice down by 2
	ld c, DIGIVICE_ROWS * DIGIVICE_COLS
.loop
	ld a, [hl]
	add 2
	ld [hli], a
	inc hl
	inc hl
	inc hl
	dec c
	jr nz, .loop

	ret

SuicuneUnownsTilemaps:
	table_width 18 * 7
INCBIN "gfx/title/suicune_unowns.tilemap"
	assert_table_length 4

TitleSuicuneUnownsGFX0:
INCBIN "gfx/title/suicune_unowns.2bpp.vram0p.lzp"

TitleSuicuneUnownsGFX1:
INCBIN "gfx/title/suicune_unowns.2bpp.vram1p.lzp"

TitleLogoGFX:
INCBIN "gfx/title/logo.2bpp.lzp"

TitleVersionGFX:
INCBIN "gfx/title/version.2bpp.lzp"

TitleDigiviceGFX:
INCBIN "gfx/title/digivice.2bpp.lzp"

TitleScreenPalettes:
INCLUDE "gfx/title/title.pal"
