; DNA Digivolution fuses the selected party Digimon (the leader) with one or
; more others in the party. The leader becomes the result and the partners are
; used up. Partners are passed around as a mask of party slots (bit 0 = slot 0).

GetDNAFusion::
; Look up fusion number e (from 0) that wCurPartyMon can lead right now.
; Returns carry if there is one, with the partners' slot mask in d and the
; resulting species + form in bc.
	ld hl, DNAFusions
.entry
	ld a, [hli]
	and a
	jr z, .groups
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
	ld a, d
	call DNASlotMask
	ld d, a
	scf
	ret

; Groups fuse all at once, and any member can lead.
.groups
	ld hl, DNAGroupFusions
.group
	ld a, [hli]
	and a
	ret z
	ld b, a
	ld a, [hli]
	push de
	ld e, a
	ld d, 0
.member
	ld a, [wCurPartyMon]
	call .CheckSlot
	ld a, 1 << 7 ; the leader is one of them
	jr c, .got_member
	ld a, [wPartyCount]
	ld c, a
.find_member
	ld a, c
	and a
	jr z, .got_member ; not in the party
	dec c
	ld a, c
	call .CheckSlot
	jr nc, .find_member
	ld a, c
	call DNASlotMask
.got_member
	; A missing member voids the group.
	and a
	jr nz, .add_member
	ld b, -1
.add_member
	or d
	ld d, a
	inc hl
	inc hl
	dec e
	jr nz, .member

	ld a, d
	pop de
	inc b
	jr z, .next_group
	add a
	jr nc, .next_group
	inc e
	dec e
	jr z, .got_group
	dec e
.next_group
	inc hl
	inc hl
	jr .group

.got_group
	srl a
	ld d, a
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

DNASlotMask:
; Returns the mask of party slot a in a.
	push bc
	ld b, a
	inc b
	xor a
	scf
.loop
	rla
	dec b
	jr nz, .loop
	pop bc
	ret

NextDNAPartner:
; Take the last party slot out of the mask in d and return it in e, with carry.
; Returns no carry if the mask is empty. Preserves bc and hl.
	ld a, d
	and a
	ret z
	ld e, 8
.loop
	dec e
	add a
	jr nc, .loop
	ld a, e
	call DNASlotMask
	xor d
	ld d, a
	scf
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
	call NextDNAPartner
	ld a, e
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
	pop bc
	pop de
	push de
	push bc
	ld hl, .AskText
	ld a, d
	dec a
	and d
	jr z, .got_text
	ld hl, .AskSeveralText
.got_text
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
	call StoreDNAItems
	ld a, 3
	ret nc

	push de
	call PrepareDNAFusion
	farcall TryToEvolve
	pop de
	jr c, .canceled

	; The partners' slots close up, which can move the leader.
.remove_loop
	call NextDNAPartner
	jr nc, .removed
	push de
	ld a, [wCurPartyMon]
	push af
	ld a, e
	ld [wCurPartyMon], a
	farcall RemoveMonFromParty
	pop af
	pop de
	cp e
	adc -1 ; the leader moves up if it was not above the partner
	ld [wCurPartyMon], a
	jr .remove_loop

.removed
	ld a, [wCurPartyMon]
	inc a
	ld [wPartyMenuCursor], a
	jr .done

.canceled
	push de
	farcall CancelEvolution
	pop de
	call TakeBackDNAItems
.done
	call RestartMapMusic
	xor a
	ret

.AskText:
	text_farend _DNADigivolveText
.AskSeveralText:
	text_farend _DNADigivolveSeveralText

StoreDNAItems:
; Put the items of the partners in d into the bag. Preserves bc and de.
; If one can't go there, say why, take the others back, and return no carry.
	push bc
	push de
	ld b, 0 ; the partners whose item is in the bag
.loop
	call NextDNAPartner
	jr nc, .stored
	call GetDNAPartnerItem
	jr z, .loop
	call ItemIsMail_a
	jr c, .mail
	push de
	push bc
	ld a, 1
	ld [wItemQuantityChangeBuffer], a
	ld hl, wNumItems
	call ReceiveItem
	pop bc
	pop de
	ld hl, .BagFullText
	jr nc, .refuse
	ld a, e
	call DNASlotMask
	or b
	ld b, a
	jr .loop

.stored
	pop de
	pop bc
	scf
	ret

.mail
	push bc
	ld a, e
	ld hl, wPartyMonNicknames
	call GetNickname
	call CopyName1
	pop bc
	ld hl, .MailText
.refuse
	push hl
	ld d, b
	call TakeBackDNAItems
	pop hl
	call MenuTextboxBackup
	pop de
	pop bc
	and a
	ret

.MailText:
	text_farend _DNARemoveMailText
.BagFullText:
	text_farend _ItemStorageFullText

TakeBackDNAItems:
; Take the items of the partners in d out of the bag again.
	call NextDNAPartner
	ret nc
	call GetDNAPartnerItem
	jr z, TakeBackDNAItems
	push de
	ld a, 1
	ld [wItemQuantityChangeBuffer], a
	ld a, -1
	ld [wCurItemQuantity], a
	ld hl, wNumItems
	call TossItem
	pop de
	jr TakeBackDNAItems

GetDNAPartnerItem:
; Load the item of the Digimon in party slot e into a and wCurItem.
; Returns z if there is none.
	ld a, e
	ld hl, wPartyMon1Item
	call GetPartyLocation
	ld a, [hl]
	ld [wCurItem], a
	and a
	ret

PrepareDNAFusion:
; Load the leader into wTempMon, combined with the partners in the slot mask d,
; and set it up to evolve into the species + form in bc. The party itself does
; not change until TryToEvolve succeeds.
	push bc
	push de
	; List the partners for the animation.
	ld hl, wEvolutionPartnerSlots
	ld c, 0
.list_loop
	call NextDNAPartner
	jr nc, .listed
	ld a, e
	ld [hli], a
	inc c
	jr .list_loop
.listed
	ld a, c
	ld [wEvolutionPartnerCount], a
	xor a
	ld [wMonType], a
	ld [wForceEvolution], a
	farcall CopyPkmnToTempMon
	pop de

.partner_loop
	call NextDNAPartner
	jr nc, .got_stats

	; Use the best of them for each IV.
	push de
	ld a, e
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

	; Use the highest level, with its experience.
	ld a, e
	ld hl, wPartyMon1Level
	call GetPartyLocation
	ld a, [wTempMonLevel]
	cp [hl]
	jr nc, .partner_loop
	ld a, [hl]
	ld [wTempMonLevel], a
	ld a, e
	ld hl, wPartyMon1Exp
	call GetPartyLocation
	push de
	ld de, wTempMonExp
	ld bc, 3
	rst CopyBytes
	pop de
	jr .partner_loop

.got_stats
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

	; The text before the animation has the leader in wStringBuffer2 and the
	; partner in wStringBuffer1.
	ld a, [wCurPartyMon]
	ld hl, wPartyMonNicknames
	call GetNickname
	call CopyName1
	ld a, [wEvolutionPartnerSlots]
	ld hl, wPartyMonNicknames
	jmp GetNickname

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
