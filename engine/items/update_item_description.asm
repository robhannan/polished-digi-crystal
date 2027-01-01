UpdateItemDescriptionAndBagQuantity:
	call ClearMartLabel
	ld a, [wMenuSelection]
	cp -1
	jr z, UpdateItemDescription
	ld de, BagString
	call PlaceMartLabel
	ld a, [wMenuSelection]
	call GetQuantityInBag
	hlcoord 5, 1
	push hl
	ld de, wItemCountHi
	lb bc, 2, 4
	call PrintNum
	pop hl
	; "Bag ×  9", "Bag × 99" "Bag ×999", or "Bag×9999"
	ld a, [hl]
	assert ' ' < $80 && '0' >= $80
	add a ; overflows iff a == ' '
	jr nc, .print_x
	dec hl
.print_x
	ld [hl], '×'
UpdateItemDescription:
	ld a, [wMenuSelection]
	ld [wCurSpecies], a
	call StartDescriptionBox
	ld a, [wMenuSelection]
	cp -1
	jmp z, ClearDescription
	decoord 1, 14
	farjp PrintItemDescription

BagString:
	db "Bag@"

ClearMartLabel:
	hlcoord 1, 1
	lb bc, 1, 8
	jmp ClearBox

PlaceMartLabel:
; Print string de in the box at the top left.
	hlcoord 1, 1
	lb bc, MART_LABEL_TILE, MART_LABEL_TILES
	farcall PlaceNarrowCells
	ld c, MART_LABEL_TILES
	jmp PlaceMenuString

UpdateExpCandyDescriptionAndBagQuantity:
	call ClearMartLabel
	ld a, [wMenuSelection]
	cp -1
	jr z, UpdateExpCandyDescription
	ld de, BagString
	call PlaceMartLabel
	ld a, [wMenuSelection]
	call GetExpCandyQuantity
	hlcoord 5, 1
	push hl
	ld de, wItemCountHi
	lb bc, 2, 4
	call PrintNum
	pop hl
	; "Bag ×  9", "Bag × 99" "Bag ×999", or "Bag×9999"
	ld a, [hl]
	assert ' ' < $80 && '0' >= $80
	add a ; overflows iff a == ' '
	jr nc, .print_x
	dec hl
.print_x
	ld [hl], '×'
UpdateExpCandyDescription:
	ld a, [wMenuSelection]
	ld [wCurSpecies], a
	call StartDescriptionBox
	ld a, [wMenuSelection]
	cp -1
	jmp z, ClearDescription
	decoord 1, 14
	farjp PrintExpCandyDescription

UpdateTMHMDescriptionAndOwnership:
	call ClearMartLabel
	ld a, [wMenuSelection]
	cp -1
	jr z, UpdateTMHMDescription
	ld a, [wCurTMHM]
	call CheckTMHM
	ld de, OwnedTMString
	jr c, .GotString
	ld de, UnownedTMString
.GotString
	call PlaceMartLabel
UpdateTMHMDescription:
	ld a, [wMenuSelection]
	ld [wCurSpecies], a
	call StartDescriptionBox
	ld a, [wMenuSelection]
	cp -1
	jr z, ClearDescription
	decoord 1, 14
	farjp PrintTMHMDescription

OwnedTMString:
	db "Owned@"
UnownedTMString:
	db "Unowned@"

UpdateKeyItemDescription:
	call StartDescriptionBox
	ld a, [wMenuSelection]
	and a
	jr z, ClearDescription
	decoord 1, 14
	farjp PrintKeyItemDescription

GetQuantityInBag:
	ld a, [wCurItem]
	push af
	ld a, [wMenuSelection]
	ld [wCurItem], a
	call CountItem
	pop af
	ret

GetExpCandyQuantity:
	ld a, [wMenuSelection]
	dec a
	ld hl, wCandyAmounts
	ld d, 0
	ld e, a
	add hl, de
	xor a
	ld [wItemCountHi], a
	ld a, [hl]
	ld [wItemCountLo], a
	ret

StartDescriptionBox:
; Draw the box at the bottom, unless it still has the last description.
	farcall CheckDescriptionBox
	ret z
	hlcoord TEXTBOX_X, TEXTBOX_Y
	lb bc, TEXTBOX_INNERH, TEXTBOX_INNERW
	jmp Textbox

ClearDescription:
	ld de, .EmptyString
	hlcoord TEXTBOX_INNERX, TEXTBOX_INNERY
	jmp PlaceNarrowDescription

.EmptyString:
	db "@"
