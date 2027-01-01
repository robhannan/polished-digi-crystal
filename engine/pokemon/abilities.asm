PrintAbility:
; Print ability b at hl.
	push hl
	ld l, b
	ld h, 0
	ld bc, AbilityNames
	add hl, hl
	add hl, bc
	ld a, [hli]
	ld d, [hl]
	ld e, a
	pop hl
	rst PlaceString
	ret

BufferAbility:
	ld de, wStringBuffer1
_BufferAbility:
; Buffer name for b into wStringBuffer1
	ld l, b
	ld h, 0
	ld bc, AbilityNames
	add hl, hl
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
.loop
	ld a, [hli]
	ld [de], a
	inc de
	cp '@'
	ret z
	jr .loop

PrintAbilityDescription:
; Print ability description for b
	call GetAbilityDescription
	hlcoord 1, 15
	jmp PlaceNarrowDescription

DEF WIDE_DESCRIPTION_LENGTH EQU 2 * TILEMAP_WIDTH * 2 ; two lines as far apart as PlaceString puts them

PrintWideAbilityDescription:
; Print ability description for b in the regular font, on two rows at hl.
	ldh a, [rWBK]
	push af
	ld a, BANK(wNarrowCellTiles)
	ldh [rWBK], a
	push hl
	push bc
	; The string breaks its line for the narrow font, so print it on the side first.
	ld hl, wNarrowCellTiles
	ld bc, WIDE_DESCRIPTION_LENGTH
	ld a, ' '
	rst ByteFill
	pop bc
	call GetAbilityDescription
	ld a, [wTextboxFlags]
	push af
	set USE_BG_MAP_WIDTH_F, a
	res NO_LINE_SPACING_F, a
	ld [wTextboxFlags], a
	ld hl, wNarrowCellTiles
	rst PlaceString
	pop af
	ld [wTextboxFlags], a
	pop hl

	; de = the next word, hl = where it goes, c = columns left
	ld de, wNarrowCellTiles
	ld c, SCREEN_WIDTH - 1
.word
	ld a, [de]
	cp ' '
	jr z, .next
	push de
	ld b, 0
.measure
	inc b
	ld a, [de]
	inc de
	cp '-'
	jr z, .measured
	ld a, [de]
	cp ' '
	jr nz, .measure
.measured
	pop de
	ld a, c
	cp b
	jr nc, .copy
	; go to the start of the next row
	inc c
	ld a, b
	ld b, 0
	add hl, bc
	ld b, a
	ld c, SCREEN_WIDTH - 1
.copy
	ld a, [de]
	inc de
	ld [hli], a
	dec c
	dec b
	jr nz, .copy
	ld a, [de]
	cp ' '
	jr nz, .word
	ld a, c
	and a
	jr z, .next
	inc hl
	dec c
.next
	inc de
	ld a, e
	cp LOW(wNarrowCellTiles) + WIDE_DESCRIPTION_LENGTH
	jr c, .word
	pop af
	ldh [rWBK], a
	ret

GetAbilityDescription:
; Return ability description b in de.
	ld l, b
	ld h, 0
	ld bc, AbilityDescriptions
	add hl, hl
	add hl, bc
	ld a, [hli]
	ld d, [hl]
	ld e, a
	ret

INCLUDE "data/abilities/names.asm"

INCLUDE "data/abilities/descriptions.asm"
