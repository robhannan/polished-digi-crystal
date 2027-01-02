INCLUDE "data/moves/signature_moves.asm"

; These are like GetMoveName, but use the name that the move [wNamedObjectIndex]
; has for a certain Digimon. They return de = wStringBuffer1, and preserve bc and hl.

GetOpponentMoveName::
; The opponent of the battler whose turn it is
	call StackCallOpponentTurn
GetUserMoveName::
; The battler whose turn it is
	push hl
	push bc
	call GetUserSpeciesAndForm
	jr GetSpeciesMoveName

GetTempMonMoveName::
; The Digimon in wTempMon, which the summary and move screens show
	push hl
	push bc
	ld a, [wTempMonSpecies]
	ld c, a
	ld a, [wTempMonForm]
	ld b, a
	jr GetSpeciesMoveName

GetMonMoveName::
; Species c with form b
	push hl
	push bc
	jr GetSpeciesMoveName

GetPartyMoveName::
; The party member wCurPartyMon
	push hl
	push bc
	ld a, MON_SPECIES
	call GetPartyParamLocationAndValue
	ld c, a
	ld a, MON_FORM
	call GetPartyParamLocationAndValue
	ld b, a
	; fallthrough

GetSpeciesMoveName:
	call GetMoveName
	ld a, [wNamedObjectIndex]
	call FindSignatureMove
	ld de, wStringBuffer1
	jr nc, .done
	push de
	inc hl ; skip the animation
	inc hl
.loop
	ld a, [hli]
	ld [de], a
	inc de
	cp '@'
	jr nz, .loop
	pop de
.done
	pop bc
	pop hl
	ret

GetUserSignatureAnim::
; If the user has a signature version of move [wFXAnimIDLo], return its animation
; in de, and carry.
	call GetUserSpeciesAndForm
	ld a, [wFXAnimIDLo]
	call FindSignatureMove
	ret nc
	ld a, [hli]
	ld d, [hl]
	ld e, a
	ret

GetUserSpeciesAndForm:
	ld hl, wBattleMonSpecies
	call GetUserMonAttr
	ld c, [hl]
	ld hl, wBattleMonForm
	call GetUserMonAttr
	ld b, [hl]
	ret

FindSignatureMove:
; input: a = move, c = species, b = form
; output: if there is a signature version, hl = its animation and name, and carry
	ld d, a
	ld a, b
	and SPECIESFORM_MASK
	ld b, a
	ld hl, SignatureMoves
.loop
	ld a, [hli]
	and a
	ret z
	ld e, a ; size of the entry
	ld a, [hl]
	cp d
	jr nz, .next
	push hl
	push de
	inc hl
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	call CompareSpeciesWithDE
	pop de
	jr z, .found
	pop hl
.next
	ld a, e
	add l
	ld l, a
	adc h
	sub l
	ld h, a
	jr .loop

.found
	pop de ; the start of the entry
	scf
	ret

SetUserMoveCategory::
; Oblivion uses the higher of Attack and Sp.Atk. Call this after loading the user's move struct.
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	cp OBLIVION
	ret nz
	assert wBattleMonSpAtk - wBattleMonAttack == MON_SAT - MON_ATK
	assert wEnemyMonSpAtk - wEnemyMonAttack == MON_SAT - MON_ATK
	ld hl, wBattleMonAttack
	call GetUserMonAttr
	call GetHigherStatCategory
	ld b, a
	ld a, BATTLE_VARS_MOVE_CATEGORY
	call GetBattleVarAddr
	ld [hl], b
	ret

SetEnemyMoveCategory::
; The same for the enemy's move struct, no matter whose turn it is
	ld a, [wEnemyMoveStruct + MOVE_ANIM]
	cp OBLIVION
	ret nz
	ld hl, wEnemyMonAttack
	call GetHigherStatCategory
	ld [wEnemyMoveStruct + MOVE_CATEGORY], a
	ret

GetTempMonMoveCategory::
; Return the category of [wCurMove] in a, for the Digimon in wTempMon.
	ld a, [wCurMove]
	cp OBLIVION
	jmp nz, GetCurMoveFixedCategory
	ld hl, wTempMonAttack
	; fallthrough

GetHigherStatCategory:
; hl = Attack in a battle or party struct
; Return PHYSICAL in a if it is higher than Sp.Atk, or else SPECIAL. This ignores
; stat stages, so that the move has the category that the menus show.
	ld a, [hli]
	ld d, a
	ld a, [hli]
	ld e, a
	assert MON_SAT - MON_ATK == 6
	ld bc, 4
	add hl, bc
	ld a, [hli]
	cp d
	jr c, .physical
	jr nz, .special
	ld a, [hl]
	cp e
	jr c, .physical
.special
	ld a, SPECIAL
	ret
.physical
	assert PHYSICAL == 0
	xor a
	ret
