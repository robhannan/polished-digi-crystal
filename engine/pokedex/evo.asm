; The Evo page lists what a caught Digimon can turn into. A result only shows
; its name and picture once seen, and how to get it once it has been caught.

; Placeholders in the texts of this page
DEF EVOTEXT_LEVEL   EQU $01
DEF EVOTEXT_WINS    EQU $02
DEF EVOTEXT_NAME    EQU $03 ; item, move, landmark or DNA partner
DEF EVOTEXT_MEMBER  EQU $04 ; the next partner in a DNA group

; Keys of Pokedex_EvoTexts, aside from EVOLVE_* constants
DEF EVOTEXT_DNA       EQU $20
DEF EVOTEXT_DNA_GROUP EQU $21
DEF EVOTEXT_NONE      EQU $22
DEF EVOTEXT_CREST     EQU $23 ; EVOLVE_ITEM with a crest
DEF EVOTEXT_IF        EQU $40 ; + EVO_* conditions, with any number of wins as EVO_TEN_WINS
DEF EVOTEXT_STAT      EQU $80 ; + ATK_*_DEF
DEF EVOTEXT_HAPPINESS EQU $90 ; + TR_*

; Bank 1 tiles. All of them are reloaded for the pages that use them otherwise.
DEF EVO_TITLE_TILE EQU $71 ; to $77
DEF EVO_HEAD_TILE  EQU $a0 ; to $a6
DEF EVO_LIST_TILE  EQU $a7 ; to $c9
DEF EVO_TEXT_TILE  EQU $ca ; to $ed
DEF EVO_NAME_CELLS EQU 7
DEF EVO_TEXT_CELLS EQU 18

Pokedex_Evo:
	xor a
	ld [wPokedex_EvoCursor], a
	ld a, DEXDISP_EVO
	ld [wPokedex_DisplayMode], a

	ld a, 80
	ld [wPokedexOAM_DexNoX], a
	ld a, 16
	ld [wPokedexOAM_DexNoY], a

	ld hl, PokedexEvoPals
	ld de, wBGPals1 palette 2
	ld bc, 3 palettes
	ld a, BANK(PokedexEvoPals)
	call FarCopyBytesToColorWRAM
	ld hl, PokedexEvoPals + 3 palettes
	ld de, wBGPals1 palette 7
	ld bc, 1 palettes
	ld a, BANK(PokedexEvoPals)
	call FarCopyBytesToColorWRAM
	ld hl, PokedexStripPal
	call Pokedex_LoadBGPal5

	; Show an empty page first. The others need LCD interrupts on time and have an
	; icon in some of the tiles for text, so this can't be drawn while they're shown.
	xor a
	ld [wPokedex_EvoState], a
	ld hl, DexTilemap_Evo
	call Pokedex_LoadTilemap
	ld a, $84
	ld de, DoNothing
	call Pokedex_ScheduleScreenUpdateWithHBlank
	call Pokedex_RefreshScreen
	call Pokedex_WaitForGFX

	; Count the routes.
	ld e, 0
.count
	push de
	ld a, e
	call Pokedex_GetEvoRoute
	pop de
	jr nc, .counted
	inc e
	jr .count
.counted
	ld a, e
	ld [wPokedex_EvoCount], a

.redraw
	call Pokedex_DrawEvoPage
.joypad_loop
	call Pokedex_GetInput
	rrca ; ignore A press
	rrca
	ld hl, Pokedex_Main
	jr c, .switch_dex_screen ; pressed b
	rrca ; ignore select
	rrca ; ignore start
	rrca
	ld hl, Pokedex_Area
	jr c, .switch_dex_screen ; pressed right
	rrca
	ld hl, Pokedex_Stats
	jr c, .switch_dex_screen ; pressed left
	rrca
	jr c, .pressed_up
	rrca
	jr nc, .joypad_loop

	; pressed down
	ld hl, wPokedex_EvoCursor
	ld a, [wPokedex_EvoCount]
	sub [hl]
	cp 2 ; no more routes?
	jr c, .joypad_loop
	inc [hl]
	jr .redraw

.pressed_up
	ld hl, wPokedex_EvoCursor
	ld a, [hl]
	and a
	jr z, .joypad_loop
	dec [hl]
	jr .redraw

.switch_dex_screen
	; The next page has its icon in some of the tiles with text, and that loads
	; before the tilemap changes, so take the text off the screen first.
	push hl
	hlcoord 9, 2
	lb bc, 7, 11
	call ClearBox
	hlcoord 1, 10
	lb bc, 6, 19
	call ClearBox
	call Pokedex_RefreshScreen
	call Pokedex_WaitForGFX
	pop hl

	; Restore the palettes and the info about the current Digimon.
	push hl
	ld a, CGB_POKEDEX_PREPARE_ONLY
	call GetCGBLayout
	call Pokedex_GetCursorMon
	pop hl
	jp hl

Pokedex_WaitForGFX:
; Wait until VBlank has dealt with everything in wPokedex_GFXFlags.
	call DelayFrame
	ld a, [wPokedex_GFXFlags]
	and ~(1 << DEXGFX_DEFERRED)
	jr nz, Pokedex_WaitForGFX
	ret

Pokedex_DrawEvoPage:
	; Start with the picture, which takes the longest. The old one remains on
	; screen until the tilemap changes, since this uses the other VRAM bank.
	call Pokedex_SwitchMonInfoBank
	ld a, [wPokedex_EvoCursor]
	call Pokedex_GetEvoRoute
	jr c, .got_route

	; There are no routes, so show the Digimon itself.
	call Pokedex_GetCursorSpecies
	ld a, c
	ld [wPokedex_EvoSpecies], a
	ld a, b
	and SPECIESFORM_MASK
	ld [wPokedex_EvoForm], a
	jr .known
.got_route
	call Pokedex_GetEvoState
	and a
	jr nz, .known
	call Pokedex_LoadUndiscoveredPokepic
	jr .got_pic
.known
	call Pokedex_LoadEvoPic
.got_pic
	; Copying text tiles can delay VBlank until there is no time for the picture.
	call Pokedex_WaitForGFX

	ld hl, DexTilemap_Evo
	call Pokedex_LoadTilemap
	hlcoord 1, 2
	ld a, $40
	call _PlaceFrontpicAtHL
	ld a, [wPokedex_MonInfoBank]
	swap a
	rrca
	add $6 ; BG6, potentially with OAM_BANK1
	hlcoord 1, 2, wAttrmap
	lb bc, 7, 7
	call FillBoxWithByte

	; Title
	call Pokedex_GetCursorSpecies
	ld a, c
	ld [wNamedObjectIndex], a
	ld a, b
	ld [wNamedObjectIndex + 1], a
	call GetPokemonName
	ld de, wStringBuffer1
	hlcoord 1, 0
	lb bc, EVO_TITLE_TILE, EVO_NAME_CELLS
	call PlaceMenuLabel

	ld a, [wPokedex_EvoCount]
	and a
	jmp z, .no_routes

	ld de, .Digivolution
	hlcoord 9, 2
	lb bc, EVO_HEAD_TILE, EVO_NAME_CELLS
	call PlaceMenuLabel

	; List the routes of the page that the cursor is on.
	ld a, [wPokedex_EvoCursor]
	ld d, 0
.find_page
	ld e, a ; row of the cursor
	sub EVO_ROWS
	jr c, .got_page
	push af
	ld a, d
	add EVO_ROWS
	ld d, a
	pop af
	jr .find_page
.got_page
	; Show whether there are other pages.
	ld a, d
	and a
	jr z, .no_page_above
	hlcoord 19, 2
	ld [hl], '▲'
.no_page_above
	add EVO_ROWS
	ld hl, wPokedex_EvoCount
	cp [hl]
	jr nc, .no_page_below
	hlcoord 19, 8
	ld [hl], '▼'
.no_page_below

	; Highlight the cursor's row.
	ld a, e
	hlcoord 9, 3, wAttrmap
	ld bc, SCREEN_WIDTH
	rst AddNTimes
	ld a, 2
	ld bc, SCREEN_WIDTH - 9
	rst ByteFill

	hlcoord 10, 3
	lb bc, EVO_LIST_TILE, EVO_ROWS
.row
	push bc
	push de
	push hl
	ld a, d
	call Pokedex_GetEvoRoute
	pop hl
	jr nc, .rows_done
	push hl
	call Pokedex_GetEvoState
	pop hl
	dec hl
	and a
	jr z, .got_icon
	dec a
	ld [hl], $3d ; caught
	jr nz, .placed_icon
	inc [hl] ; seen
.placed_icon
	push hl
	ld de, wAttrmap - wTilemap
	add hl, de
	set B_BG_BANK1, [hl]
	pop hl
.got_icon
	inc hl
	pop de
	pop bc
	push bc
	push de
	ld c, EVO_NAME_CELLS
	push hl
	push bc
	call Pokedex_GetEvoName
	pop bc
	pop hl
	call PlaceMenuLabel
	ld a, b
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop de
	pop bc
	ld b, a
	inc d
	dec c
	jr nz, .row
	jr .list_done
.rows_done
	pop de
	pop bc
.list_done

	; Describe the selected one. Its name already has tiles.
	ld a, [wPokedex_EvoCursor]
	call Pokedex_GetEvoRoute
	ld a, [wPokedex_EvoCursor]
.find_tiles
	sub EVO_ROWS
	jr nc, .find_tiles
	add EVO_ROWS
	ld hl, EVO_LIST_TILE
	ld bc, EVO_NAME_CELLS
	rst AddNTimes
	ld b, l
	ld c, EVO_NAME_CELLS
	hlcoord 1, 10
	farcall PlaceNarrowCellsInBank1
	call Pokedex_GetEvoState
	ld [wPokedex_EvoState], a
	jr .place_texts

.no_routes
	; This isn't about another Digimon, so don't show a stage for it.
	xor a
	ld [wPokedex_EvoState], a
	ld a, EVOTEXT_NONE
	ld [wPokedex_EvoKey], a

.place_texts
	call Pokedex_FindEvoTexts
	push hl
	call Pokedex_BuildEvoText
	hlcoord 1, 12
	lb bc, EVO_TEXT_TILE, EVO_TEXT_CELLS
	call PlaceMenuLabel
	pop hl
	inc hl
	inc hl
	push bc
	call Pokedex_BuildEvoText
	pop bc
	hlcoord 1, 14
	call PlaceMenuLabel
	jmp Pokedex_ScheduleScreenUpdate

.Digivolution:
	db "Digivolution@"

Pokedex_GetEvoState:
; Return 2 in a if the result of the current route has been caught, 1 if it has
; only been seen, or 0.
	call .GetResult
	call CheckCaughtMon
	ld a, 2
	ret nz
	call .GetResult
	call CheckSeenMon
	ld a, 1
	ret nz
	xor a
	ret

.GetResult:
	ld a, [wPokedex_EvoSpecies]
	ld c, a
	ld a, [wPokedex_EvoForm]
	ld b, a
	ret

Pokedex_GetEvoName:
; Return the name of the current route's result in de.
	call Pokedex_GetEvoState
	and a
	ld de, .Unknown
	ret z
	ld a, [wPokedex_EvoSpecies]
	ld [wNamedObjectIndex], a
	ld a, [wPokedex_EvoForm]
	ld [wNamedObjectIndex + 1], a
	call GetPokemonName
	ld de, wStringBuffer1
	ret

.Unknown:
	db "???@"

Pokedex_LoadEvoPic:
; Load the picture and palette of the current route's result.
	ld a, [wPokedex_EvoForm]
	ld [wCurForm], a
	ld [wPokedex_Form], a
	ld a, [wPokedex_EvoSpecies]
	ld [wCurPartySpecies], a
	ld [wCurSpecies], a
	farcall PrepareFrontpic
	ld hl, wPokedex_GFXFlags
	set DEXGFX_FRONTPIC, [hl]

	ld a, [wCurPartySpecies]
	ld bc, wPokedex_Personality
	farcall GetMonNormalOrShinyPalettePointer
	ld de, wBGPals1 palette 6 + 2
	ld a, BANK(PokemonPalettes)
	ld bc, 4
	jmp FarCopyBytesToColorWRAM

Pokedex_GetEvoRoute:
; Put route number a (from 0) of the cursor's Digimon in wPokedex_EvoRoute.
; Return carry if it exists.
	inc a
	ld e, a ; routes to go
	push de
	call Pokedex_GetCursorSpecies
	call GetSpeciesAndFormIndex
	ld hl, EvosAttacksPointers
	add hl, bc
	add hl, bc
	ld a, BANK(EvosAttacksPointers)
	call GetFarWord
	pop de

.evolution
	call .GetEvoByte
	cp -1
	jmp z, .fusions
	ld [wPokedex_EvoKey], a
	ld b, a
	call .GetEvoByte
	ld [wPokedex_EvoLevel], a
	ld a, b
	cp EVOLVE_PARTY
	jr z, .extra_byte
	cp EVOLVE_STAT
	jr z, .extra_byte
	cp EVOLVE_HOLDING
	jr z, .extra_byte
	cp EVOLVE_LEVEL_IF
	jr nz, .got_params
.extra_byte
	call .GetEvoByte
	ld [wPokedex_EvoParam], a
.got_params
	call .GetEvoByte
	ld [wPokedex_EvoSpecies], a
	call .GetEvoByte
	ld [wPokedex_EvoForm], a

	; Attack equal to Defense always comes after Attack below Defense, with the
	; same result, so count those as one.
	ld a, b
	cp EVOLVE_STAT
	jr nz, .count_evolution
	ld a, [wPokedex_EvoParam]
	cp ATK_EQ_DEF
	jr z, .evolution
.count_evolution
	dec e
	jr nz, .evolution

	; Combine the method with its conditions.
	ld a, [wPokedex_EvoParam]
	ld c, a
	ld a, b
	cp EVOLVE_LEVEL_IF
	jr z, .level_if
	cp EVOLVE_STAT
	ld a, EVOTEXT_STAT
	jr z, .combine
	ld a, b
	cp EVOLVE_ITEM
	jr z, .key_item
	cp EVOLVE_HAPPINESS
	scf
	ret nz
	ld a, [wPokedex_EvoLevel]
	ld c, a
	ld a, EVOTEXT_HAPPINESS
.combine
	add c
	ld [wPokedex_EvoKey], a
	scf
	ret

.key_item
	ld a, [wPokedex_EvoLevel]
	cp CRESTS_START
	ret c ; a Digimental
	ld a, EVOTEXT_CREST
	ld [wPokedex_EvoKey], a
	scf
	ret

.level_if
	ld a, c
	and EVO_TEN_WINS - 1
	ld b, a
	ld a, c
	cp EVO_TEN_WINS
	ld a, b
	jr c, .no_wins
	add EVO_TEN_WINS
.no_wins
	add EVOTEXT_IF
	ld [wPokedex_EvoKey], a
	scf
	ret

.fusions
	push de
	call Pokedex_GetCursorSpecies
	pop de
	ld a, b
	and EXTSPECIES_MASK
	ld b, a
	ld a, EVOTEXT_DNA
	ld [wPokedex_EvoKey], a
	ld hl, DNAFusions
.fusion
	call .GetDNAByte
	and a
	jr z, .groups
	ld [wPokedex_EvoLevel], a
	call .CheckDNASpecies
	push af
	call .GetDNAByte
	ld [wNamedObjectIndex], a
	call .GetDNAByte
	ld [wNamedObjectIndex + 1], a
	call .GetDNAResult
	pop af
	jr nz, .fusion
	dec e
	jr nz, .fusion
	scf
	ret

.groups
	ld a, EVOTEXT_DNA_GROUP
	ld [wPokedex_EvoKey], a
	ld hl, DNAGroupFusions
.group
	call .GetDNAByte
	and a
	ret z
	ld [wPokedex_EvoLevel], a
	call .GetDNAByte
	ld d, a ; members
	ld a, l
	ld [wPokedex_EvoMember], a
	ld a, h
	ld [wPokedex_EvoMember + 1], a
	push de
	ld e, 0
.member
	call .CheckDNASpecies
	jr nz, .next_member
	inc e
.next_member
	dec d
	jr nz, .member
	call .GetDNAResult
	ld a, e
	pop de
	and a
	jr z, .group
	dec e
	jr nz, .group
	scf
	ret

.GetDNAResult:
	call .GetDNAByte
	ld [wPokedex_EvoSpecies], a
	call .GetDNAByte
	ld [wPokedex_EvoForm], a
	ret

.CheckDNASpecies:
; Return z if the species at hl, which advances, is the one in bc.
	call .GetDNAByte
	cp c
	push af
	call .GetDNAByte
	and EXTSPECIES_MASK
	cp b
	jr nz, .different
	pop af
	ret
.different
	pop af
	or 1
	ret

.GetEvoByte:
	ld a, BANK(EvosAttacksPointers)
	jr .GetByte
.GetDNAByte:
	ld a, BANK(DNAFusions)
.GetByte:
	call GetFarByte
	inc hl
	ret

Pokedex_FindEvoTexts:
; Return in hl where the two lines for the current route are in Pokedex_EvoTexts:
; what it takes if the result has been caught, or else a hint.
	ld a, [wPokedex_EvoKey]
	ld b, a
	ld hl, Pokedex_EvoTexts
	ld de, EVOTEXT_ENTRY_SIZE - 1
.loop
	ld a, [hli]
	cp b
	jr z, .found
	add hl, de
	inc a ; cp -1
	jr nz, .loop
	; This shouldn't happen, since validate.py checks that every route has a text.
	ld hl, Pokedex_EvoTexts + 1
.found
	ld a, [wPokedex_EvoState]
	cp 2
	ret z
	ld de, 4
	add hl, de
	ret

Pokedex_BuildEvoText:
; Copy the text that hl points to into wPokedex_EvoText and fill in its
; placeholders. Return that in de.
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld de, wPokedex_EvoText
.loop
	ld a, [hli]
	cp EVOTEXT_MEMBER + 1
	jr c, .placeholder
	ld [de], a
	inc de
	cp '@'
	jr nz, .loop
	ld de, wPokedex_EvoText
	ret

.placeholder
	push hl
	push de
	dec a
	jr z, .level
	dec a
	jr z, .wins
	dec a
	jr z, .name
	call .GetNextMember
	jr .copy_name
.name
	call .GetName
.copy_name
	pop de
	ld hl, wStringBuffer1
.copy
	ld a, [hli]
	cp '@'
	jr z, .next
	cp '¯' ; some landmarks have two lines
	jr nz, .got_char
	ld a, ' '
.got_char
	ld [de], a
	inc de
	jr .copy
.next
	pop hl
	jr .loop

.level
	ld a, [wPokedex_EvoLevel]
	jr .print_number
.wins
	ld a, [wPokedex_EvoParam]
	swap a
	and $f
	add a
	ld b, a
	add a
	add a
	add b ; times 10
.print_number
	pop hl ; where to put it
	ld c, -1
.hundreds
	inc c
	sub 100
	jr nc, .hundreds
	add 100
	ld b, a
	ld a, c
	and a
	jr z, .no_hundreds
	add '0'
	ld [hli], a
.no_hundreds
	ld d, c ; whether to show a zero in the tens
	ld a, b
	ld c, -1
.tens
	inc c
	sub 10
	jr nc, .tens
	add 10
	ld b, a
	ld a, c
	or d
	jr z, .no_tens
	ld a, c
	add '0'
	ld [hli], a
.no_tens
	ld a, b
	add '0'
	ld [hli], a
	ld d, h
	ld e, l
	jr .next

.GetName:
	ld a, [wPokedex_EvoKey]
	cp EVOTEXT_DNA
	jmp z, GetPokemonName
	cp EVOLVE_LOCATION
	jr z, .landmark
	cp EVOLVE_PARTY
	jr z, .party
	ld b, a
	ld a, [wPokedex_EvoLevel]
	ld [wNamedObjectIndex], a
	ld a, b
	cp EVOLVE_MOVE
	jmp z, GetMoveName
	cp EVOLVE_ITEM
	jmp z, GetKeyItemName
	cp EVOTEXT_CREST
	jmp z, GetKeyItemName
	jmp GetItemName
.landmark
	ld a, [wPokedex_EvoLevel]
	ld e, a
	farjp GetLandmarkName
.party
	ld a, [wPokedex_EvoLevel]
	ld [wNamedObjectIndex], a
	ld a, [wPokedex_EvoParam]
	ld [wNamedObjectIndex + 1], a
	jmp GetPokemonName

.GetNextMember:
; Get the name of the next one in the group that isn't the current Digimon.
	call Pokedex_GetCursorSpecies
	ld a, b
	and EXTSPECIES_MASK
	ld b, a
.next_member
	ld hl, wPokedex_EvoMember
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, BANK(DNAGroupFusions)
	call GetFarByte
	inc hl
	ld d, a
	ld a, BANK(DNAGroupFusions)
	call GetFarByte
	inc hl
	ld e, a
	ld a, l
	ld [wPokedex_EvoMember], a
	ld a, h
	ld [wPokedex_EvoMember + 1], a
	ld a, d
	cp c
	jr nz, .got_member
	ld a, e
	and EXTSPECIES_MASK
	cp b
	jr z, .next_member
.got_member
	ld a, d
	ld [wNamedObjectIndex], a
	ld a, e
	ld [wNamedObjectIndex + 1], a
	jmp GetPokemonName

INCLUDE "data/pokedex_evo.asm"
