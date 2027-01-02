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

; Digimon
	hlbgcoord (SCREEN_WIDTH - TITLE_DIGIMON_WIDTH) / 2, 11
	lb bc, TITLE_DIGIMON_HEIGHT, TITLE_DIGIMON_WIDTH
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

; Draw the first Digimon
	call InitTitleDigivolution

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

; Play starting sound effect
	call SFXChannelsOff
	ld de, SFX_TITLE_SCREEN_ENTRANCE
	jmp PlaySFX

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

TitleLogoGFX:
INCBIN "gfx/title/logo.2bpp.lzp"

TitleVersionGFX:
INCBIN "gfx/title/version.2bpp.lzp"

TitleDigiviceGFX:
INCBIN "gfx/title/digivice.2bpp.lzp"

TitleScreenPalettes:
INCLUDE "gfx/title/title.pal"

; Digimon on the title screen
	const_def
	const TITLE_KOROMON
	const TITLE_AGUMON
	const TITLE_GREYMON
	const TITLE_MTLGREYMON
	const TITLE_WARGREYMON
	const TITLE_GUILMON
	const TITLE_GROWLMON
	const TITLE_WRGROWLMON
	const TITLE_GALLANTMON
	const TITLE_BETAMON
	const TITLE_SEADRAMON
	const TITLE_MSEADRAMON
	const TITLE_MTLSEADRMN
	const TITLE_NUMEMON
	const TITLE_MONZAEMON
	const TITLE_CHERUBIMON
	const TITLE_CANDLEMON
	const TITLE_WIZARDMON
	const TITLE_MYOTISMON
	const TITLE_DIABOROMON
	const TITLE_SKLGREYMON
	const TITLE_MCHNDRAMON
DEF NUM_TITLE_DIGIMON EQU const_value

DEF NUM_TITLE_DIGIVOLUTIONS EQU 6
DEF TITLE_STAGES EQU 5

; The Digimon's picture is a column wider than its sprite, to be centered.
DEF TITLE_DIGIMON_WIDTH EQU 8
DEF TITLE_DIGIMON_HEIGHT EQU 7
DEF TITLE_DIGIMON_TILES EQU TITLE_DIGIMON_WIDTH * TITLE_DIGIMON_HEIGHT

; Tiles in VRAM bank 1: this Digimon and the next are in either half, and their
; silhouettes follow their pictures.
DEF TITLE_DIGIMON_OTHER_HALF EQU $80

; How many frames a Digimon stays. The music has time for all Digivolutions.
DEF TITLE_KOROMON_FRAMES EQU 80
DEF TITLE_DIGIMON_FRAMES EQU 66
DEF TITLE_MEGA_FRAMES EQU 96
DEF TITLE_LOAD_NEXT_FRAME EQU 40 ; frames left when the next one is loaded

	const_def
	shift_const TITLE_NEW_DIGIMON
	shift_const TITLE_SILHOUETTE

; DigiCode, in VRAM bank 0 after the version number
DEF DIGICODE_TILE EQU $20
DEF DIGICODE_BLANK EQU 30
DEF NUM_DIGICODE_TILES EQU 31
DEF DIGICODE_FAST EQU FALSE
DEF DIGICODE_SLOW EQU TRUE

; Frames between the steps of the DigiCode
DEF DIGICODE_DELAY EQU 8
DEF DIGICODE_DIGIVOLVING_DELAY EQU 3

UpdateTitleDigivolution:
; Runs every frame.
	call UpdateTitleDigimon
; The DigiCode waits for the logo, since the logo's rows are still moving.
	ld a, [wJumptableIndex]
	and a
	ret z
	jmp UpdateTitleDigiCode

InitTitleDigivolution:
; Runs while the LCD is off.
	xor a
	ld [wTitleDigivolution], a
	ld [wTitleDigivolutionStage], a
	ld [wTitleDigivolutionStep], a
	ld [wTitleDigiCodePosition], a
	ld a, TITLE_DIGIMON_OTHER_HALF ; loads the first Digimon in the other half
	ld [wTitleDigimonTile], a
	ld a, 1
	ld [wTitleDigiCodeTimer], a
	ld a, SCREEN_HEIGHT
	ld [wTitleDigiCodeTopRow], a

	ld hl, TitleDigiCodeGFX
	ld de, vTiles2 tile DIGICODE_TILE
	call Decompress

	hlcoord 0, 0
	ld c, DIGICODE_TILE + DIGICODE_BLANK
	call FillTitleDigiCodeCells
	ld a, 1
	ldh [rVBK], a
	hlbgcoord 0, 0
	ld c, 0 ; palette
	call FillTitleDigiCodeCells
	xor a
	ldh [rVBK], a

	call LoadTitleDigimon
	jr ShowNewTitleDigimon

UpdateTitleDigimon:
	ld hl, wTitleDigivolutionTimer
	dec [hl]
	ld a, [wTitleDigivolutionStep]
	and a
	ld a, [hl]
	jr nz, .digivolving
	cp TITLE_LOAD_NEXT_FRAME
	jr z, .load_next
	and a
	ret nz

; Start digivolving, or go back to Koromon.
	ld a, [wTitleDigivolutionStage]
	and a
	ld a, TitleDigivolutionSteps.Restart - TitleDigivolutionSteps
	jr z, .got_step
	ld a, 1
	call SetTitleDigiCodePalette
	xor a
	jr .got_step

.load_next
	ld hl, wTitleDigivolutionStage
	inc [hl]
	ld a, [hl]
	cp TITLE_STAGES
	jmp c, LoadTitleDigimon
	ld [hl], 0
	ld hl, wTitleDigivolution
	inc [hl]
	ld a, [hl]
	cp NUM_TITLE_DIGIVOLUTIONS
	jmp c, LoadTitleDigimon
	ld [hl], 0
	jmp LoadTitleDigimon

.digivolving
	and a
	ret nz
	ld a, [wTitleDigivolutionStep]
.got_step
	ld e, a
	ld d, 0
	ld hl, TitleDigivolutionSteps
	add hl, de
	add 2
	ld [wTitleDigivolutionStep], a
	ld a, [hli]
	and a
	jr z, ShowNewTitleDigimon
	ld [wTitleDigivolutionTimer], a
	ld b, [hl]
	ld a, [wTitleDigimonTile]
	bit TITLE_NEW_DIGIMON_F, b
	jr z, .got_digimon
	xor TITLE_DIGIMON_OTHER_HALF
.got_digimon
	bit TITLE_SILHOUETTE_F, b
	jr z, DrawTitleDigimon
	add TITLE_DIGIMON_TILES
	jr DrawTitleDigimon

ShowNewTitleDigimon:
; The new Digimon is a silhouette by now, which looks the same in any palette.
	xor a
	ld [wTitleDigivolutionStep], a
	call SetTitleDigiCodePalette
	call GetTitleDigimon
	ld hl, TitleDigimonPalettes
	ld bc, 2 colors
	rst AddNTimes
	ld de, wBGPals2 palette 4 color 1
	rst CopyBytes
	ld a, TRUE
	ldh [hCGBPalUpdate], a

	ld a, [wTitleDigivolutionStage]
	and a
	ld b, TITLE_KOROMON_FRAMES
	jr z, .got_frames
	cp TITLE_STAGES - 1
	ld b, TITLE_MEGA_FRAMES
	jr z, .got_frames
	ld b, TITLE_DIGIMON_FRAMES
.got_frames
	ld a, b
	ld [wTitleDigivolutionTimer], a

	ld hl, wTitleDigimonTile
	ld a, [hl]
	xor TITLE_DIGIMON_OTHER_HALF
	ld [hl], a
	; fallthrough

DrawTitleDigimon:
; Draw the picture that starts at tile a.
	hlcoord (SCREEN_WIDTH - TITLE_DIGIMON_WIDTH) / 2, 11
	ld de, SCREEN_WIDTH - TITLE_DIGIMON_WIDTH
	ld b, TITLE_DIGIMON_HEIGHT
.row
	ld c, TITLE_DIGIMON_WIDTH
.col
	ld [hli], a
	inc a
	dec c
	jr nz, .col
	add hl, de
	dec b
	jr nz, .row
	ret

GetTitleDigimon:
; Return the current stage of the current Digivolution in a.
	ld hl, TitleDigivolutions
	ld bc, TITLE_STAGES
	ld a, [wTitleDigivolution]
	rst AddNTimes
	ld a, [wTitleDigivolutionStage]
	ld c, a
	ld b, 0
	add hl, bc
	ld a, [hl]
	ret

LoadTitleDigimon:
; Load the current stage to the half that isn't on screen.
	call GetTitleDigimon
	ld hl, TitleDigimonPics
	ld bc, 3
	rst AddNTimes
	ld a, [hli]
	ld b, a
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld de, vTiles1
	ld a, [wTitleDigimonTile]
	and a
	jr z, .got_half
	ld de, vTiles2
.got_half
	ld c, 2 * TITLE_DIGIMON_TILES
; The tilemap is in VRAM bank 0, so it can't be updated meanwhile.
	ldh a, [hBGMapMode]
	push af
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	inc a
	ldh [rVBK], a
	call DecompressRequest2bpp
	xor a
	ldh [rVBK], a
	pop af
	ldh [hBGMapMode], a
	ret

SetTitleDigiCodePalette:
; a = 0: normal, 1: during a Digivolution
	ld hl, TitleDigiCodePalettes
	ld bc, 3 colors
	rst AddNTimes
	ld de, wBGPals2 palette 0 color 1
	rst CopyBytes
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

UpdateTitleDigiCode:
	ld hl, wTitleDigiCodeTimer
	dec [hl]
	ret nz
	ld a, [wTitleDigivolutionStep]
	and a
	ld [hl], DIGICODE_DELAY
	jr z, .got_delay
	ld [hl], DIGICODE_DIGIVOLVING_DELAY
.got_delay
	ld hl, wTitleDigiCodePosition
	inc [hl]
; At first it comes in from below. The top row of the tilemap is off screen.
	ld hl, wTitleDigiCodeTopRow
	ld a, [hl]
	dec a
	jr z, .got_top_row
	ld [hl], a
.got_top_row

	hlcoord 0, 0
	ld bc, SCREEN_WIDTH
	ld a, [wTitleDigiCodeTopRow]
	rst AddNTimes
	ld de, TitleDigiCodeColumns
	ld c, SCREEN_WIDTH
.col
	push bc
	ld a, [de]
	inc de
	ld c, a ; strip and position
	ld a, [de]
	inc de
	ld b, a ; bottom row
	ld a, [de]
	inc de
	push de
	push hl
	and a
	ld a, [wTitleDigiCodePosition]
	assert DIGICODE_FAST == 0
	jr z, .got_speed
	srl a
.got_speed
	ld hl, wTitleDigiCodeTopRow
	add [hl]
	add c
	xor c
	and 32 - 1
	xor c ; c's strip, at the new position in it
	ld e, a
	ld d, HIGH(TitleDigiCodeStrips)
	ld a, b
	sub [hl]
	ld b, a
	pop hl
	push hl
	jr c, .next_col
	jr z, .next_col
.row
; Only replace DigiCode, not the logo or the blanks over the Digivice.
	ld a, [hl]
	sub DIGICODE_TILE
	cp NUM_DIGICODE_TILES
	jr nc, .next_row
	ld a, [de]
	add DIGICODE_TILE
	ld [hl], a
.next_row
	ld a, l
	add SCREEN_WIDTH
	ld l, a
	adc h
	sub l
	ld h, a
	ld a, e
	inc a
	xor e
	and 32 - 1
	xor e
	ld e, a
	dec b
	jr nz, .row
.next_col
	pop hl
	inc hl
	pop de
	pop bc
	dec c
	jr nz, .col
	ret

FillTitleDigiCodeCells:
; Write c to each cell that can show DigiCode, in the tilemap or BG map at hl.
	ld de, .Cells
	ld b, SCREEN_HEIGHT
.row
	push bc
	ld b, 3
.byte
	push bc
	ld a, [de]
	inc de
	ld b, 8
.bit
	add a
	jr nc, .next_bit
	ld [hl], c
.next_bit
	inc hl
	dec b
	jr nz, .bit
	pop bc
	dec b
	jr nz, .byte
	push de
; Each row has gone 24 cells ahead.
	ld de, SCREEN_WIDTH - 24
	bit 6, h ; not set for VRAM
	jr nz, .got_width
	ld de, TILEMAP_WIDTH - 24
.got_width
	add hl, de
	pop de
	pop bc
	dec b
	jr nz, .row
	ret

.Cells:
; 20 bits for each row, and 4 unused ones. These are the cells without any of
; the logo, the Digivice or the Digimon.
	db %00000000, %00000000, %00000000
	db %11111111, %11111111, %11110000
	db %11111100, %00000111, %11110000
	db %11111100, %00000011, %11110000
	db %11111000, %00000001, %11110000
	db %11000000, %00000000, %00110000
	db %11000000, %00000000, %00110000
	db %11000000, %00000000, %00110000
	db %11000000, %00000000, %00110000
	db %11111000, %00000000, %11110000
	db %11111110, %00000111, %11110000
	db %11111100, %00000011, %11110000
	db %11111100, %00000011, %11110000
	db %11111100, %00000011, %11110000
	db %11111100, %00000011, %11110000
	db %11111100, %00000011, %11110000
	db %11111100, %00000011, %11110000
	db %11111100, %00000011, %11110000

TitleDigivolutionSteps:
; frames, picture
	db 8, TITLE_SILHOUETTE
for i, 2
	db 8, TITLE_SILHOUETTE | TITLE_NEW_DIGIMON
	db 8, TITLE_SILHOUETTE
endr
for i, 3
	db 4, TITLE_SILHOUETTE | TITLE_NEW_DIGIMON
	db 4, TITLE_SILHOUETTE
endr
	db 16, TITLE_SILHOUETTE | TITLE_NEW_DIGIMON
	db 0
	db 0 ; unused
.Restart:
	db 12, TITLE_SILHOUETTE
	db 12, TITLE_SILHOUETTE | TITLE_NEW_DIGIMON
	db 0

TitleDigivolutions:
; What Koromon becomes, a different way each time. Each step is one that it can
; take in the game, which tools/digimon/validate.py checks.
	table_width TITLE_STAGES
	db TITLE_KOROMON, TITLE_AGUMON, TITLE_GREYMON, TITLE_MTLGREYMON, TITLE_WARGREYMON
	db TITLE_KOROMON, TITLE_GUILMON, TITLE_GROWLMON, TITLE_WRGROWLMON, TITLE_GALLANTMON
	db TITLE_KOROMON, TITLE_BETAMON, TITLE_SEADRAMON, TITLE_MSEADRAMON, TITLE_MTLSEADRMN
	db TITLE_KOROMON, TITLE_AGUMON, TITLE_NUMEMON, TITLE_MONZAEMON, TITLE_CHERUBIMON
	db TITLE_KOROMON, TITLE_CANDLEMON, TITLE_WIZARDMON, TITLE_MYOTISMON, TITLE_DIABOROMON
	db TITLE_KOROMON, TITLE_AGUMON, TITLE_GREYMON, TITLE_SKLGREYMON, TITLE_MCHNDRAMON
	assert_table_length NUM_TITLE_DIGIVOLUTIONS

TitleDigimonPics:
	table_width 3
	dba TitleKoromonGFX
	dba TitleAgumonGFX
	dba TitleGreymonGFX
	dba TitleMtlgreymonGFX
	dba TitleWargreymonGFX
	dba TitleGuilmonGFX
	dba TitleGrowlmonGFX
	dba TitleWrgrowlmonGFX
	dba TitleGallantmonGFX
	dba TitleBetamonGFX
	dba TitleSeadramonGFX
	dba TitleMseadramonGFX
	dba TitleMtlseadrmnGFX
	dba TitleNumemonGFX
	dba TitleMonzaemonGFX
	dba TitleCherubimonGFX
	dba TitleCandlemonGFX
	dba TitleWizardmonGFX
	dba TitleMyotismonGFX
	dba TitleDiaboromonGFX
	dba TitleSklgreymonGFX
	dba TitleMchndramonGFX
	assert_table_length NUM_TITLE_DIGIMON

TitleDigimonPalettes:
	table_width 2 colors
if DEF(MONOCHROME)
rept NUM_TITLE_DIGIMON
	MONOCHROME_RGB_TWO
endr
else
INCLUDE "gfx/pokemon/koromon/normal.pal"
INCLUDE "gfx/pokemon/agumon/normal.pal"
INCLUDE "gfx/pokemon/greymon_plain/normal.pal"
INCLUDE "gfx/pokemon/mtlgreymon/normal.pal"
INCLUDE "gfx/pokemon/wargreymon_plain/normal.pal"
INCLUDE "gfx/pokemon/guilmon/normal.pal"
INCLUDE "gfx/pokemon/growlmon/normal.pal"
INCLUDE "gfx/pokemon/wrgrowlmon/normal.pal"
INCLUDE "gfx/pokemon/gallantmon/normal.pal"
INCLUDE "gfx/pokemon/betamon/normal.pal"
INCLUDE "gfx/pokemon/seadramon/normal.pal"
INCLUDE "gfx/pokemon/mseadramon/normal.pal"
INCLUDE "gfx/pokemon/mtlseadrmn_plain/normal.pal"
INCLUDE "gfx/pokemon/numemon_plain/normal.pal"
INCLUDE "gfx/pokemon/monzaemon/normal.pal"
INCLUDE "gfx/pokemon/cherubimon/normal.pal"
INCLUDE "gfx/pokemon/candlemon/normal.pal"
INCLUDE "gfx/pokemon/wizardmon/normal.pal"
INCLUDE "gfx/pokemon/myotismon_plain/normal.pal"
INCLUDE "gfx/pokemon/diaboromon_plain/normal.pal"
INCLUDE "gfx/pokemon/sklgreymon_plain/normal.pal"
INCLUDE "gfx/pokemon/mchndramon/normal.pal"
endc
	assert_table_length NUM_TITLE_DIGIMON

TitleDigiCodeColumns:
; strip * 32 + position in the strip, bottom row, speed
; The Digimon is below the middle columns. Its tiles have the same numbers as
; DigiCode, in the other VRAM bank.
	table_width 3
	db 0 * 32 + 10, 18, DIGICODE_SLOW
	db 1 * 32 + 21, 18, DIGICODE_FAST
	db 2 * 32 + 19, 18, DIGICODE_SLOW
	db 3 * 32 + 24, 18, DIGICODE_FAST
	db 3 * 32 + 24, 18, DIGICODE_SLOW
	db 2 * 32 +  8, 18, DIGICODE_FAST
	db 1 * 32 + 31, 11, DIGICODE_SLOW
	db 0 * 32 + 11, 11, DIGICODE_SLOW
	db 0 * 32 + 25, 11, DIGICODE_SLOW
	db 1 * 32 + 28, 11, DIGICODE_SLOW
	db 2 * 32 +  5, 11, DIGICODE_FAST
	db 3 * 32 + 28, 11, DIGICODE_SLOW
	db 3 * 32 + 24, 11, DIGICODE_SLOW
	db 2 * 32 + 27, 11, DIGICODE_SLOW
	db 1 * 32 + 19, 18, DIGICODE_FAST
	db 0 * 32 + 26, 18, DIGICODE_SLOW
	db 0 * 32 + 12, 18, DIGICODE_FAST
	db 1 * 32 + 17, 18, DIGICODE_SLOW
	db 2 * 32 + 31, 18, DIGICODE_FAST
	db 3 * 32 + 11, 18, DIGICODE_SLOW
	assert_table_length SCREEN_WIDTH

; Each column shows one of these strips, which repeat and move up.
; The symbols are dim from 0, medium from 10 and bright from 20. 30 is blank.
	align 8
TitleDigiCodeStrips:
	db 29, 11, 18, 14,  0,  1,  3,  8,  5, 30, 30, 30, 30, 30, 30, 30, 30, 25, 10, 15, 18,  3,  7, 30, 30, 30, 30, 30, 30, 30, 30, 30
	db 28, 19, 11, 14,  9,  4, 30, 30, 30, 30, 30, 30, 29, 11, 17, 15,  1,  6,  7,  4,  8,  1, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30
	db 23, 15, 11, 10,  4,  6,  8,  3,  9,  8, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 20, 16, 13, 17,  4, 30, 30, 30, 30, 30, 30, 30
	db 25, 11, 12, 19,  8, 30, 30, 30, 30, 23, 11, 15, 14,  3,  7,  8, 30, 30, 30, 30, 30, 30, 23, 12, 14, 19,  0,  4, 30, 30, 30, 30

TitleDigiCodePalettes:
INCLUDE "gfx/title/digicode.pal"

TitleDigiCodeGFX:
INCBIN "gfx/title/digicode.2bpp.lzp"
