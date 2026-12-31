; Decide where text that uses `wrap` starts a new line.
;
; This reads ahead without printing anything, so a word never has to move. It
; is in the same bank as ReadHuffmanToken, which can then read ahead as well.

ResolveTextWrap::
; Set wNarrowTextWrapChar to what "<WRAP>" should print at coordinates de: a
; space, a line break, or zero for nothing at the start of a line.
; hl = text in [hTextSourceBank], with the bit reader in bc if it's compressed.
; Otherwise b = 0 and hl is still at the "<WRAP>".
	push hl
	push de
	push bc
	call .GetChar
	ld [wNarrowTextWrapChar], a
	; Let the decoder continue from the "<WRAP>".
	xor a
	ldh [hTextPendingChar], a
	ld a, '<WRAP>'
	ldh [hCompressedTextBuffer], a
	jmp PopBCDEHL

.GetChar:
	ld a, [wNarrowTextEnabled]
	and a
	jr z, .new_line
	farcall GetNarrowTextX
	and a
	ret z
	cpl
	add TEXTBOX_INNERW * TILE_WIDTH + 1
	jr nc, .new_line ; the line has already been cut off
	ld [wNarrowTextWrapRoom], a
	ld a, ' '
	call AddWrapWidth
	call nc, MeasureTextUntilBreak
	ld a, ' '
	ret nc
.new_line
	ld a, e
	sub LOW(wTilemap + (TEXTBOX_INNERY + 2) * SCREEN_WIDTH)
	ld a, d
	sbc HIGH(wTilemap + (TEXTBOX_INNERY + 2) * SCREEN_WIDTH)
	ld a, '<LINE>'
	ret c
	ld a, '<CONT>'
	ret

AddWrapWidth:
; Take the width of character a from the room that is left. Return carry if it
; doesn't fit.
	push bc
	farcall GetNarrowCharWidth
	ld b, a
	ld a, [wNarrowTextWrapRoom]
	sub b
	ld [wNarrowTextWrapRoom], a
	pop bc
	ret

MeasureTextUntilBreak:
; Return carry if the text at hl doesn't fit before its next possible break.
	push de
	call .Measure
	pop de
	ret

.Measure:
	ld a, b
	and a
	jr nz, .compressed
	inc hl ; skip "<WRAP>"
.string
	call .ReadByte
	cp '@'
	jr z, .command
	cp NUM_TEXT_COMMANDS
	jr c, .got_command
	cp '<CTXT>'
	jr z, .start_compressed
	call IsTextBreak
	ret z
	call AddWrapCharWidth
	ret c
	jr .string

.start_compressed
	ld a, ' '
	ldh [hCompressedTextBuffer], a
	xor a
	ldh [hTextPendingChar], a
	ld b, 1 ; the first bit triggers a refill
.compressed
	; the same as ReadHuffmanChar
	ldh a, [hTextPendingChar]
	and a
	jr z, .read_token
	ld e, a
	xor a
	ldh [hTextPendingChar], a
	ld a, e
	jr .got_char
.read_token
	call ReadHuffmanToken
.got_char
	ldh [hCompressedTextBuffer], a
	cp '@'
	jr z, .command
	call IsTextBreak
	ret z
	call AddWrapCharWidth
	ret c
	jr .compressed

.command
	call .ReadByte
	cp '@'
	ret z
	cp NUM_TEXT_COMMANDS
	jr c, .got_command
	dec hl
	jr .string

.got_command
	assert '<START>' == 0
	and a
	jr z, .string
	dec a
	assert '<RAM>' == 1
	jr z, .ram
	dec a
	assert '<WAIT>' == 2
	jr z, .command
	dec a
	assert '<ASM>' == 3
	ret z
	dec a
	assert '<NUM>' == 4
	jr z, .number
	dec a
	assert '<PAUSE>' == 5
	jr z, .command
	dec a
	assert '<SOUND>' == 6
	jr z, .sound
	cp '<PLURAL>' - '<SOUND>'
	jr z, .plural
	; "<DAY>" and "<FAR>" aren't supported
	and a
	ret

.sound
	inc hl
	jr .command

.ram
	call .ReadPointer
	push hl
	ld h, d
	ld l, e
	call AddWrapStringWidth
	pop hl
	ret c
	jr .command

.number
	call .ReadPointer
	call .ReadByte ; bytes and digits, like TextCommand_DECIMAL
	push hl
	ld b, a
	and $f
	ld c, a
	ld a, b
	and $f0
	swap a
	or PRINTNUM_LEFTALIGN
	ld b, a
	ld hl, wNarrowTextNumber
	call PrintNum
	ld [hl], '@'
	ld hl, wNarrowTextNumber
	call AddWrapStringWidth
	pop hl
	ret c
	jmp .command

.plural
	; Assume the longest ending instead of looking for the right one.
	ld a, [wItemQuantityChangeBuffer]
	dec a
	jmp z, .command
	push hl
	ld hl, .PluralEnding
	call AddWrapStringWidth
	pop hl
	ret c
	jmp .command

.PluralEnding:
	rawchar "es@"

.ReadPointer:
	call .ReadByte
	ld e, a
	call .ReadByte
	ld d, a
	ret

.ReadByte:
	ldh a, [hTextSourceBank]
	call GetFarByte
	inc hl
	ret

IsTextBreak:
; Return z if character a ends the text that has to fit.
	cp '<WRAP>'
	ret z
	cp '<DONE>'
	ret z
	cp '<PROMPT>'
	ret c
	cp '<TARGET>'
	jr nc, .not_break
	cp a
	ret
.not_break
	or a
	ret

AddWrapStringWidth:
; Add the string at hl, in RAM or this bank.
	ld a, [hli]
	cp '@'
	ret z
	call AddWrapCharWidth
	jr nc, AddWrapStringWidth
	ret

AddWrapCharWidth:
; Add everything that character a prints. Return carry if it doesn't fit.
	cp BATTLEEXTRA_GFX_START
	jmp nc, AddWrapWidth
	cp '¯'
	jr nz, .not_space
	ld a, ' '
	jmp AddWrapWidth

.not_space
	push hl
	push de
	push bc
	call .PrintsString
	jmp PopBCDEHL

.PrintsString:
	cp SPECIALS_START
	jr c, .ngram
	sub '<TARGET>'
	jr z, .target
	assert '<TARGET>' + 1 == '<USER>'
	dec a
	jr z, .user
	assert '<USER>' + 1 == '<ENEMY>'
	dec a
	jr z, .enemy
	and a
	ret

.ngram
	sub NGRAMS_START
	ccf
	ret nc ; not a printable character
	ld e, a
	ld d, 0
	ld hl, NgramStrings
	add hl, de
	ld e, [hl]
	add hl, de
	cp NGRAMS_VAR_START - NGRAMS_START
	jr c, AddWrapStringWidth
	ld a, [hli]
	ld h, [hl]
	ld l, a
	jr AddWrapStringWidth

.target
	ldh a, [hBattleTurn]
	xor 1
	jr .battler

.user
	ldh a, [hBattleTurn]
.battler
	and a
	ld hl, wBattleMonNickname
	jr z, AddWrapStringWidth
	ld hl, .Foe
	call AddWrapStringWidth
	ret c
	ld a, [wBattleType]
	cp BATTLETYPE_GHOST
	ld hl, .Ghost
	jr z, AddWrapStringWidth
	ld hl, wEnemyMonNickname
	jr AddWrapStringWidth

.enemy
	ld hl, wOTClassName
	call AddWrapStringWidth
	ret c
	ld a, [wLinkMode]
	and a
	ret nz
	ld a, ' '
	call AddWrapWidth
	ret c
	ldh a, [hTextSourceBank]
	push af
	farcall Battle_GetTrainerName
	pop af
	ldh [hTextSourceBank], a
	ld hl, wStringBuffer1
	jmp AddWrapStringWidth

.Foe:
	rawchar "Foe @"
.Ghost:
	rawchar "Ghost@"
