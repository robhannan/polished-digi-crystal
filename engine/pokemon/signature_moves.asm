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
