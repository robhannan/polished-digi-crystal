Elevator::
	call .LoadPointer
	call .FindCurrentFloor
	jr c, .quit
	ld [wElevatorOriginFloor], a
	call Elevator_AskWhichFloor
	jr c, .quit
	ld hl, wElevatorOriginFloor
	cp [hl]
	jr z, .quit
	call Elevator_GoToFloor
	and a
	ret

.quit
	scf
	ret

.LoadPointer:
	ld a, b
	ld [wElevatorPointerBank], a
	ld a, e
	ld [wElevatorPointerLo], a
	ld a, d
	ld [wElevatorPointerHi], a
	ld de, wCurElevator
	ld bc, 4
	ld hl, wElevatorPointerLo
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, [wElevatorPointerBank]
	call GetFarByte
	inc hl
	ld [de], a
	inc de
.loop
	ld a, [wElevatorPointerBank]
	call GetFarByte
	ld [de], a
	inc de
	add hl, bc
	cp -1
	jr nz, .loop
	ret

.FindCurrentFloor:
	ld hl, wElevatorPointerLo
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, [wElevatorPointerBank]
	call GetFarByte
	ld c, a
	inc hl
	ld a, [wBackupMapGroup]
	ld d, a
	ld a, [wBackupMapNumber]
	ld e, a
	ld b, 0
.loop2
	ld a, [wElevatorPointerBank]
	call GetFarByte
	cp -1
	jr z, .fail
	inc hl
	inc hl
	ld a, [wElevatorPointerBank]
	call GetFarByte
	inc hl
	cp d
	jr nz, .next1
	ld a, [wElevatorPointerBank]
	call GetFarByte
	inc hl
	cp e
	jr nz, .next2
	jr .done

.next1
	inc hl
.next2
	inc b
	jr .loop2

.done
	xor a
	ld a, b
	ret

.fail
	scf
	ret

Elevator_GoToFloor:
	push af
	ld hl, wElevatorPointerLo
	ld a, [hli]
	ld h, [hl]
	ld l, a
	inc hl
	pop af
	ld bc, 4
	rst AddNTimes
	inc hl
	ld de, wBackupWarpNumber
	ld a, [wElevatorPointerBank]
	ld bc, 3
	jmp FarCopyBytes

Elevator_AskWhichFloor:
	call LoadStandardMenuHeader
	ld hl, Elevator_WhichFloorText
	call PrintText
	call Elevator_GetCurrentFloorText
	ld hl, Elevator_MenuDataHeader
	call CopyMenuHeader
	farcall InitFloorListNames
	call InitScrollingMenu
	call UpdateSprites
	xor a
	ld [wMenuScrollPosition], a
	call ScrollingMenu
	call CloseWindow
	ld a, [wMenuJoypad]
	cp PAD_B
	jr z, .cancel
	xor a
	ld a, [wScrollingMenuCursorPosition]
	ret

.cancel
	scf
	ret

Elevator_WhichFloorText:
	; Which floor?
	text_farend _AskFloorElevatorText
Elevator_GetCurrentFloorText:
	ld hl, wOptions1
	ld a, [hl]
	push af
	set NO_TEXT_SCROLL, [hl]
	hlcoord 0, 0
	lb bc, 4, 8
	call Textbox
	hlcoord 1, 2
	ld de, Elevator_CurrentFloorText
	lb bc, FLOOR_LABEL_TILE, FLOOR_LABEL_CELLS
	call PlaceMenuLabel
	push bc
	call Elevator_GetCurrentFloor
	call GetFloorName
	pop bc
	hlcoord 4, 4
	ld c, FLOOR_CELLS
	call PlaceMenuLabel
	pop af
	ld [wOptions1], a
	ret

Elevator_CurrentFloorText:
	db "Now on:@"

Elevator_GetCurrentFloor:
; Return the current floor in e.
	ld a, [wElevatorOriginFloor]
	ld e, a
	ld d, 0
	ld hl, wCurElevatorFloors
	add hl, de
	ld e, [hl]
	ret

Elevator_MenuDataHeader:
	db MENU_BACKUP_TILES
	menu_coords 12, 1, 18, 9
	dw Elevator_MenuData2
	db 1 ; default option

Elevator_MenuData2:
	db SCROLLINGMENU_DISPLAY_ARROWS | SCROLLINGMENU_CALL_FUNCTION1_CANCEL ; flags
	db 4, 0 ; rows, columns
	db 1 ; horizontal spacing
	dbw 0, wCurElevator
	dba .GetElevatorFloorStrings
	dba NULL
	dba NULL

.GetElevatorFloorStrings:
	ld h, d
	ld l, e
	ld a, [wMenuSelection]
	ld e, a
	ld d, NARROW_LIST_FLOOR
	farjp PlaceNarrowListName

GetFloorName::
; Copy the name of floor e to wStringBuffer1, and return it in de.
	ld d, 0
	ld hl, ElevatorFloorNames
	add hl, de
	ld e, [hl]
	add hl, de
	ld d, h
	ld e, l
	ld hl, wStringBuffer1
	push hl
	call CopyName2
	pop de
	ret

INCLUDE "data/events/elevator_floors.asm"
