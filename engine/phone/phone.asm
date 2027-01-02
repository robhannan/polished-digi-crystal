PhoneFlagAction:
	ld hl, wPhoneList
	; fallthrough
ContactFlagAction:
; Valid contacts start from index 1, but the flag arrays start at index 0.
	push bc
	dec c
	ld d, 0
	farcall SmallFlagAction
	pop bc
	ret

UnreadMailFlagAction:
	ld hl, wUnreadMail
	jr ContactFlagAction

CheckUnreadMail:
; Returns nz if contact c has sent a mail that hasn't been opened.
	push hl
	push de
	ld b, CHECK_FLAG
	call UnreadMailFlagAction
	pop de
	pop hl
	ret

AddPhoneNumber::
; Adds phone number c to the contact list. Returns carry if already present.
	call CheckCellNum
	ret c
	ld b, SET_FLAG
	jr DoAddOrDelPhoneNumber

DelCellNum::
; Deletes phone number c from the contact list. Returns carry if not present.
	call CheckCellNum
	ccf
	ret c
	ld b, RESET_FLAG
	call UnreadMailFlagAction
	; fallthrough
DoAddOrDelPhoneNumber:
	call PhoneFlagAction
	xor a
	ret

CheckCellNum::
; Returns carry if phone number c is in the contact list.
	ld b, CHECK_FLAG
	call PhoneFlagAction
	scf
	ret nz
	xor a
	ret

CheckPhoneCall::
; Check if one of the contacts sends a mail. It can be read in the D-Terminal at any time,
; so this only shows a sign. Always returns nc.

	ld a, [wPlayerTileCollision]
	cp COLL_DOOR
	jr z, .no_call
	cp COLL_STAIRCASE
	jr z, .no_call
	cp COLL_CAVE
	jr z, .no_call

	call .timecheck
	jr nc, .no_call

	call Random
	ld b, a
	and 50 percent
	cp b
	jr nz, .no_call

	call GetMapPhoneService
	and a
	jr nz, .no_call

	call ChooseRandomCaller
	jr nc, .no_call

	ld c, a
	ld b, SET_FLAG
	call UnreadMailFlagAction
	farcall ShowMailSign
	ld de, SFX_CALL
	call PlaySFX
	farcall InitCallReceiveDelay

.no_call
	xor a
	ret

.timecheck
	farjp CheckReceiveCallTimer

CheckPhoneContactTimeOfDay:
	push hl
	push de
	push bc
	push af

	farcall CheckTime
	pop af
	and (1 << MORN) + (1 << DAY) + (1 << NITE) + (1 << EVE)
	and c

	jmp PopBCDEHL

ChooseRandomCaller:
; Returns a random available caller in a. Returns carry if one is found,
; otherwise nc.
	farcall CheckTime
	ld d, c
	xor a
	ld b, a
	ld c, NUM_PHONE_CONTACTS ; also the last phone contact.
	push af
.loop
	call .IsValidCaller
	jr nc, .next
	inc b

	; Check if we should replace our current caller. We should do this if
	; a random number between 0 and b-1 returns 0.
	ld a, b
	call RandomRange
	and a
	jr nz, .next
	pop af
	ld a, c
	scf
	push af

.next
	dec c
	jr nz, .loop
	pop af
	ret

.IsValidCaller:
	; First, check if the number is in our contact list in the first place.
	push bc
	push de
	call CheckCellNum
	pop de
	jr nc, .invalid

	; Their last mail has to be read before they send another one.
	call CheckUnreadMail
	jr nz, .invalid

	; Check if the trainer is active during this time.
	ld a, c
	ld hl, PhoneContacts + PHONE_CONTACT_SCRIPT2_TIME
	ld bc, PHONE_CONTACT_SIZE
	rst AddNTimes
	ld a, d
	and [hl]
	jr z, .invalid

	; Trainers don't write to us if they're in the same map as us.
	ld bc, PHONE_CONTACT_MAP_GROUP - PHONE_CONTACT_SCRIPT2_TIME
	add hl, bc
	ld a, [wMapGroup]
	cp [hl]
	jr nz, .valid
	inc hl
	ld a, [wMapNumber]
	cp [hl]
.valid
	scf
	jr nz, .done
.invalid
	xor a
.done
	pop bc
	ret

CheckSpecialPhoneCall::
	ld a, [wSpecialPhoneCallID]
	and a
	jr z, .NoPhoneCall

	dec a
	ld c, a
	ld b, 0
	ld hl, SpecialPhoneCallList
	ld a, SPECIALCALL_SIZE
	rst AddNTimes
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call _hl_
	jr nc, .NoPhoneCall

	call .DoSpecialPhoneCall
	inc hl
	inc hl
	ld a, [hli]
	ld e, a
	push hl
	call LoadCallerScript
	pop hl
	ld de, wCallerContact + PHONE_CONTACT_SCRIPT2_BANK
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	ld a, BANK(.script)
	ld hl, .script
	call CallScript
	scf
	ret
.NoPhoneCall:
	xor a
	ret

.script
	pause 30
	sjumpfwd Script_ReceivePhoneCall

.DoSpecialPhoneCall:
	ld a, [wSpecialPhoneCallID]
	dec a
	ld c, a
	ld b, 0
	ld hl, SpecialPhoneCallList
	ld a, SPECIALCALL_SIZE
	rst AddNTimes
	ret

SpecialCallOnlyWhenOutside:
	ld a, [wEnvironment]
	cp LAST_OUTDOOR_ENV + 1
	ret c ; same result as SpecialCallWhereverYouAre
	xor a
	ret

SpecialCallWhereverYouAre:
	scf
	ret

ReadMailFromPokegear:
; Open the mail from contact b.
	ld c, b
	push bc
	ld b, RESET_FLAG
	call UnreadMailFlagAction
	pop bc
	call GetContactToMail
	ld hl, PHONE_CONTACT_SCRIPT2_BANK
	assert PHONE_CONTACT_SCRIPT2_ADDR == PHONE_CONTACT_SCRIPT2_BANK + 1
	jr RunContactScript

GetContactToMail:
; Return the data of contact b in de.
	ld a, b
	ld [wCurCaller], a
	ld hl, PhoneContacts
	ld bc, PHONE_CONTACT_SIZE
	rst AddNTimes
	ld d, h
	ld e, l
	ret

MakePhoneCallFromPokegear:
; Write to contact b. Their answer comes right back.
	; Don't do this if you're in a link communication
	ld a, [wLinkMode]
	and a
	jr nz, .OutOfArea
	; The mail can't be sent from an area without service
	call GetMapPhoneService
	and a
	jr nz, .OutOfArea
	; Not everyone answers at any time
	call GetContactToMail
	ld hl, PHONE_CONTACT_SCRIPT1_TIME
	add hl, de
	ld a, [hl]
	call CheckPhoneContactTimeOfDay
	jr z, .OutOfArea
	; If we're in the same map as the person we're writing to,
	; use the "Just talk to that person" script.
	ld hl, PHONE_CONTACT_MAP_GROUP
	add hl, de
	ld a, [wMapGroup]
	cp [hl]
	jr nz, .Answer
	ld hl, PHONE_CONTACT_MAP_NUMBER
	add hl, de
	ld a, [wMapNumber]
	cp [hl]
	jr nz, .Answer
	ld b, BANK(PhoneScript_JustTalkToThem)
	ld hl, PhoneScript_JustTalkToThem
	jr RunPhoneScript

.OutOfArea:
	ld b, BANK(LoadOutOfAreaScript)
	ld de, LoadOutOfAreaScript
	jmp ExecuteCallbackScript

.Answer:
	ld hl, PHONE_CONTACT_SCRIPT1_BANK
	assert PHONE_CONTACT_SCRIPT1_ADDR == PHONE_CONTACT_SCRIPT1_BANK + 1
	; fallthrough

RunContactScript:
; Run the script whose bank and address are hl bytes into the contact data at de.
	add hl, de
	ld a, [hli]
	ld b, a
	ld a, [hli]
	ld h, [hl]
	ld l, a
	; fallthrough

RunPhoneScript:
	ld a, b
	ld [wPhoneScriptBank], a
	ld a, l
	ld [wPhoneCaller], a
	ld a, h
	ld [wPhoneCaller+1], a
	ld b, BANK(LoadPhoneScriptBank)
	ld de, LoadPhoneScriptBank
	jmp ExecuteCallbackScript

LoadPhoneScriptBank:
	memcall wPhoneScriptBank
	endcallback

LoadOutOfAreaScript:
	scall PhoneOutOfAreaScript
	endcallback

PhoneOutOfAreaScript:
	farwritetext _PhoneOutOfAreaText
	end

PhoneScript_JustTalkToThem:
	farwritetext _PhoneJustTalkToThemText
	end

Script_ReceivePhoneCall:
; For mails that are part of the story, which open right away.
	reanchormap
	callasm ShowSenderOfMail
	memcall wCallerContact + PHONE_CONTACT_SCRIPT2_BANK
	waitbutton
	closetext
	callasm InitCallReceiveDelay
	end

Script_SpecialBillCall::
	callasm .LoadBillScript
	sjump Script_ReceivePhoneCall

.LoadBillScript:
	ld e, PHONE_BILL
	; fallthrough

LoadCallerScript:
	ld a, e
	ld [wCurCaller], a
	ld hl, PhoneContacts
	ld bc, PHONE_CONTACT_SIZE
	ld a, e
	rst AddNTimes
	ld a, BANK(PhoneContacts)
	ld de, wCallerContact
	ld bc, PHONE_CONTACT_SIZE
	jmp FarCopyBytes

ShowSenderOfMail:
	call WaitSFX
	ld de, SFX_CALL
	call PlaySFX
	hlcoord 0, 0
	lb bc, 2, SCREEN_WIDTH - 2
	call Textbox
	hlcoord 1, 1
	ld [hl], '<MAIL>'
	hlcoord 3, 1
	ld a, [wCurCaller]
	ld c, a
	push bc
	call GetCallerName
	lb bc, NARROW_MAP_TILE_2, CALLER_NAME_CELLS
	call PlaceMenuLabel
	pop bc
	call GetCallerClass
	hlcoord 4, 2
	lb bc, NARROW_MAP_TILE, CALLER_CLASS_CELLS
	call PlaceMenuLabel
	call UpdateSprites
	call ApplyTilemap
	ld c, 40
	jmp DelayFrames

CopyCallerName:
; Copy the name of contact c to wStringBuffer2.
	call GetCallerName
	ld hl, wStringBuffer2
.loop
	ld a, [de]
	inc de
	ld [hli], a
	cp '@'
	jr nz, .loop
	ret

PlaceCallerNameAndClass:
; Print who contact c is at hl, for the list in the D-Terminal, with bank 1 tiles from b onwards.
	push bc
	call GetCallerName
	ld c, PHONE_NAME_CELLS
	call PlaceMenuLabel
	ld a, b
	pop bc
	push af
	call GetCallerClass
	pop bc
	push de
	ld de, PHONE_CLASS_X - PHONE_NAME_X
	add hl, de
	pop de
	ld c, PHONE_CLASS_CELLS
	jmp PlaceMenuLabel

GetCallerName:
; Return the name of contact c in de. Preserves hl and b.
	push hl
	push bc
	call GetNonTrainerCallerName
	jr z, .done
	farcall GetTrainerName
	ld de, wStringBuffer1
.done
	pop bc
	pop hl
	ret

GetCallerClass:
; Return the class of contact c in de. Preserves hl and b.
	push hl
	push bc
	call GetNonTrainerCallerName
	jr z, .find_class
	call GetTrainerClassName
	jr .done

.find_class
	ld a, [de]
	inc de
	cp '@'
	jr nz, .find_class
.done
	pop bc
	pop hl
	ret

GetNonTrainerCallerName:
; If contact c isn't a trainer, return z and its name in de.
; Otherwise, return nz, the trainer in bc, and its class in wNamedObjectIndex.
	ld a, c
	call GetCallerTrainerClass
	ld a, c
	and a
	jr z, .not_trainer
	ld [wNamedObjectIndex], a
	ret

.not_trainer
	ld c, b
	ld b, 0
	ld hl, NonTrainerCallerNames
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld d, [hl]
	ld e, a
	xor a
	ret

CheckCanDeletePhoneNumber:
	ld a, c
	call GetCallerTrainerClass
;	ld a, c
;	and a
;	ret nz
	ld a, b
	cp PHONECONTACT_MOM
	ret z
	cp PHONECONTACT_ELM
	ret z
	cp PHONECONTACT_LYRA
	ret z
	ld c, $1
	ret

GetCallerTrainerClass:
	push hl
	ld hl, PhoneContacts + PHONE_CONTACT_TRAINER_CLASS
	ld bc, PHONE_CONTACT_SIZE
	rst AddNTimes
	ld a, [hli]
	ld b, [hl]
	ld c, a
	pop hl
	ret

GetCallerLocation:
	ld a, [wCurCaller]
	call GetCallerTrainerClass
	ld d, c
	ld e, b
	push de
	ld a, [wCurCaller]
	ld hl, PhoneContacts + PHONE_CONTACT_MAP_GROUP
	ld bc, PHONE_CONTACT_SIZE
	rst AddNTimes
	ld a, [hli]
	ld c, [hl]
	ld b, a
	push bc
	call GetWorldMapLocation
	ld e, a
	farcall GetLandmarkName
	pop bc
	pop de
	ret

INCLUDE "data/phone/non_trainer_names.asm"

INCLUDE "data/phone/phone_contacts.asm"

INCLUDE "data/phone/special_calls.asm"
