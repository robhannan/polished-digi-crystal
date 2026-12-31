; DNA Digivolution fuses the selected party Digimon (the leader) with another
; one in the party. The leader becomes the result and the partner is used up.

GetDNAFusion::
; Look up fusion number e (from 0) that wCurPartyMon can lead right now.
; Returns carry if there is one, with the partner's party slot in d and the
; resulting species + form in bc.
	ld hl, DNAFusions
.entry
	ld a, [hli]
	and a
	ret z
	ld b, a
	ld a, [wCurPartyMon]
	call .CheckSlot
	inc hl
	inc hl
	jr nc, .next_entry

	ld a, [wPartyCount]
	ld c, a
	ld d, 0
.partner
	ld a, [wCurPartyMon]
	cp d
	jr z, .next_partner
	ld a, d
	call .CheckSlot
	jr nc, .next_partner
	ld a, e
	and a
	jr z, .found
	dec e
.next_partner
	inc d
	dec c
	jr nz, .partner

.next_entry
	inc hl
	inc hl
	inc hl
	inc hl
	jr .entry

.found
	inc hl
	inc hl
	ld a, [hli]
	ld c, a
	ld b, [hl]
	scf
	ret

.CheckSlot:
; Returns carry if the Digimon in party slot a is the species at hl, is at
; least level b, and is neither fainted nor an Egg. Preserves bc, de and hl.
	push hl
	push de
	push bc
	ld d, h
	ld e, l
	ld hl, wPartyMon1Species
	call GetPartyLocation
	ld a, [de]
	cp [hl]
	jr nz, .no
	inc de
	ld a, b
	ld bc, MON_FORM - MON_SPECIES
	add hl, bc
	ld b, a
	ld a, [de]
	xor [hl]
	and EXTSPECIES_MASK | IS_EGG_MASK
	jr nz, .no
	ld a, b
	ld bc, MON_LEVEL - MON_FORM
	add hl, bc
	cp [hl]
	jr z, .level_ok
	jr nc, .no
.level_ok
	ld bc, MON_HP - MON_LEVEL
	add hl, bc
	ld a, [hli]
	or [hl]
	jr z, .no
	scf
	jr .done
.no
	and a
.done
	pop bc
	pop de
	pop hl
	ret

INCLUDE "data/pokemon/dna_fusions.asm"

DNADigivolve::
; Offer each fusion that wCurPartyMon can lead, until the player accepts one.
; Returns what to do next in a (see StartMenu_Pokemon).
	ld e, 0
.ask
	push de
	call GetDNAFusion
	jr c, .got_fusion
	pop de
	ld a, 3
	ret

.got_fusion
	push de
	push bc
	ld a, d
	ld hl, wPartyMonNicknames
	call GetNickname
	call CopyName1
	pop bc
	push bc
	ld hl, wNamedObjectIndex
	ld a, c
	ld [hli], a
	ld [hl], b
	call GetPokemonName
	ld hl, .AskText
	call MenuTextbox
	call YesNoBox
	call ExitMenu
	pop bc
	pop de
	jr nc, .accepted
	pop de
	inc e
	jr .ask

.accepted
	pop hl
	; The partner's item goes to the bag, so make sure that it fits.
	ld a, d
	ld hl, wPartyMon1Item
	call GetPartyLocation
	ld a, [hl]
	ld [wCurItem], a
	and a
	jr z, .fuse
	call ItemIsMail_a
	ld hl, .MailText
	jr c, .refuse
	push de
	push bc
	ld a, 1
	ld [wItemQuantityChangeBuffer], a
	ld hl, wNumItems
	call ReceiveItem
	pop bc
	pop de
	jr c, .fuse
	ld hl, .BagFullText
.refuse
	call MenuTextboxBackup
	ld a, 3
	ret

.fuse
	push de
	call PrepareDNAFusion
	farcall TryToEvolve
	pop de
	jr c, .canceled

	; The partner's slot closes up, which can move the leader.
	ld a, [wCurPartyMon]
	push af
	ld a, d
	ld [wCurPartyMon], a
	push de
	farcall RemoveMonFromParty
	pop de
	pop af
	cp d
	jr c, .got_slot
	dec a
.got_slot
	ld [wCurPartyMon], a
	inc a
	ld [wPartyMenuCursor], a
	jr .done

.canceled
	farcall CancelEvolution
	ld a, [wCurItem]
	and a
	jr z, .done
	ld a, 1
	ld [wItemQuantityChangeBuffer], a
	ld a, -1
	ld [wCurItemQuantity], a
	ld hl, wNumItems
	call TossItem
.done
	call RestartMapMusic
	xor a
	ret

.AskText:
	text_farend _DNADigivolveText
.MailText:
	text_farend _DNARemoveMailText
.BagFullText:
	text_farend _ItemStorageFullText

PrepareDNAFusion:
; Load the leader into wTempMon, combined with the partner in party slot d,
; and set it up to evolve into the species + form in bc. The party itself does
; not change until TryToEvolve succeeds.
	push bc
	push de
	xor a
	ld [wMonType], a
	ld [wForceEvolution], a
	farcall CopyPkmnToTempMon
	pop de

	; Use the better of the two for each IV.
	push de
	ld a, d
	ld hl, wPartyMon1DVs
	call GetPartyLocation
	ld de, wTempMonDVs
	ld b, NUM_STATS / 2
.dv_loop
	ld a, [hli]
	push hl
	ld h, a
	ld a, [de]
	ld l, a
	ld c, $f0
	call .BetterDV
	push af
	ld c, $0f
	call .BetterDV
	ld c, a
	pop af
	or c
	ld [de], a
	inc de
	pop hl
	dec b
	jr nz, .dv_loop
	pop de

	; Use the higher level, with its experience.
	ld a, d
	ld hl, wPartyMon1Level
	call GetPartyLocation
	ld a, [wTempMonLevel]
	cp [hl]
	jr nc, .got_level
	ld a, [hl]
	ld [wTempMonLevel], a
	ld a, d
	ld hl, wPartyMon1Exp
	call GetPartyLocation
	ld de, wTempMonExp
	ld bc, 3
	rst CopyBytes
.got_level
	ld a, [wTempMonLevel]
	ld [wCurPartyLevel], a

	pop bc
	ld hl, wTempMonSpecies
	ld a, [hl]
	ld [wEvolutionOldSpecies], a
	ld a, c
	ld [wEvolutionNewSpecies], a
	ld [hl], a

	ld hl, wTempMonForm
	ld a, [hl]
	ld [wEvolutionOldForm], a
	ld c, a
	ld a, b
	and FORM_MASK
	ld a, GENDER_MASK
	jr nz, .got_form_mask
	ld a, GENDER_MASK | FORM_MASK
.got_form_mask
	and c
	or b
	ld [wEvolutionNewForm], a
	ld [hl], a

	; The result can grow at a different rate, so its experience may need to
	; change to keep the level.
	farcall CalcLevel
	ld a, [wCurPartyLevel]
	cp d
	jr z, .exp_ok
	ld d, a
	farcall CalcExpAtLevel
	ld hl, hProduct + 1
	ld de, wTempMonExp
	ld bc, 3
	rst CopyBytes
.exp_ok

	; Back to the leader for the animation.
	ld hl, wEvolutionOldSpecies
	ld a, [hli]
	ld [wTempMonSpecies], a
	ld [wCurSpecies], a
	ld a, [hl]
	ld [wTempMonForm], a
	and SPECIESFORM_MASK
	ld [wCurForm], a
	call GetBaseData

	ld a, [wCurPartyMon]
	ld hl, wPartyMonNicknames
	call GetNickname
	jmp CopyName1

.BetterDV:
; Returns the higher of h & c and l & c in a.
	ld a, h
	and c
	push hl
	ld h, a
	ld a, l
	and c
	cp h
	jr nc, .got_dv
	ld a, h
.got_dv
	pop hl
	ret
