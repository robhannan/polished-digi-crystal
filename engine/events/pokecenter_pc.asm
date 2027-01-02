DEF PC_MENU_HALL_OF_FAME EQU 3

PokemonCenterPC:
	call PC_CheckPartyForPokemon
	ret c
	call PC_PlayBootSound
	ld hl, PokeCenterPCText_BootedUpPC
	call PC_DisplayText
	ld hl, PokeCenterPCText_AccessWhosePC
	call PC_DisplayTextWaitMenu
	ld hl, .TopMenu
	call LoadMenuHeader
.loop
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	call .ChooseWhichPCListToUse
	ld [wWhichIndexSet], a
	ld a, MENU_TILES_PC
	ld [wMenuTileSet], a
	call DoNthMenu
	jr c, .shutdown
	ld a, [wMenuSelection]
	push af
	ld hl, .JumpTable
	call MenuJumptable
	pop bc
	jr c, .shutdown
	ld a, b
	cp PC_MENU_HALL_OF_FAME
	jr z, .loop ; this has drawn everything before showing it
	call PokemonCenterPC_DrawTiles
	; The menu's text has been replaced by other messages.
	ld hl, PokeCenterPCText_AccessWhosePC
	call PC_PrintQuestion
	jr .loop

.shutdown
	call PC_PlayShutdownSound
	call ExitMenu
	jmp CloseWindow

.TopMenu:
	db MENU_BACKUP_TILES | MENU_NO_CLICK_SFX
	menu_coords 0, 0, 15, 12
	dw .MenuData2
	db 1 ; default option

.MenuData2:
	db $a0 ; flags
	db 0 ; items
	dw .WhichPC
	dw PlaceNthMenuStrings
	dw .JumpTable

.JumpTable:
	dw PlayersPC, .String_PlayersPC
	dw BillsPC, .String_BillsPC
	dw OaksPC, .String_OaksPC
	dw HallOfFamePC, .String_HallOfFame ; PC_MENU_HALL_OF_FAME
	dw TurnOffPC, .String_TurnOff

.String_PlayersPC:  db "<PLAYER>'s PC@"
.String_BillsPC:    db "Bill's PC@"
.String_OaksPC:     db "Prof.Oak's PC@"
.String_HallOfFame: db "Hall of Fame@"
.String_TurnOff:    db "Turn Off@"

.WhichPC:
	; before pokedex
	db  3 ; items
	db  1, 0, 4 ; bill's, player's, turn off
	db -1

	; before Hall Of Fame
	db  4 ; items
	db  1, 0, 2, 4 ; bill's, player's, oak's, turn off
	db -1

	; postgame
	db  5 ; items
	db  1, 0, 2, 3, 4 ; bill's, player's, oak's, hall of fame, turn off
	db -1

.ChooseWhichPCListToUse:
	call CheckReceivedDex
	jr nz, .got_dex
	xor a
	ret

.got_dex
	ld a, [wHallOfFameCount]
	and a
	ld a, $1
	ret z
	ld a, $2
	ret

PokemonCenterPC_DrawTiles::
; Draw the entries again in the tiles that they have on screen.
	ld hl, PokemonCenterPC.TopMenu
	call CopyMenuHeader
	call PokemonCenterPC.ChooseWhichPCListToUse
	ld [wWhichIndexSet], a
	ld a, MENU_TILES_PC | 1 << MENU_TILES_ONLY_F
	jr PC_DrawTiles

PlayersPC_DrawEntries::
	ld hl, PlayersPCMenuData
	call CopyMenuHeader
	ld a, MENU_TILES_PLAYER_PC | 1 << MENU_TILES_ONLY_F
	jr PC_DrawTiles

PokemonCenterPC_DrawAll:
; The pictures of the Hall of Fame can replace the question too.
	call PokemonCenterPC_DrawTiles
	ld hl, PokeCenterPCText_AccessWhosePC
	jr PC_DrawQuestion

PlayersPC_DrawTiles::
	call PlayersPC_DrawEntries
	ld hl, PlayersPCAskWhatDoText
	; fallthrough
PC_DrawQuestion:
	; The other screen may have had text in the same place. This isn't on its own yet, so
	; don't show it before the menus are.
	ld a, [wOptions1]
	push af
	set NO_TEXT_SCROLL, a
	ld [wOptions1], a
	push hl
	call ClearSpeechBox
	farcall _StartNarrowText
	ld a, TRUE
	ld [wNarrowTextEnabled], a
	pop hl
	bccoord TEXTBOX_INNERX, TEXTBOX_INNERY
	call PlaceWholeStringInBoxAtOnce
	xor a
	ld [wNarrowTextEnabled], a
	ld [wNarrowTextHidden], a
	pop af
	ld [wOptions1], a
	ret

PC_PrintQuestion:
	ld a, [wOptions1]
	push af
	set NO_TEXT_SCROLL, a
	ld [wOptions1], a
	call PrintTextNoBox
	pop af
	ld [wOptions1], a
	ret

PC_DrawTiles:
	ld [wMenuTileSet], a
	call CopyMenuData2
	call GetMenuIndexSet
	jmp RunMenuItemPrintingFunction

PC_CheckPartyForPokemon:
	ld a, [wPartyCount]
	and a
	ret nz
	ld de, SFX_CHOOSE_PC_OPTION
	call PlaySFX
	ld hl, .MustHavePokemonToUse
	call PC_DisplayText
	scf
	ret

.MustHavePokemonToUse:
	; Bzzzzt! You must have a #MON to use this!
	text_farend _PokecenterPCCantUseText
BillsPC:
	call PC_PlayChoosePCSound
	ld hl, PokeCenterPCText_AccessedBillsPC
	call PC_DisplayText
	farcall _BillsPC
	and a
	ret

PlayersPC:
	call PC_PlayChoosePCSound
	ld hl, PokeCenterPCText_AccessedOwnPC
	call PC_DisplayText
	ld b, $0
	call _PlayersPC
	and a
	ret

OaksPC:
	call PC_PlayChoosePCSound
	ld hl, PokeCenterPCText_AccessedOaksPC
	call PC_DisplayText
	call ProfOaksPC
	and a
	ret

HallOfFamePC:
	call PC_PlayChoosePCSound
	call FadeToMenu
	farcall _HallOfFamePC
	ld hl, PokemonCenterPC_DrawAll
	call CloseSubmenuWithMenu
	and a
	ret

TurnOffPC:
	ld hl, PokeCenterPCText_LinkClosed
	call PrintText
	scf
	ret

PC_PlayBootSound:
	ld de, SFX_BOOT_PC
	jr PC_WaitPlaySFX

PC_PlayShutdownSound:
	ld de, SFX_SHUT_DOWN_PC
	call PC_WaitPlaySFX
	jmp WaitSFX

PC_PlayChoosePCSound:
	ld de, SFX_CHOOSE_PC_OPTION
	jr PC_WaitPlaySFX

PC_PlaySwapItemsSound:
	ld de, SFX_SWITCH_POKEMON
	call PC_WaitPlaySFX
	ld de, SFX_SWITCH_POKEMON

PC_WaitPlaySFX:
	push de
	call WaitSFX
	pop de
	jmp PlaySFX

_PlayersHousePC:
	call PC_PlayBootSound
	ld hl, PlayersPCTurnOnText
	call PC_DisplayText
	ld b, $1
	call _PlayersPC
	and a
	jr nz, .changed_deco_tiles
	call LoadMapPart
	call ApplyTilemap
	call UpdateSprites
	call PC_PlayShutdownSound
	ld c, $0
	ret

.changed_deco_tiles
	call ClearBGPalettes
	ld c, $1
	ret

PlayersPCTurnOnText:
	; turned on the PC.
	text_farend _PlayersPCTurnOnText
_PlayersPC:
	ld a, b
	ld [wWhichIndexSet], a
	ld hl, PlayersPCAskWhatDoText
	call PC_DisplayTextWaitMenu
	call .PlayersPC
	jmp ExitMenu

.PlayersPC:
	xor a
	ld [wPCItemsCursor], a
	ld [wPCItemsScrollPosition], a
	ld hl, PlayersPCMenuData
	call LoadMenuHeader
.loop
	call UpdateTimePals
	ld a, MENU_TILES_PLAYER_PC
	ld [wMenuTileSet], a
	call DoNthMenu
	jr c, .turn_off
	call MenuJumptable
	jr nc, .loop
	jr .done

.turn_off
	xor a

.done
	jmp ExitMenu

PlayersPCMenuData:
	db %01000000
	db  0,  0 ; top left corner coords (y, x)
	db 12, 15 ; bottom right corner coords (y, x)
	dw .PlayersPCMenuData2
	db 1 ; default selected option

.PlayersPCMenuData2:
	db %10100000 ; bit7
	db 0 ; # items?
	dw .PlayersPCMenuList1
	dw PlaceNthMenuStrings
	dw .PlayersPCMenuPointers

.PlayersPCMenuPointers:
	dw PlayerWithdrawItemMenu, .WithdrawItem
	dw PlayerDepositItemMenu,  .DepositItem
	dw PlayerTossItemMenu,     .TossItem
	dw PlayerMailBoxMenu,      .MailBox
	dw PlayerDecorationMenu,   .Decoration
	dw PlayerLogOffMenu,       .LogOff
	dw PlayerLogOffMenu,       .TurnOff

.WithdrawItem: db "Withdraw Item@"
.DepositItem:  db "Deposit Item@"
.TossItem:     db "Toss Item@"
.MailBox:      db "Mail Box@"
.Decoration:   db "Decoration@"
.TurnOff:      db "Turn Off@"
.LogOff:       db "Log Off@"

DEF WITHDRAW_ITEM EQU 0
DEF DEPOSIT_ITEM  EQU 1
DEF TOSS_ITEM     EQU 2
DEF MAIL_BOX      EQU 3
DEF DECORATION    EQU 4
DEF TURN_OFF      EQU 5
DEF LOG_OFF       EQU 6

.PlayersPCMenuList1:
	db 5
	db WITHDRAW_ITEM
	db DEPOSIT_ITEM
	db TOSS_ITEM
	db MAIL_BOX
	db TURN_OFF
	db -1
;.PlayersPCMenuList2:
	db 6
	db WITHDRAW_ITEM
	db DEPOSIT_ITEM
	db TOSS_ITEM
	db MAIL_BOX
	db DECORATION
	db LOG_OFF
	db -1

PC_DisplayTextWaitMenu:
	ld a, [wOptions1]
	push af
	set NO_TEXT_SCROLL, a
	ld [wOptions1], a
	call MenuTextbox
	pop af
	ld [wOptions1], a
	ret

PlayersPCAskWhatDoText:
	; What do you want to do?
	text_farend _PlayersPCAskWhatDoText
ClearPCItemScreen:
	call DisableSpriteUpdates
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	call ClearBGPalettes
	call ClearSprites
	hlcoord 0, 0
	ld bc, SCREEN_AREA
	ld a, ' '
	rst ByteFill
	hlcoord 0, 0
	lb bc, 10, 18
	call Textbox
	hlcoord 0, 12
	lb bc, 4, 18
	call Textbox
	; No part of the map is left on screen, and its tiles will be loaded again.
	lb bc, $00, 5
	farcall InitNarrowListNames
	call ApplyAttrAndTilemapInVBlank
	jmp SetDefaultBGPAndOBP ; load regular palettes?

PlayerWithdrawItemMenu:
	call LoadStandardMenuHeader
	call ClearPCItemScreen
.loop
	call PCItemsJoypad
	jr c, .quit
	call .Submenu
	jr .loop

.quit
	call PlayersPC_CloseSubmenu
	xor a
	ret

.Submenu:
	ld hl, .HowManyText
	call MenuTextbox
	farcall SelectQuantityToToss
	call ExitMenu
	call ExitMenu
	ret c

	ld a, [wItemQuantityChangeBuffer]
	ld [wPCItemQuantityChange], a ; quantity
	ld a, [wCurItemQuantity]
	ld [wPCItemQuantity], a
	ld hl, wNumItems
	call ReceiveItem
	jr nc, .PackFull
	ld a, [wPCItemQuantityChange]
	ld [wItemQuantityChangeBuffer], a
	ld a, [wPCItemQuantity]
	ld [wCurItemQuantity], a
	ld hl, wNumPCItems
	call TossItem
	farcall PartyMonItemName
	ld hl, .WithdrewText
	call MenuTextbox
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	jmp ExitMenu

.PackFull:
	ld hl, .NoRoomText
	jmp MenuTextboxBackup

.HowManyText:
	text_farend _PlayersPCHowManyWithdrawText
.WithdrewText:
	text_farend _PlayersPCWithdrewItemsText
.NoRoomText:
	text_farend _PlayersPCNoRoomWithdrawText
PlayersPC_CloseSubmenu:
	ld hl, PlayersPC_DrawTiles
	jmp CloseSubmenuWithMenu

PlayerTossItemMenu:
	call LoadStandardMenuHeader
	call ClearPCItemScreen
.loop
	call PCItemsJoypad
	jr c, .quit
	ld de, wNumPCItems
	farcall TossItemFromPC
	jr .loop

.quit
	call PlayersPC_CloseSubmenu
	xor a
	ret

PlayerDecorationMenu:
	farcall _PlayerDecorationMenu
	ld a, c
	and a
	ret z
	scf
	ret

PlayerLogOffMenu:
	xor a
	scf
	ret

PlayerDepositItemMenu:
	call .CheckItemsInBag
	jr c, .nope
	call DisableSpriteUpdates
	call LoadStandardMenuHeader
	farcall DepositSellInitPackBuffers
.loop
	farcall DepositSellPack
	ld a, [wPackUsedItem]
	and a
	jr z, .close
	call .TryDepositItem
	farcall CheckRegisteredItem
	jr .loop

.close
	call PlayersPC_CloseSubmenu

.nope
	xor a
	ret

.CheckItemsInBag:
	farcall HasNoItems
	ret nc
	ld hl, .NoItemsInBag
	call MenuTextboxBackup
	scf
	ret

.NoItemsInBag:
	; No items here!
	text_farend _PlayersPCNoItemsText
.TryDepositItem:
	call CheckUniqueItemPocket
	jr z, .CantDepositItem
	ld a, [wSpriteUpdatesEnabled]
	push af
	xor a
	ld [wSpriteUpdatesEnabled], a
	farcall CheckItemMenu
	ld a, [wItemAttributeParamBuffer]
	ld hl, .dw
	call JumpTable
	pop af
	ld [wSpriteUpdatesEnabled], a
	ret

.CantDepositItem
	ld hl, .CantDepositItemText
	call PrintText
	ld [wSpriteUpdatesEnabled], a
	ret

.dw
	dw .tossable
	dw DoNothing
	dw DoNothing
	dw DoNothing
	dw .tossable
	dw .tossable
	dw .tossable

.tossable
	ld a, [wPCItemQuantityChange]
	push af
	ld a, [wPCItemQuantity]
	push af
	call .DepositItem_
	pop af
	ld [wPCItemQuantity], a
	pop af
	ld [wPCItemQuantityChange], a
	ret

.DepositItem_:
	ld hl, .HowManyText
	call MenuTextbox
	farcall SelectQuantityToToss
	push af
	call ExitMenu
	call ExitMenu
	pop af
	jr c, .DeclinedToDeposit

	ld a, [wItemQuantityChangeBuffer]
	ld [wPCItemQuantityChange], a
	ld a, [wCurItemQuantity]
	ld [wPCItemQuantity], a
	ld hl, wNumPCItems
	call ReceiveItem
	jr nc, .NoRoomInPC
	ld a, [wPCItemQuantityChange]
	ld [wItemQuantityChangeBuffer], a
	ld a, [wPCItemQuantity]
	ld [wCurItemQuantity], a
	ld hl, wNumItems
	call TossItem
	farcall PartyMonItemName
	ld hl, .DepositText
	jmp PrintText

.NoRoomInPC:
	ld hl, .NoRoomText
	jmp PrintText

.DeclinedToDeposit:
	and a
	ret

.CantDepositItemText:
	text_farend _PlayersPCCantDepositItemText
.HowManyText:
	text_farend _PlayersPCHowManyDepositText
.DepositText:
	text_farend _PlayersPCDepositItemsText
.NoRoomText:
	text_farend _PlayersPCNoRoomDepositText
PlayerMailBoxMenu:
	farcall _PlayerMailBoxMenu
	xor a
	ret

PCItemsJoypad:
	xor a
	ld [wSwitchItem], a
.loop
	ld a, [wSpriteUpdatesEnabled]
	push af
	xor a
	ld [wSpriteUpdatesEnabled], a
	ld hl, .PCItemsMenuData
	call CopyMenuHeader
	hlcoord 0, 0
	lb bc, 10, 18
	call Textbox
	ld a, [wPCItemsCursor]
	ld [wMenuCursorBuffer], a
	ld a, [wPCItemsScrollPosition]
	ld [wMenuScrollPosition], a
	call ScrollingMenu
	ld a, [wMenuScrollPosition]
	ld [wPCItemsScrollPosition], a
	ld a, [wMenuCursorY]
	ld [wPCItemsCursor], a
	pop af
	ld [wSpriteUpdatesEnabled], a
	ld a, [wSwitchItem]
	and a
	jr nz, .moving_stuff_around
	ld a, [wMenuJoypad]
	cp PAD_B
	jr z, .b_1
	cp PAD_A
	jr z, .a_1
	cp PAD_SELECT
	jr z, .select_1
	jr .loop

.moving_stuff_around
	ld a, [wMenuJoypad]
	cp PAD_B
	jr z, .b_2
	cp PAD_A
	jr z, .a_select_2
	cp PAD_SELECT
	jr z, .a_select_2
	jr .loop

.b_2
	xor a
	ld [wSwitchItem], a
	jr .loop

.a_select_2
	call PC_PlaySwapItemsSound
.select_1
	farcall SwitchItemsInBag
	jr .loop

.a_1
	farcall ScrollingMenu_ClearLeftColumn
	call PlaceHollowCursor
	and a
	ret

.b_1
	scf
	ret

.PCItemsMenuData:
	db MENU_BACKUP_TILES
	menu_coords 4, 1, 18, 10
	dw .MenuData2
	db 1 ; default option

.MenuData2:
	db %10110001
	db 4, 10 ; rows/cols?
	db 2 ; horizontal spacing?
	dbw 0, wNumPCItems
	dba PlaceMenuNarrowItemName
	dba PlaceMenuItemQuantity
	dba UpdateItemDescription

PC_DisplayText:
	call MenuTextbox
	jmp ExitMenu

PokeCenterPCText_BootedUpPC:
	; turned on the PC.
	text_farend _PokecenterPCTurnOnText
PokeCenterPCText_AccessWhosePC:
	; Access whose PC?
	text_farend _PokecenterPCWhoseText
PokeCenterPCText_AccessedBillsPC:
	; BILL's PC accessed. #MON Storage System opened.
	text_farend _PokecenterBillsPCText
PokeCenterPCText_AccessedOwnPC:
	; Accessed own PC. Item Storage System opened.
	text_farend _PokecenterPlayersPCText
PokeCenterPCText_AccessedOaksPC:
	; PROF.OAK's PC accessed. #DEX Rating System opened.
	text_farend _PokecenterOaksPCText
PokeCenterPCText_LinkClosed:
	; … Link closed…
	text_farend _PokecenterPCOaksClosedText
