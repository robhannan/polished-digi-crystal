_StdBattleTextbox:
; Additional battle-specific text handling
	push hl
	push de
	push bc

.loop
	; Delay for 60 - wTimeSinceText frames, in case text was recently displayed.
	ld a, [wTimeSinceText]
	cp 60
	jr nc, .allow_advance
	call DelayFrame
	call JoyCheckTextAdvance
	jr z, .loop

.allow_advance
	; Special-case enemy linebreaks
	ld b, h
	ld c, l
	ld hl, wTextboxFlags
	res NEWLINE_ENEMY_F, [hl]
	ld hl, .EnemyLinebreakTable
	ld de, 2
	call IsInWordArray
	jr nc, .done

	; See if the name is long enough.
	ld b, 12 ; the space between the names, and any punctuation after them
	ld hl, wOTClassName
	farcall GetNarrowTextWidth

	push bc
	farcall Battle_GetTrainerName
	ld h, d
	ld l, e
	pop bc
	farcall GetNarrowTextWidth
	ld a, b
	cp TEXTBOX_INNERW * TILE_WIDTH + 1
	jr c, .done
	ld hl, wTextboxFlags
	set NEWLINE_ENEMY_F, [hl]
.done
	pop bc
	pop de
	pop hl
	jmp BattleTextbox

.EnemyLinebreakTable:
	dw TiedAgainstText
	dw LostAgainstText
	dw BattleText_WentBackToEnemy
	dw EnemyAffectionEvasionText
	dw -1
