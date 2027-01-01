PokegearPhone_Init:
	ld hl, wJumptableIndex
	inc [hl]
	xor a
	ld [wPokegearPhoneScrollPosition], a
	ld [wPokegearPhoneCursorPosition], a
	ld [wPokegearPhoneSelectedPerson], a

	ld hl, wPhoneList
	ld b, wPhoneListEnd - wPhoneList
	call CountSetBits
	dec a
	ld [wPokegearPhoneMaxContact], a

	ld a, CGB_POKEGEAR_PALS
	call GetCGBLayout
	call SetDefaultBGPAndOBP

	call InitPokegearTilemap
	call ExitPokegearRadio_HandleMusic
	jmp PokegearPhone_AskWhom

PokegearPhone_Joypad:
	ld hl, hJoyPressed
	ld a, [hl]
	and PAD_B
	jr nz, .b
	ld a, [hl]
	and PAD_A
	jr nz, .a
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_LEFT
	jr nz, .left
	ld a, [hl]
	and PAD_RIGHT
	jr nz, .right
	jmp PokegearPhone_GetDPad

.left
	ld a, [wPokegearFlags]
	bit POKEGEAR_MAP_CARD_F, a
	jr z, .no_map
	lb bc, POKEGEARCARD_MAP, POKEGEARSTATE_MAPCHECKREGION
	jr .switch_page

.no_map
	lb bc, POKEGEARCARD_CLOCK, POKEGEARSTATE_CLOCKINIT
	jr .switch_page

.right
	ld a, [wPokegearFlags]
	bit POKEGEAR_RADIO_CARD_F, a
	ret z
	lb bc, POKEGEARCARD_RADIO, POKEGEARSTATE_RADIOINIT
.switch_page
	jmp Pokegear_SwitchPage

.b
	ld hl, wJumptableIndex
	set 7, [hl]
	ret

.a
	call PokegearPhone_GetCellNumber
	ld a, c
	and a
	ret z
	ld [wPokegearPhoneSelectedPerson], a
	call PokegearPhoneContactSubmenu
	jr c, .quit_submenu
	ld hl, wJumptableIndex
	inc [hl]
	ret

.quit_submenu
	ld a, POKEGEARSTATE_PHONEJOYPAD
	ld [wJumptableIndex], a
	ret

PokegearPhone_MakePhoneCall:
; Open the mail of the selected contact, or write to them.
	ld a, [wPokegearPhoneReadMail]
	and a
	jr nz, .got_service
	call GetMapPhoneService
	and a
	jr nz, .no_service
.got_service
	ld hl, wOptions1
	res NO_TEXT_SCROLL, [hl]
	xor a
	ldh [hInMenu], a
	ld a, [wPokegearPhoneReadMail]
	and a
	jr nz, .read
	ld hl, .Sending
	call PrintText
	ld c, 40
	call DelayFrames
	ld de, SFX_CALL
	call PlaySFX
	ld hl, .Reply
	call PrintText
	call WaitSFX
	ld a, [wPokegearPhoneSelectedPerson]
	ld b, a
	call MakePhoneCallFromPokegear
	jr .done

.read
	ld a, [wPokegearPhoneSelectedPerson]
	ld b, a
	call ReadMailFromPokegear
.done
	ld c, 10
	call DelayFrames
	ld hl, wOptions1
	set NO_TEXT_SCROLL, [hl]
	ld a, $1
	ldh [hInMenu], a
	ld hl, wJumptableIndex
	inc [hl]
	ret

.no_service
	ld de, SFX_NO_SIGNAL
	call PlaySFX
	ld hl, .OutOfServiceArea
	call PrintText
	jr PokegearPhone_ReturnToList

.Sending:
	text_farend _GearSendingMailText
.Reply:
	text_farend _GearReplyText
.OutOfServiceArea:
	text_farend _GearOutOfServiceText

PokegearPhone_FinishPhoneCall:
	ldh a, [hJoyPressed]
	and PAD_A | PAD_B
	ret z
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	call PokegearPhone_PlaceUnreadCount
	ld a, PHONE_DRAW_NOTHING
	call PokegearPhone_UpdateDisplayList
	call ShowPokegearChanges
	; fallthrough

PokegearPhone_ReturnToList:
	ld a, POKEGEARSTATE_PHONEJOYPAD
	ld [wJumptableIndex], a
	; fallthrough

PokegearPhone_AskWhom:
; The logo has room next to this. Other texts replace the whole message box.
	ld hl, PokegearText_WhomToWrite
	call PrintText
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	hlcoord MAIL_LOGO_X, MAIL_LOGO_Y
	lb bc, MAIL_LOGO_HEIGHT, MAIL_LOGO_WIDTH
	ld e, GEAR_LOGO_TILE
	call PlacePokegearLogo
	; The upper row has cells of the text, which would otherwise get bank 0 again.
	assert MAIL_LOGO_Y == TEXTBOX_INNERY && MAIL_LOGO_WIDTH == 3
	xor a
	ld hl, wNarrowTextCellMap + MAIL_LOGO_X - TEXTBOX_INNERX
	ld [hli], a
	ld [hli], a
	ld [hl], a
	jmp ShowPokegearChanges

PokegearPhone_GetDPad:
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_UP
	jr nz, .up
	ld a, [hl]
	and PAD_DOWN
	jr nz, .down
	ret

.up
	ld hl, wPokegearPhoneCursorPosition
	ld a, [hl]
	and a
	jr z, .scroll_page_up
	dec [hl]
	jr .done_joypad_same_page

.scroll_page_up
	ld hl, wPokegearPhoneScrollPosition
	ld a, [hl]
	and a
	ret z
	dec [hl]
	xor a
	jr .done_joypad_update_page

.down
	ld hl, wPokegearPhoneCursorPosition
	ld a, [wPokegearPhoneMaxContact]
	ld b, a
	ld a, [wPokegearPhoneScrollPosition]
	add [hl]
	cp b
	ret nc
	ld a, [hl]
	cp PHONE_LIST_ROWS - 1
	jr nc, .scroll_page_down
	inc [hl]
	jr .done_joypad_same_page

.scroll_page_down
	ld hl, wPokegearPhoneScrollPosition
	ld a, [wNumSetBits]
	sub PHONE_LIST_ROWS
	ret c
	cp [hl]
	ret z
	inc [hl]
	ld a, PHONE_LIST_ROWS - 1
	jr .done_joypad_update_page

.done_joypad_same_page
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	call PokegearPhone_UpdateCursor
	jmp ShowPokegearChanges

.done_joypad_update_page
	push af
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	pop af
	call PokegearPhone_UpdateDisplayList
	jmp ShowPokegearChanges

PokegearPhone_PlaceLabels:
	hlcoord PHONE_NAME_X, 2
	lb bc, PHONE_HEADING_TILE, PHONE_HEADING_CELLS
	ld de, .Mail
	call PlaceMenuLabel
	call PokegearPhone_PlaceUnreadCount
	ld a, PHONE_DRAW_EVERYTHING
	jr PokegearPhone_UpdateDisplayList

.Mail: db "Mail@"

PokegearPhone_PlaceUnreadCount:
; Show how many mails are unread. This changes wNumSetBits.
	ld hl, wUnreadMail
	ld b, wUnreadMailEnd - wUnreadMail
	call CountSetBits
	ld hl, wStringBuffer2
	ld [hl], '@'
	and a
	jr z, .got_string
	ld de, wNumSetBits
	lb bc, PRINTNUM_LEFTALIGN | 1, 2
	call PrintNum
	ld de, .New
.copy
	ld a, [de]
	inc de
	ld [hli], a
	cp '@'
	jr nz, .copy
.got_string
	hlcoord PHONE_COUNT_X, 2
	lb bc, PHONE_COUNT_TILE, PHONE_COUNT_CELLS
	ld de, wStringBuffer2
	jmp PlaceMenuLabel

.New: db " new@"

PokegearPhone_UpdateDisplayList:
; Place the page again. Only the contact on row a is drawn, as the others already have been,
; unless a says otherwise.
	ld [wPokegearPhoneDrawRow], a
	call PlacePhonePage
	hlcoord PHONE_NAME_X, 2
	lb bc, PHONE_HEADING_TILE, PHONE_HEADING_CELLS
	farcall PlaceNarrowCellsInBank1
	hlcoord PHONE_COUNT_X, 2
	lb bc, PHONE_COUNT_TILE, PHONE_COUNT_CELLS
	farcall PlaceNarrowCellsInBank1
	xor a
.loop
	ld [wPokegearPhoneLoadNameBuffer], a
	call .PlaceContact
	ld a, [wPokegearPhoneLoadNameBuffer]
	inc a
	cp PHONE_LIST_ROWS
	jr nz, .loop

	; Arrows, if there are more contacts
	ld a, [wPokegearPhoneScrollPosition]
	ld b, a
	and a
	jr z, .no_up_arrow
	ld a, GEAR_UP_TILE
	ldcoord_a 14, 2
.no_up_arrow
	ld a, [wPokegearPhoneMaxContact]
	sub b
	cp PHONE_LIST_ROWS
	jr c, PokegearPhone_UpdateCursor
	ld a, GEAR_DOWN_TILE
	ldcoord_a 15, 2
	; fallthrough

PokegearPhone_UpdateCursor:
; Highlight the selected row.
	hlcoord 1, PHONE_LIST_Y, wAttrmap
	ld a, [wPokegearPhoneCursorPosition]
	ld e, a
	ld d, PHONE_LIST_ROWS
.row
	ld b, PAL_GEAR
	ld a, e
	and a
	jr nz, .got_palette
	ld b, PAL_GEAR_INVERTED
.got_palette
	ld c, SCREEN_WIDTH - 2
.cell
	ld a, [hl]
	and ~BG_PALETTE
	or b
	ld [hli], a
	dec c
	jr nz, .cell
	inc hl
	inc hl
	dec e
	dec d
	jr nz, .row
	ret

PokegearPhone_UpdateDisplayList.PlaceContact:
	ld hl, wPokegearPhoneScrollPosition
	ld a, [wPokegearPhoneLoadNameBuffer]
	add [hl]
	ld e, a
	push de
	call PokegearPhone_GetCellNumberFromE
	pop de
	ld a, c
	and a
	ret z

	hlcoord PHONE_UNREAD_X, PHONE_LIST_Y
	ld a, [wPokegearPhoneLoadNameBuffer]
	push bc
	ld bc, SCREEN_WIDTH
	rst AddNTimes
	pop bc
	call CheckUnreadMail
	jr z, .read
	ld [hl], GEAR_UNREAD_TILE
.read
	assert PHONE_NAME_X == PHONE_UNREAD_X + 1
	inc hl

	; b = first tile of the slot
	ld a, e
	and PHONE_LIST_SLOTS - 1
	assert PHONE_LIST_SLOTS == 8 && PHONE_SLOT_TILES == 14 && GEAR_LABEL_TILE == 0
	ld b, a
	add a
	add a
	add a
	sub b
	add a
	ld b, a

	ld a, [wPokegearPhoneDrawRow]
	cp PHONE_DRAW_EVERYTHING
	jmp z, PlaceCallerNameAndClass
	ld e, a
	ld a, [wPokegearPhoneLoadNameBuffer]
	cp e
	jmp z, PlaceCallerNameAndClass
	ld c, PHONE_NAME_CELLS
	farcall PlaceNarrowCellsInBank1
	ld de, PHONE_CLASS_X - PHONE_NAME_X
	add hl, de
	ld a, b
	add PHONE_NAME_CELLS
	ld b, a
	ld c, PHONE_CLASS_CELLS
	farjp PlaceNarrowCellsInBank1

PokegearPhone_DeletePhoneNumber:
	call PokegearPhone_GetCellNumber
	call DelCellNum
	ld hl, wPokegearPhoneMaxContact
	dec [hl]
; Check if scroll position should be decremented as a result
	ld hl, wNumSetBits
	dec [hl]
	ld a, [wPokegearPhoneScrollPosition]
	and a
	jr z, .not_scrolled
	add PHONE_LIST_ROWS - 1 ; assume cursor position is at the bottom for this calculation
	cp [hl]
	ret c
	sub PHONE_LIST_ROWS
	ld [wPokegearPhoneScrollPosition], a
	ret

.not_scrolled
; Don't stay below the last contact.
	ld hl, wPokegearPhoneCursorPosition
	ld a, [wPokegearPhoneMaxContact]
	cp [hl]
	ret nc
	ld [hl], a
	ret

PokegearPhone_GetCellNumber:
; Returns nth contact from wPhoneList in c, c=0 for invalid contact
; Input: wPokegearPhoneCursorPosition + wPokegearPhoneCursorPosition
	ld a, [wPokegearPhoneScrollPosition]
	ld e, a
	ld a, [wPokegearPhoneCursorPosition]
	add e
	ld e, a
	;fallthrough
PokegearPhone_GetCellNumberFromE:
; Returns e-th contact from wPhoneList in c, c=0 for invalid contact
; Input: e
	inc e
	call PokegearPhone_CountSetBits
	cp e ; result is returned in a
	ld c, 0
	ret c
.loop
	inc c
	call CheckCellNum
	jr z, .loop
	dec e
	jr nz, .loop
	ret

PokegearPhone_CountSetBits:
; Returns result in wNumSetBits
	ld hl, wPhoneList
	ld b, wPhoneListEnd - wPhoneList
	jmp CountSetBits

PokegearPhoneContactSubmenu:
	call PokegearPhone_GetCellNumber
	call CheckCanDeletePhoneNumber
	ld a, c
	and a
	ld hl, .WriteCancelJumptable
	ld de, .WriteCancelStrings
	jr z, .got_menu_data
	; Only contacts that can be deleted send mail that can wait.
	ld a, [wPokegearPhoneSelectedPerson]
	ld c, a
	call CheckUnreadMail
	ld hl, .WriteDeleteCancelJumptable
	ld de, .WriteDeleteCancelStrings
	jr z, .got_menu_data
	ld hl, .ReadWriteDeleteCancelJumptable
	ld de, .ReadWriteDeleteCancelStrings
.got_menu_data
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	push hl
	push de
	ld a, [de]
	ld l, a
	inc de
	ld a, [de]
	ld h, a
	inc de
	push hl
	bccoord -1, -2, 0
	add hl, bc
	ld a, [de]
	inc de
	add a
	ld b, a
	ld c, 8
	push de
	call Textbox
	pop de
	pop hl
	inc hl
	ld b, PHONE_SUBMENU_TILE
	call PlaceMenuLabels
	pop de
	xor a
	ld [wPokegearPhoneSubmenuCursor], a
	call .UpdateCursor
	push de
	call ShowPokegearChanges
	pop de
	ld a, TRANSFER_TILEMAP
	ldh [hBGMapMode], a
.loop
	push de
	call JoyTextDelay
	pop de
	ld hl, hJoyPressed
	ld a, [hl]
	and PAD_UP
	jr nz, .d_up
	ld a, [hl]
	and PAD_DOWN
	jr nz, .d_down
	ld a, [hl]
	and PAD_A | PAD_B
	jr nz, .a_b
	call DelayFrame
	jr .loop

.d_up
	ld hl, wPokegearPhoneSubmenuCursor
	ld a, [hl]
	and a
	jr z, .loop
	dec [hl]
	call .UpdateCursor
	jr .loop

.d_down
	ld hl, 2
	add hl, de
	ld a, [wPokegearPhoneSubmenuCursor]
	inc a
	cp [hl]
	jr nc, .loop
	ld [wPokegearPhoneSubmenuCursor], a
	call .UpdateCursor
	jr .loop

.a_b
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	ld a, PHONE_DRAW_NOTHING
	call PokegearPhone_UpdateDisplayList
	call ShowPokegearChanges
	ld a, TRANSFER_TILEMAP
	ldh [hBGMapMode], a
	pop hl
	ldh a, [hJoyPressed]
	and PAD_B
	jr nz, .Cancel
	ld a, [wPokegearPhoneSubmenuCursor]
	jmp JumpTable

.Cancel:
	call PokegearPhone_AskWhom
	scf
	ret

.Delete:
	ld hl, PokegearText_DeleteStoredNumber
	call MenuTextbox
	call YesNoBox
	call ExitMenu
	jr c, .Cancel
	call PokegearPhone_DeletePhoneNumber
	call PokegearPhone_PlaceUnreadCount
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	ld a, PHONE_DRAW_EVERYTHING
	call PokegearPhone_UpdateDisplayList
	call ShowPokegearChanges
	call PokegearPhone_AskWhom
	scf
	ret

.Read:
	ld a, TRUE
	jr .got_action

.Write:
	xor a
.got_action
	ld [wPokegearPhoneReadMail], a
	and a
	ret

.UpdateCursor:
	push de
	ld a, [de]
	inc de
	ld l, a
	ld a, [de]
	inc de
	ld h, a
	ld a, [de]
	ld c, a
	push hl
	ld a, ' '
	ld de, SCREEN_WIDTH * 2
.clear_column
	ld [hl], a
	add hl, de
	dec c
	jr nz, .clear_column
	pop hl
	ld a, [wPokegearPhoneSubmenuCursor]
	ld bc, SCREEN_WIDTH  * 2
	rst AddNTimes
	ld [hl], '▶'
	pop de
	ret

.ReadWriteDeleteCancelStrings:
	dwcoord 10, 4
	db 4
	db 3, "Read@"
	db 3, "Write@"
	db 4, "Delete@"
	db 4, "Cancel@"
	db 0

.ReadWriteDeleteCancelJumptable:
	dw .Read
	dw .Write
	dw .Delete
	dw .Cancel

.WriteDeleteCancelStrings:
	dwcoord 10, 6
	db 3
	db 3, "Write@"
	db 4, "Delete@"
	db 4, "Cancel@"
	db 0

.WriteDeleteCancelJumptable:
	dw .Write
	dw .Delete
	dw .Cancel

.WriteCancelStrings:
	dwcoord 10, 8
	db 2
	db 3, "Write@"
	db 4, "Cancel@"
	db 0

.WriteCancelJumptable:
	dw .Write
	dw .Cancel
