EvolutionAnimation:
	push hl
	push de
	push bc
	ld a, [wCurSpecies]
	push af
	ld a, [wCurForm]
	push af
	ldh a, [rOBP0]
	push af
	call .EvolutionAnimation
	pop af
	ldh [rOBP0], a
	pop af
	ld [wCurForm], a
	pop af
	ld [wCurSpecies], a
	pop bc
	pop de
	pop hl

	ld a, [wEvolutionCanceled]
	and a
	ret z

	scf
	ret

.EvolutionAnimation:
	ld a, %11100100
	ldh [rOBP0], a

	ld e, MUSIC_NONE
	call PlayMusic

	call ClearSpriteAnims

	ld de, EvoBubbleGFX
	ld hl, vTiles0
	lb bc, BANK(EvoBubbleGFX), 8
	call Request2bpp

	ld hl, EvoSpotlightGFX
	ld de, vTiles2 tile $62
	lb bc, BANK(EvoSpotlightGFX), 12
	call DecompressRequest2bpp

	hlcoord 0, 0
	lb bc, 12, 20
	ld a, '<BLACK>'
	call FillBoxWithByte
	hlcoord 7, 0
	lb bc, 9, 7
	ld a, ' '
	ldcoord_a 6, 6
	ldcoord_a 14, 6
	ldcoord_a 6, 7
	ldcoord_a 14, 7
	call FillBoxWithByte
	ld a, $62
	ldcoord_a 6, 2
	ldcoord_a 14, 2
	ldcoord_a 5, 6
	ldcoord_a 15, 6
	inc a ; $63
	ldcoord_a 6, 3
	ldcoord_a 14, 3
	ldcoord_a 5, 7
	ldcoord_a 15, 7
	inc a ; $64
	ldcoord_a 7, 0
	ldcoord_a 13, 0
	ldcoord_a 6, 4
	ldcoord_a 14, 4
	inc a ; $65
	ldcoord_a 7, 1
	ldcoord_a 13, 1
	ldcoord_a 6, 5
	ldcoord_a 14, 5
	inc a ; $66
	ldcoord_a 5, 8
	ldcoord_a 15, 8
	inc a ; $67
	ldcoord_a 6, 8
	ldcoord_a 14, 8
	inc a ; $68
	ldcoord_a 5, 9
	ldcoord_a 15, 9
	inc a ; $69
	ldcoord_a 6, 9
	ldcoord_a 14, 9
	inc a ; $6a
	ldcoord_a 7, 9
	ldcoord_a 13, 9
	inc a ; $6b
	ldcoord_a 8, 9
	ldcoord_a 12, 9
	inc a ; $6c
	ldcoord_a 9, 9
	ldcoord_a 11, 9
	inc a ; $6d
	ldcoord_a 10, 9

	; Names in the party are in bank 1, but the spotlight isn't.
	hlcoord 0, 0, wAttrmap
	ld bc, SCREEN_WIDTH * TEXTBOX_Y
.bank_loop
	res B_BG_BANK1, [hl]
	inc hl
	dec bc
	ld a, b
	or c
	jr nz, .bank_loop

	ld a, [wEvolutionPartnerCount]
	and a
	call nz, .WidenSpotlight

	xor a
	ld [wLowHealthAlarm], a
	call ShowNarrowMenu
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	ld a, [wEvolutionOldSpecies]
	ld [wPlayerHPPal], a

	ld a, [wEvolutionPartnerCount]
	and a
	jr z, .one_digimon
	call .ShowDNADigimon
	ld e, MUSIC_EVOLUTION
	call PlayMusic
	jr .load_new_stage

.one_digimon
	call .GetColoredCGBLayout
	ld a, [wEvolutionOldSpecies]
	ld [wCurPartySpecies], a
	ld [wCurSpecies], a
	call GetBaseData ; [wCurForm] is already set
	hlcoord 7, 2
	call PrepMonFrontpic

	ld de, vTiles2
	ld hl, vTiles2 tile $31
	ld bc, 7 * 7
	call Request2bpp

	ld a, TRANSFER_TILEMAP
	ldh [hBGMapMode], a
	call .check_statused
	jr c, .skip_cry

	ld hl, wEvolutionOldSpecies
	ld a, [hli]
	ld c, a
	ld b, [hl]
	call PlayMonCry

.skip_cry
	ld e, MUSIC_EVOLUTION
	call PlayMusic

	ld a, 7 * 7
	ld [wEvolutionPicOffset], a
	call .ReplaceFrontpic

.load_new_stage
	ld hl, wEvolutionNewSpecies
	ld a, [hli]
	ld [wCurPartySpecies], a
	ld [wCurSpecies], a
	ld a, [hl]
	ld [wCurForm], a

	; The partners are where the animation frames go, so those have to wait.
	ld a, [wEvolutionPartnerCount]
	and a
	push af
	call z, .LoadFrontpic
	pop af
	ld de, 0 ; VRAM bank, tile
	call nz, .LoadFrontpicAtTile
	ld c, 80
	call DelayFrames

	ld c, TRUE
	call .GetCGBLayout
	call .AnimationSequence
	jmp c, .cancel_evo

	ld a, [wEvolutionPartnerCount]
	and a
	jr z, .replace_old_stage
	call .DrawFusedDigimon
	call .LoadFrontpic
	jr .replaced_old_stage
.replace_old_stage
	ld a, -7 * 7
	ld [wEvolutionPicOffset], a
	call .ReplaceFrontpic
.replaced_old_stage
	xor a
	ld [wEvolutionCanceled], a

	ld a, [wEvolutionNewForm]
	ld [wTempMonForm], a

	ld a, [wEvolutionNewSpecies]
	ld [wPlayerHPPal], a
	ld [wTempMonSpecies], a

	call .GetColoredCGBLayout
	ld de, SFX_EVOLVED
	call PlaySFX
	ld hl, wJumptableIndex
	ld a, [hl]
	push af
	ld [hl], $0
.loop4
	ld hl, wJumptableIndex
	ld a, [hl]
	cp 32
	jr nc, .done
	ld d, a
	inc [hl]
	and $1
	jr nz, .done_balls
	ld e, a
	call .GenerateBallOfLight
	ld e, $10
	call .GenerateBallOfLight
.done_balls
	call .AnimateBallsOfLight
	jr .loop4

.done
	ld c, 32
.loop5
	call .AnimateBallsOfLight
	dec c
	jr nz, .loop5
	pop af
	ld [wJumptableIndex], a
	call ClearSpriteAnims
	call .check_statused
	ret c

	ld a, [wBoxAlignment]
	push af
	ld a, $1
	ld [wBoxAlignment], a
	ld a, [wCurPartySpecies]
	push af
	ld a, [wCurForm]
	push af

	ld a, [wPlayerHPPal]
	ld [wCurPartySpecies], a
	hlcoord 7, 2
	lb de, $0, ANIM_MON_EVOLVE
	farcall AnimateFrontpic

	pop af
	ld [wCurForm], a
	pop af
	ld [wCurPartySpecies], a
	pop af
	ld [wBoxAlignment], a
	ret

.cancel_evo
	ld a, TRUE
	ld [wEvolutionCanceled], a

	ld a, [wEvolutionOldSpecies]
	ld [wPlayerHPPal], a

	ld e, MUSIC_NONE
	call PlayMusic

	ld a, [wEvolutionPartnerCount]
	and a
	ld e, 0
	call nz, .DrawDNADigimon
	call .GetColoredCGBLayout
	call ClearSpriteAnims
	call .check_statused
	ret c

	ld hl, wEvolutionOldSpecies
	ld a, [hli]
	ld c, a
	ld b, [hl]
	jmp PlayMonCry

.GetColoredCGBLayout:
	ld c, FALSE
.GetCGBLayout:
	ld a, [wEvolutionPartnerCount]
	and a
	ld a, CGB_EVOLUTION
	jr z, .got_layout
	ld a, CGB_DNA_DIGIVOLUTION
.got_layout
	jmp GetCGBLayout

.LoadFrontpic:
	call GetBaseData ; [wCurForm] is already set
	ld a, $1
	ld [wBoxAlignment], a
	ld de, vTiles2
	farcall PrepareAnimatedFrontpic
	xor a
	ld [wBoxAlignment], a
	ret

.LoadFrontpicAtTile:
; de = VRAM bank and tile
	ld a, $1
	ld [wBoxAlignment], a
	farcall GetFrontpicAtTile
	xor a
	ld [wBoxAlignment], a
	ret

.AnimationSequence:
	call ClearJoypad
	lb bc, 1, 2 * 7 ; flash b times, wait c frames in between
.loop
	push bc
	call .WaitFrames_CheckPressedB
	pop bc
	jr c, .exit_sequence
	push bc
	call .Flash
	pop bc
	inc b
	dec c
	dec c
	jr nz, .loop
	and a
	ret

.exit_sequence
	scf
	ret

.Flash:
	ld a, [wEvolutionPartnerCount]
	and a
	jr nz, .FlashDNA
.flash_loop
	ld a, -7 * 7 ; new stage
	ld [wEvolutionPicOffset], a
	call .ReplaceFrontpic
	ld a, 7 * 7 ; previous stage
	ld [wEvolutionPicOffset], a
	call .ReplaceFrontpic
	dec b
	jr nz, .flash_loop
	ret

.FlashDNA:
	; Move the Digimon closer together for the later flashes.
	ld e, 0
	ld a, b
	cp 4
	jr c, .flash_dna_loop
	inc e
.flash_dna_loop
	push bc
	push de
	call .DrawFusedDigimon
	pop de
	push de
	call .NextPartner
	call .DrawDNADigimon
	pop de
	pop bc
	dec b
	jr nz, .flash_dna_loop
	ret

.ReplaceFrontpic:
	push bc
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	hlcoord 7, 2
	lb bc, 7, 7
	ld de, SCREEN_WIDTH - 7
.loop1
	push bc
.loop2
	ld a, [wEvolutionPicOffset]
	add [hl]
	ld [hli], a
	dec c
	jr nz, .loop2
	pop bc
	add hl, de
	dec b
	jr nz, .loop1
	ld a, TRANSFER_TILEMAP
	ldh [hBGMapMode], a
	call ApplyTilemapInVBlank
	pop bc
	ret

.WaitFrames_CheckPressedB:
	call DelayFrame
	push bc
	call JoyTextDelay
	ldh a, [hJoyDown]
	pop bc
	and PAD_B
	jr nz, .pressed_b
.loop3
	dec c
	jr nz, .WaitFrames_CheckPressedB
	and a
	ret

.pressed_b
	ld a, [wForceEvolution]
	and a
	jr nz, .loop3
	scf
	ret

.check_statused
	ld a, [wCurPartyMon]
	ld hl, wPartyMon1Species
	call GetPartyLocation
	ld b, h
	ld c, l
	jmp CheckFaintedFrzSlp

.GenerateBallOfLight:
	push de
	depixel 9, 11
	ld a, SPRITE_ANIM_INDEX_EVOLUTION_BALL_OF_LIGHT
	call InitSpriteAnimStruct
	ld hl, SPRITEANIMSTRUCT_JUMPTABLE_INDEX
	add hl, bc
	ld a, [wJumptableIndex]
	and %1110
	add a
	pop de
	add e
	ld [hl], a
	ld hl, SPRITEANIMSTRUCT_TILE_ID
	add hl, bc
	ld [hl], $0
	ld hl, SPRITEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], $10
	ret

.AnimateBallsOfLight:
	push bc
	farcall PlaySpriteAnimations
	; a = (([hVBlankCounter] + 4) / 2) % NUM_PALETTES
	ldh a, [hVBlankCounter]
	and %1110
	srl a
	inc a
	inc a
	and $7
	ld b, a
	ld hl, wShadowOAM + 3 ; attributes
	ld c, 40
.loop6
	ld a, [hl]
	or b
	ld [hli], a
	inc hl
	inc hl
	inc hl
	dec c
	jr nz, .loop6
	pop bc
	jmp DelayFrame

; DNA Digivolutions have the leader on the left and a partner on the right. If
; there are several partners, then they take turns.

.WidenSpotlight:
; Move the left side of the spotlight 5 columns to the left, and the right side
; 4 columns to the right.
	hlcoord 0, 0
	ld c, 10
.widen_row
	push bc
	push hl
	ld d, h
	ld e, l
	ld bc, 5
	add hl, bc
	ld c, 5
.widen_left
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .widen_left
	ld a, [hl] ; middle
	ld c, 5
.widen_left_middle
	ld [de], a
	inc de
	dec c
	jr nz, .widen_left_middle
	pop hl
	push hl
	ld bc, SCREEN_WIDTH - 1
	add hl, bc
	ld d, h
	ld e, l
	ld bc, -4
	add hl, bc
	ld c, 5
.widen_right
	ld a, [hld]
	ld [de], a
	dec de
	dec c
	jr nz, .widen_right
	ld a, [hl] ; middle
	ld c, 5
.widen_right_middle
	ld [de], a
	dec de
	dec c
	jr nz, .widen_right_middle
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop bc
	dec c
	jr nz, .widen_row

	hlcoord 0, 0, wAttrmap
	lb bc, 12, 10
	ld a, $1
	call FillBoxWithByte
	hlcoord 10, 0, wAttrmap
	lb bc, 12, 10
	ld a, $1 | BG_XFLIP
	jmp FillBoxWithByte

.ShowDNADigimon:
; Load and show the leader and partners, with their cries.
	xor a
	ld [wEvolutionPartnerShown], a
.load_partner
	call .GetPartner
	ld a, [hl]
	ld [wCurPartySpecies], a
	ld bc, MON_FORM - MON_SPECIES
	add hl, bc
	ld a, [hl]
	and SPECIESFORM_MASK
	ld [wCurForm], a
	call .GetPartnerTile
	ld e, a
	ld d, 1
	farcall GetFrontpicAtTile ; not flipped, to face the leader
	call .NextPartner
	jr nz, .load_partner

	ld hl, wEvolutionOldSpecies
	ld a, [hli]
	ld [wCurPartySpecies], a
	ld a, [hl]
	and SPECIESFORM_MASK
	ld [wCurForm], a
	lb de, 0, 7 * 7
	call .LoadFrontpicAtTile
	call .GetColoredCGBLayout
	ld e, 0
	call .DrawDNADigimon

	call .check_statused
	jr c, .partner_cry
	ld hl, wEvolutionOldSpecies
	ld a, [hli]
	ld c, a
	ld b, [hl]
	call PlayMonCry
.partner_cry
	ld c, 20
	call DelayFrames
	call .GetPartner
	ld b, h
	ld c, l
	call CheckFaintedFrzSlp
	jr c, .next_partner_cry
	ld hl, MON_FORM
	add hl, bc
	ld a, [bc]
	ld c, a
	ld b, [hl]
	call PlayMonCry
.next_partner_cry
	call .NextPartner
	ret z
	ld e, 0
	call .DrawDNADigimon
	jr .partner_cry

.NextPartner:
; Returns z if this goes back to the first partner. Preserves bc and de.
	ld hl, wEvolutionPartnerShown
	inc [hl]
	ld a, [wEvolutionPartnerCount]
	cp [hl]
	ret nz
	ld [hl], 0
	ret

.GetPartner:
; Returns the partner's party struct in hl.
	ld a, [wEvolutionPartnerShown]
	ld c, a
	ld b, 0
	ld hl, wEvolutionPartnerSlots
	add hl, bc
	ld a, [hl]
	ld hl, wPartyMon1Species
	jmp GetPartyLocation

.GetPartnerTile:
; Returns the first tile of the partner's picture in a.
	assert MAX_DNA_PARTNERS * 7 * 7 <= NARROW_PIC_TEXT_TILE
	ld a, [wEvolutionPartnerShown]
	ld hl, 0
	ld bc, 7 * 7
	rst AddNTimes
	ld a, l
	ret

.DrawDNADigimon:
; Show the leader and a partner, each moved e columns to the middle.
	push de
	call .ClearSpotlight
	pop de
	ld d, 0
	push de
	hlcoord 2, 2
	add hl, de
	ld a, 7 * 7
	ldh [hGraphicStartTile], a
	ld a, $1
	ld [wBoxAlignment], a
	xor a
	call .PlaceDNAPic
	xor a
	ld [wBoxAlignment], a
	call .GetPartnerTile
	ldh [hGraphicStartTile], a
	pop de
	hlcoord 11, 2
	ld a, l
	sub e
	ld l, a
	assert LOW(wTilemap + 2 * SCREEN_WIDTH + 11) != 0
	ld a, [wEvolutionPartnerShown]
	add BG_BANK1 | 2
	call .PlaceDNAPic
	jr .ShowDNAStage

.DrawFusedDigimon:
; Show the result by itself.
	call .ClearSpotlight
	ld a, $1
	ld [wBoxAlignment], a
	hlcoord 7, 2
	xor a
	ldh [hGraphicStartTile], a
	call .PlaceDNAPic
	xor a
	ld [wBoxAlignment], a
.ShowDNAStage:
	call ShowNarrowMenu ; tiles and attributes have to change at once
	ld a, TRANSFER_TILEMAP
	ldh [hBGMapMode], a
	jmp Delay2

.ClearSpotlight:
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	hlcoord 2, 2
	lb bc, 7, 16
	ld a, ' '
	call FillBoxWithByte
	hlcoord 2, 2, wAttrmap
	lb bc, 7, 16
	ld a, $1
	jmp FillBoxWithByte

.PlaceDNAPic:
; Place the picture that starts at [hGraphicStartTile] at hl, with attributes a.
	push hl
	push af
	lb bc, 7, 7
	farcall PlaceGraphic
	pop af
	pop hl
	ld bc, wAttrmap - wTilemap
	add hl, bc
	lb bc, 7, 7
	jmp FillBoxWithByte
