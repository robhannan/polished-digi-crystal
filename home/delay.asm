ClearBGPalettes::
	call ClearPalettes
	jr ApplyTilemapInVBlank

ApplyAttrmapInVBlank::
; Tell VBlank to update Attr Map
	ld a, TRANSFER_ATTRMAP
	jr _ApplyAttrOrTilemapInVBlank

ApplyAttrAndTilemapInVBlank::
	; Line tiles can't have their attributes updated some frames before them.
	ld a, [wNarrowTextCells]
	and a
	jr z, .no_line_tiles
	farcall CopyTextboxRowsWithoutTransfer
.no_line_tiles
	call ApplyAttrmapInVBlank

ApplyTilemapInVBlank::
	ld a, [wNarrowTextCells]
	and a
	jr z, .no_line_tiles
	farcall UpdateNarrowTextCells
.no_line_tiles
	ld a, TRANSFER_TILEMAP
_ApplyAttrOrTilemapInVBlank:
	ldh [hBGMapMode], a

; TODO: Update the audio engine so we can remove the calls to SFXDelay* routines,
; without causing odd button sounds when the artifical delays are gone.

SFXDelay2::
Delay2::
	ld c, 2
SFXDelayFrames::
DelayFrames::
; Wait c frames
	call DelayFrame
	dec c
	jr nz, DelayFrames
	ret

DelayFrame::
; Wait for one frame
	ldh a, [rLY]
	ldh [hDelayFrameLY], a
	xor a ; ld a, FALSE
	ldh [hVBlankOccurred], a

; Wait for the next VBlank, halting to conserve battery
DelayFrameHalt:
	halt
	nop
	; fallthrough
MaybeDelayFrame:
; Used in place of DelayFrame for special cases.
	ldh a, [hVBlankOccurred]
	and a
	jr z, DelayFrameHalt
	ret

ConsumeGenericDelay::
	ld a, [wGenericDelay]
	and a
	ret z
	ld c, a
	jr DelayFrames
