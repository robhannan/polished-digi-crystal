_PrintDayOfWeek::
	push hl
	ld d, a
	call GetWeekdayString
	ld h, b
	ld l, c
	rst PlaceString
	pop hl
	ret

PlaceNarrowWeekday::
; Print the name of day d in the c cells at hl, with bank 1 tiles from b onwards.
	call GetWeekdayString
	jmp PlaceMenuLabel

CopyWeekdayString::
; Copy the name of day d to wStringBuffer3.
	call GetWeekdayString
	ld hl, wStringBuffer3
	jmp CopyName2

GetWeekdayString:
	push hl
	ld e, d
	ld d, 0
	ld hl, .Days
	add hl, de
	ld e, [hl]
	add hl, de
	ld d, h
	ld e, l
	pop hl
	ret

.Days:
	dr .Sunday
	dr .Monday
	dr .Tuesday
	dr .Wednesday
	dr .Thursday
	dr .Friday
	dr .Saturday

.Sunday:    db "Sunday@"
.Monday:    db "Monday@"
.Tuesday:   db "Tuesday@"
.Wednesday: db "Wednesday@"
.Thursday:  db "Thursday@"
.Friday:    db "Friday@"
.Saturday:  db "Saturday@"
