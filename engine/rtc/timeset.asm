InitClock:
; Ask the player to set the time.
	ldh a, [hInMenu]
	push af
	ld a, $1
	ldh [hInMenu], a

	xor a
	ld [wSpriteUpdatesEnabled], a
	ld a, $10
	ld [wMusicFade], a
	xor a ; MUSIC_NONE
	ld [wMusicFadeIDLo], a
	ld [wMusicFadeIDHi], a
	ld c, 31
	call FadeToBlack
	call ClearTileMap
	call ClearSprites
	ld a, CGB_PLAIN
	call GetCGBLayout
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	call LoadStandardFont
	call BlackOutScreen
	call ApplyTilemapInVBlank
	call SetDefaultBGPAndOBP
	ld c, 10
	call DelayFrames
if !DEF(DEBUG)
	ld hl, Text_WokeUpOak
	call PrintText
endc
	ld hl, wTimeSetBuffer
	ld bc, 50
	xor a
	rst ByteFill
	ld a, $a
	ld [wInitHourBuffer], a

.loop
	ld hl, Text_WhatTimeIsIt
	call PrintText
	hlcoord 0, 7
	lb bc, 2, 18
	call Textbox
	hlcoord 10, 7
	ld [hl], '▲'
	hlcoord 10, 10
	ld [hl], '▼'
	call DisplayHourOClock
	call CopyTilemapAtOnce
	ld c, 10
	call DelayFrames
.SetHourLoop:
	call JoyTextDelay
	call SetHour
	jr nc, .SetHourLoop

	call BlackOutScreen

	ld hl, Text_HowManyMinutes
	call PrintText
	hlcoord 11, 7
	lb bc, 2, 7
	call Textbox
	hlcoord 15, 7
	ld [hl], '▲'
	hlcoord 15, 10
	ld [hl], '▼'
	call DisplayMinutesWithMinString
	call CopyTilemapAtOnce
	ld c, 10
	call DelayFrames
.SetMinutesLoop:
	call JoyTextDelay
	call SetMinutes
	jr nc, .SetMinutesLoop

	call BlackOutScreen

	ld hl, Text_WhoaHoursMins
	call PrintText
	call YesNoBox
	jr nc, .done
	call BlackOutScreen
	jr .loop

.done:
	call SetTimeOfDay
	ld hl, OakText_ResponseToSetTime
	call PrintText
	call WaitPressAorB_BlinkCursor
	pop af
	ldh [hInMenu], a
	ret

SetHour:
	ldh a, [hJoyPressed]
	and PAD_A
	jr nz, .Confirm

	ld hl, hJoyLast
	ld a, [hl]
	and PAD_UP
	jr nz, .up
	ld a, [hl]
	and PAD_DOWN
	jr nz, .down
	call DelayFrame
	and a
	ret

.down
	ld hl, wInitHourBuffer
	ld a, [hl]
	and a
	jr nz, .DecreaseThroughMidnight
	ld a, 23 + 1
.DecreaseThroughMidnight:
	dec a
	ld [hl], a
	jr .okay

.up
	ld hl, wInitHourBuffer
	ld a, [hl]
	cp 23
	jr c, .AdvanceThroughMidnight
	ld a, -1
.AdvanceThroughMidnight:
	inc a
	ld [hl], a

.okay
	call DisplayHourOClock
	call ApplyTilemapInVBlank
	and a
	ret

.Confirm:
	scf
	ret

DisplayHourOClock:
	ld a, [wInitHourBuffer]
	ld [wStringBuffer2 + 1], a
	ld c, a
	hlcoord 4, 9
	; Don't change the tiles of the last hour while they are on screen.
	and 1
	ld b, CLOCK_LABEL_TILE
	jr z, .got_tile
	ld b, CLOCK_LABEL_TILE + 8
.got_tile
	call PrintNarrowHour
	inc hl
	ld de, String_oclock
	ld c, 4
	jmp PlaceMenuLabel

SetMinutes:
	ldh a, [hJoyPressed]
	and PAD_A
	jr nz, .a_button
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_UP
	jr nz, .d_up
	ld a, [hl]
	and PAD_DOWN
	jr nz, .d_down
	call DelayFrame
	and a
	ret

.d_down
	ld hl, wInitMinuteBuffer
	ld a, [hl]
	and a
	jr nz, .decrease
	ld a, 59 + 1
.decrease
	dec a
	ld [hl], a
	jr .finish_dpad

.d_up
	ld hl, wInitMinuteBuffer
	ld a, [hl]
	cp 59
	jr c, .increase
	ld a, -1
.increase
	inc a
	ld [hl], a
.finish_dpad
	call DisplayMinutesWithMinString
	call ApplyTilemapInVBlank
	and a
	ret
.a_button
	scf
	ret

DisplayMinutesWithMinString:
	ld de, wInitMinuteBuffer
	ld a, [de]
	ld [wStringBuffer2 + 2], a
	hlcoord 13, 9
	lb bc, 1, 2
	call PrintNum
	inc hl
	ld de, String_min
	lb bc, CLOCK_LABEL_TILE, 2
	jmp PlaceMenuLabel

PrintTwoDigitNumberRightAlign:
	push hl
	ld a, ' '
	ld [hli], a
	ld [hl], a
	pop hl
	lb bc, PRINTNUM_LEFTALIGN | 1, 2
	jmp PrintNum

Text_WokeUpOak:
	; Zzz… Hm? Wha…? You woke me up! Will you check the clock for me?
	text_farend _OakTimeWokeUpText
Text_WhatTimeIsIt:
	; What time is it?
	text_farend _OakTimeWhatTimeIsItText
String_oclock:
	db "o'clock@"

Text_HowManyMinutes:
	; How many minutes?
	text_farend _OakTimeHowManyMinutesText
String_min:
	db "min.@"

Text_WhoaHoursMins:
	; Whoa!@ @
	text_far _OakTimeWhoaText
	text_asm
	call GetInitTimeString
	bccoord 1, 16
	ld hl, .QuestionMark
	ret

.QuestionMark:
	text_ram wStringBuffer3
	; ?
	text_farend _OakTimeQuestionMarkText
OakText_ResponseToSetTime:
	text_asm
	call GetInitTimeString
	bccoord 1, 14
	ld a, [wInitHourBuffer]
	cp MORN_HOUR
	jr c, .nite
	cp DAY_HOUR
	jr c, .morn
	cp EVE_HOUR
	jr c, .day
	cp NITE_HOUR
	jr c, .eve
.nite:
	ld hl, .sodark
	ret
.morn:
	ld hl, .overslept
	ret
.day:
	ld hl, .yikes
	ret
.eve:
	ld hl, .napped
	ret

.overslept
	text_ram wStringBuffer3
	; ! I overslept!
	text_farend _OakTimeOversleptText
.yikes
	text_ram wStringBuffer3
	; ! Yikes! I over- slept!
	text_farend _OakTimeYikesText
.napped
	text_ram wStringBuffer3
	text_farend ProfElmNappedText
.sodark
	text_ram wStringBuffer3
	; ! No wonder it's so dark!
	text_farend _OakTimeSoDarkText
Special_SetDayOfWeek:
	ldh a, [hInMenu]
	push af
	xor a
	ld [wTempDayOfWeek], a
	inc a
	ldh [hInMenu], a
.loop
	hlcoord 0, 12
	lb bc, 4, 18
	call Textbox
	call LoadStandardMenuHeader
	ld hl, .WhatDayIsItText
	call PrintText
	hlcoord 9, 3
	lb bc, 2, 9
	call Textbox
	hlcoord 14, 3
	ld [hl], '▲'
	hlcoord 14, 6
	ld [hl], '▼'
	call .PlaceWeekdayString
	call ApplyTilemap
	ld c, 10
	call DelayFrames
.loop2
	call JoyTextDelay
	call .GetJoypadAction
	jr nc, .loop2
	call ExitMenu
	call UpdateSprites
	ld hl, .ConfirmWeekdayText
	call PrintText
	call YesNoBox
	jr c, .loop
	ld a, [wTempDayOfWeek]
	ld [wStringBuffer2], a
	call SetDayOfWeek
	call LoadStandardFont
	pop af
	ldh [hInMenu], a
	ret

.GetJoypadAction:
	ldh a, [hJoyPressed]
	and PAD_A
	jr z, .not_A
	scf
	ret

.not_A
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_UP
	jr nz, .d_up
	ld a, [hl]
	and PAD_DOWN
	jr nz, .d_down
	call DelayFrame
	and a
	ret

.d_down
	ld hl, wTempDayOfWeek
	ld a, [hl]
	and a
	jr nz, .decrease
	ld a, 6 + 1

.decrease
	dec a
	ld [hl], a
	jr .finish_dpad

.d_up
	ld hl, wTempDayOfWeek
	ld a, [hl]
	cp 6
	jr c, .increase
	ld a, -1

.increase
	inc a
	ld [hl], a

.finish_dpad
	call .PlaceWeekdayString
	call ApplyTilemapInVBlank
	and a
	ret

.PlaceWeekdayString:
	ld a, [wTempDayOfWeek]
	ld d, a
	farcall CopyWeekdayString
	hlcoord 11, 5
	ld de, wStringBuffer3
	; Don't change the tiles of the last one while they are on screen.
	lb bc, NARROW_MAP_TILE, 7
	ld a, [hl]
	cp b
	jr nz, .got_tile
	ld b, NARROW_MAP_TILE + 7
.got_tile
	farjp PlaceCenteredLabel

.WhatDayIsItText:
	; What day is it?
	text_farend _OakTimeWhatDayIsItText
.ConfirmWeekdayText:
	text_ram wStringBuffer3
	; , is it?
	text_farend _OakTimeIsItText
Special_InitialSetDSTFlag:
	ld a, [wDST]
	set 7, a
	ld [wDST], a
	ld hl, .Text
	jmp PrintTextNoBox

.Text:
	text_asm
	call GetCurrentTimeString
	ld hl, .DSTIsThatOK
	ret

.DSTIsThatOK:
	text_ram wStringBuffer3
	; DST, is that OK?
	text_farend Text_DSTIsThatOK
Special_InitialClearDSTFlag:
	ld a, [wDST]
	res 7, a
	ld [wDST], a
	ld hl, .Text
	jmp PrintTextNoBox

.Text:
	text_asm
	call GetCurrentTimeString
	ld hl, .IsThatOK
	ret

.IsThatOK:
	text_ram wStringBuffer3
	; , is that OK?
	text_farend _TimeAskOkayText

GetInitTimeString:
; Put the time in wInitHourBuffer and wInitMinuteBuffer in wStringBuffer3.
	ld hl, PrintHourColonMinute
	call GetTimeString
	ld a, '@'
	ld [bc], a
	ret

GetCurrentTimeString:
; Put the current time in wStringBuffer3. Return the start of the text box in bc.
	call UpdateTime
	ldh a, [hHours]
	ld b, a
	ldh a, [hMinutes]
	ld c, a
	ld hl, PrintHoursMins
	call GetTimeString
	ld a, [wOptions2]
	bit CLOCK_FORMAT, a
	ld hl, wStringBuffer3 + STRLEN("00:00")
	jr nz, .got_length
	ld hl, wStringBuffer3 + STRLEN("00:00 AM")
.got_length
	ld [hl], '@'
	bccoord 1, 14
	ret

GetTimeString:
; Have hl write to wStringBuffer3 instead of the screen, without a text delay.
	ld a, [wTextboxFlags]
	push af
	xor a
	ld [wTextboxFlags], a
	push hl
	push bc
	ld hl, wStringBuffer3
	ld bc, STRING_BUFFER_LENGTH
	ld a, ' '
	rst ByteFill
	pop bc
	pop hl
	ld de, wStringBuffer3
	call _hl_
	pop af
	ld [wTextboxFlags], a
	ret

PrintHour:
	ld l, e
	ld h, d
	push bc
	call GetTimeOfDayString
	rst PlaceString
	ld l, c
	ld h, b
	inc hl
	pop bc
	call AdjustHourForAMorPM
	ld [wTextDecimalByte], a
	ld de, wTextDecimalByte
	jmp PrintTwoDigitNumberRightAlign

PrintNarrowHour::
; Print the time of day in four cells at hl, with bank 1 tiles from b onwards, and
; then hour c. Advances b, and leaves hl after the number.
	push bc
	call GetTimeOfDayString
	ld c, 4
	call PlaceMenuLabel
	ld d, b
	pop bc
	ld b, d
	push bc
	ld de, 5
	add hl, de
	call AdjustHourForAMorPM
	ld [wTextDecimalByte], a
	ld de, wTextDecimalByte
	lb bc, 1, 2
	call PrintNum
	pop bc
	ret

PrintHourColonMinute:
	ld a, [wInitHourBuffer]
	ld c, a
	call PrintHour
	ld a, ':'
	ld [hli], a
	ld de, wInitMinuteBuffer
	lb bc, PRINTNUM_LEADINGZEROS | 1, 2
	call PrintNum
	ld b, h
	ld c, l
	ret

GetTimeOfDayString:
	ld a, c
	cp MORN_HOUR
	ld de, NITE_String
	ret c
	cp DAY_HOUR
	ld de, MORN_String
	ret c
	cp EVE_HOUR
	ld de, DAY_String
	ret c
	cp NITE_HOUR
	ld de, EVE_String
	ret c
	ld de, NITE_String
	ret

TimeOfDayStrings:
	table_width 1
	dr MORN_String
	dr DAY_String
	dr NITE_String
	dr EVE_String
	assert_table_length NUM_DAYTIMES

NITE_String: db "Night@"
MORN_String: db "Morning@"
DAY_String:  db "Day@"
EVE_String:  db "Evening@"

PlaceCaughtTimeOfDayString::
	and CAUGHT_TIME_MASK
	ld de, EVE_String
	jr z, .print
	rlca
	rlca
	rlca
	cp DAY + 1
	ld de, MORN_String
	jr c, .print
	ld de, DAY_String
	jr z, .print
	ld de, NITE_String
.print
	rst PlaceString
	ret

AdjustHourForAMorPM:
; Convert the hour stored in c (0-23) to a 1-12 value
	ld a, [wOptions2]
	bit CLOCK_FORMAT, a
	ld a, c
	ret nz
	or a
	jr z, .midnight
	cp 12
	ret c
	ret z
	sub 12
	ret

.midnight
	ld a, 12
	ret

PrintHoursMins:
; Hours in b, minutes in c
	ld a, [wOptions2]
	bit CLOCK_FORMAT, a
	ld a, b
	jr nz, .h24
	cp 12
	push af
	jr c, .AM
	jr z, .PM
	sub 12
	jr .PM
.AM:
	or a
	jr nz, .PM
	ld a, 12
.PM:
	ld b, a
.h24:
; Crazy stuff happening with the stack
	push bc
	ld hl, sp + 1
	push de
	push hl
	pop de
	pop hl
	ld [hl], ' '
	lb bc, 1, 2
	call PrintNum
	ld a, ':'
	ld [hli], a
	ld d, h
	ld e, l
	ld hl, sp + 0
	push de
	push hl
	pop de
	pop hl
	lb bc, PRINTNUM_LEADINGZEROS | 1, 2
	call PrintNum
	pop bc
	ld a, [wOptions2]
	bit CLOCK_FORMAT, a
	ret nz
	ld de, .String_AM
	pop af
	jr c, .place_am_pm
	ld de, .String_PM
.place_am_pm
	inc hl
	rst PlaceString
	ret

.String_AM: db "AM@"
.String_PM: db "PM@"
