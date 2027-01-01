GoldenrodDeptStoreRoof_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, GoldenrodDeptStoreRoofCheckSaleChangeBlock
	callback MAPCALLBACK_OBJECTS, GoldenrodDeptStoreRoofCheckSaleChangeClerk

	def_warp_events
	warp_event 13,  1, GOLDENROD_DEPT_STORE_6F, 3

	def_coord_events

	def_bg_events
	bg_event 15,  3, BGEVENT_RIGHT, Binoculars1
	bg_event 15,  5, BGEVENT_RIGHT, Binoculars2
	bg_event 15,  6, BGEVENT_RIGHT, Binoculars3
	bg_event  3,  0, BGEVENT_UP, PokeDollVendingMachine

	def_object_events
	object_event  2,  1, SPRITE_FAT_GUY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, GoldenrodDeptStoreRoofFisherScript, -1
	object_event 10,  3, SPRITE_POKEFAN_F, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, GoldenrodDeptStoreRoofPokefanFText, -1
	object_event 14,  6, SPRITE_POKEMANIAC, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, GoldenrodDeptStoreRoofSuperNerdScript, EVENT_GOLDENROD_SALE_ON
	object_event  3,  4, SPRITE_SCHOOLGIRL, SPRITEMOVEDATA_WANDER, 1, 1, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, GoldenrodDeptStoreRoofTwinText, EVENT_GOLDENROD_SALE_ON
	object_event  1,  4, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, pokemart, MARTTYPE_ROOFTOP, 0, EVENT_GOLDENROD_SALE_OFF
	object_event  7,  0, SPRITE_POKEFAN_M, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, PAL_NPC_BROWN, OBJECTTYPE_COMMAND, jumptextfaceplayer, GoldenrodDeptStoreRoofPokefanMText, EVENT_GOLDENROD_SALE_OFF
	object_event  5,  3, SPRITE_TEACHER, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, GoldenrodDeptStoreRoofTeacherText, EVENT_GOLDENROD_SALE_OFF
	object_event  1,  6, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, GoldenrodDeptStoreRoofBugCatcherText, EVENT_GOLDENROD_SALE_OFF

GoldenrodDeptStoreRoofCheckSaleChangeBlock:
	checkflag ENGINE_GOLDENROD_DEPT_STORE_SALE_IS_ON
	iftruefwd .ChangeBlock
	endcallback

.ChangeBlock:
	changeblock 0, 2, $3f
	changeblock 0, 4, $f
	endcallback

GoldenrodDeptStoreRoofCheckSaleChangeClerk:
	checkflag ENGINE_GOLDENROD_DEPT_STORE_SALE_IS_ON
	iftruefwd .ChangeClerk
	setevent EVENT_GOLDENROD_SALE_OFF
	clearevent EVENT_GOLDENROD_SALE_ON
	endcallback

.ChangeClerk:
	clearevent EVENT_GOLDENROD_SALE_OFF
	setevent EVENT_GOLDENROD_SALE_ON
	endcallback

GoldenrodDeptStoreRoofFisherScript:
	faceplayer
	opentext
	checkevent EVENT_DECO_VOLTORB_DOLL
	iftruefwd .AlreadyGotVoltorbDoll
	writetext GoldenrodDeptStoreRoofFisherText
	waitbutton
	writetext GoldenrodDeptStoreRoofFisherDuplicateText
	waitbutton
	setevent EVENT_DECO_VOLTORB_DOLL
	writetext GotVoltorbDollText
	playsound SFX_ITEM
	pause 60
	promptbutton
	writetext VoltorbDollSentText
	waitbutton
.AlreadyGotVoltorbDoll
	writetext GoldenrodDeptStoreRoofFisherCatchEmAllText
	waitbutton
	closetext
	turnobject LAST_TALKED, UP
	end

GoldenrodDeptStoreRoofSuperNerdScript:
	showtext GoldenrodDeptStoreRoofSuperNerdOhWowText
	faceplayer
	showtext GoldenrodDeptStoreRoofSuperNerdQuitBotheringMeText
	turnobject LAST_TALKED, RIGHT
	end

Binoculars1:
	jumpthistext

	text "These binoculars let me see"
	line "far away."

	para "Maybe I can see my own house."

	para "Is it the one with the"
	line "green roof?"
	done

Binoculars2:
	jumpthistext

	text "Hey! Some trainers are battling"
	line "on the road!"

	para "A #mon fired a flurry"
	line "of leaves!"

	para "That makes me feel like battling"
	line "right now!"
	done

Binoculars3:
	jumpthistext

	text "A Fisher caught a lot of"
	line "Swimmon…"

	para "They're Splashing at the"
	line "same time!"

	para "Look at the water going"
	line "everywhere!"
	done

PokeDollVendingMachine:
	opentext
	writetext PokeDollVendingMachineText
	special PlaceMoneyTopRight
.Start:
	loadmenu .MenuData
	verticalmenu
	closewindow
	ifequalfwd $1, .JigglypuffDoll
	ifequalfwd $2, .DittoDoll
	ifequalfwd $3, .MeowthDoll
	endtext

.JigglypuffDoll:
	checkmoney YOUR_MONEY, 2400
	ifequalfwd HAVE_LESS, .NotEnoughMoney
	checkevent EVENT_DECO_JIGGLYPUFF_DOLL
	iftruefwd .AlreadyBought
	takemoney YOUR_MONEY, 2400
	setevent EVENT_DECO_JIGGLYPUFF_DOLL
	writetext BoughtJigglypuffDollText
	playsound SFX_TRANSACTION
	special PlaceMoneyTopRight
	waitbutton
	writetext JigglypuffDollSentText
	waitbutton
	sjump .Start

.DittoDoll:
	checkmoney YOUR_MONEY, 2400
	ifequalfwd HAVE_LESS, .NotEnoughMoney
	checkevent EVENT_DECO_DITTO_DOLL
	iftruefwd .AlreadyBought
	takemoney YOUR_MONEY, 2400
	setevent EVENT_DECO_DITTO_DOLL
	writetext BoughtDittoDollText
	playsound SFX_TRANSACTION
	special PlaceMoneyTopRight
	waitbutton
	writetext DittoDollSentText
	waitbutton
	sjump .Start

.MeowthDoll:
	checkmoney YOUR_MONEY, 2400
	ifequalfwd HAVE_LESS, .NotEnoughMoney
	checkevent EVENT_DECO_MEOWTH_DOLL
	iftruefwd .AlreadyBought
	takemoney YOUR_MONEY, 2400
	setevent EVENT_DECO_MEOWTH_DOLL
	writetext BoughtMeowthDollText
	playsound SFX_TRANSACTION
	special PlaceMoneyTopRight
	waitbutton
	writetext MeowthDollSentText
	waitbutton
	sjump .Start

.NotEnoughMoney:
	writetext PokeDollVendingMachineNoMoneyText
	waitbutton
	sjump .Start

.AlreadyBought:
	writetext PokeDollVendingMachineAlreadyBoughtText
	waitbutton
	sjump .Start

.MenuData:
	db MENU_BACKUP_TILES
	menu_coords 0, 2, 19, 11
	dw .MenuData2
	db 1 ; default option

.MenuData2:
	db $80 ; flags
	db 4 ; items
	db "Candlemon   ¥2400@"
	db "Ditto       ¥2400@"
	db "Gabumon     ¥2400@"
	db "Cancel@"

GoldenrodDeptStoreRoofPokefanFText:
	text "Whew, I'm tired."

	para "I sometimes come up to"
	line "the rooftop"

	para "to take a break from shopping."
	done

GoldenrodDeptStoreRoofFisherText:
	text "Pardon? Who says an adult can't"
	line "get into this?"

	para "I'm going to be back every day"
	line "to collect all the dolls!"
	done

GoldenrodDeptStoreRoofFisherDuplicateText:
	text "This one is a duplicate. Here,"
	line "you can have it."
	done

GotVoltorbDollText:
	text "<PLAYER> received Keramon Doll."
	done

VoltorbDollSentText:
	text "Keramon Doll was sent home."
	done

GoldenrodDeptStoreRoofFisherCatchEmAllText:
	text "I heard there are 30 kinds"
	line "of dolls."
	done

GoldenrodDeptStoreRoofTwinText:
	text "They have bargain sales here"
	line "every so often."
	done

GoldenrodDeptStoreRoofSuperNerdOhWowText:
	text "Oh, wow!"
	done

GoldenrodDeptStoreRoofSuperNerdQuitBotheringMeText:
	text "Will you quit bothering me?"
	done

GoldenrodDeptStoreRoofPokefanMText:
	text "There's something I really want,"

	para "but I don't have the necessary"
	line "cash…"

	para "Maybe I'll sell off the Berries"
	line "I've collected…"
	done

GoldenrodDeptStoreRoofTeacherText:
	text "Oh, everything is so cheap!"

	para "I bought so much, my Bag's"
	line "crammed!"
	done

GoldenrodDeptStoreRoofBugCatcherText:
	text "My #mon always get paralyzed"
	line "or poisoned"

	para "when the chips are down…"

	para "So I came to buy some Full Heal."

	para "I wonder if there's any left?"
	done




PokeDollVendingMachineText:
	text "A vending machine for"
	line "#mon dolls!"
	done

PokeDollVendingMachineNoMoneyText:
	text "It costs too much!"
	done

PokeDollVendingMachineAlreadyBoughtText:
	text "It's a duplicate!"
	done

BoughtJigglypuffDollText:
	text "<PLAYER> bought Candlemon"
	line "Doll."
	done

JigglypuffDollSentText:
	text "Candlemon Doll was sent home."
	done

BoughtDittoDollText:
	text "<PLAYER> bought Ditto Doll."
	done

DittoDollSentText:
	text "Ditto Doll was sent home."
	done

BoughtMeowthDollText:
	text "<PLAYER> bought Gabumon Doll."
	done

MeowthDollSentText:
	text "Gabumon Doll was sent home."
	done
