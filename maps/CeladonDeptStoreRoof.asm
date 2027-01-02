CeladonDeptStoreRoof_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 17,  2, CELADON_DEPT_STORE_5F, 2

	def_coord_events

	def_bg_events
	bg_event 16,  2, BGEVENT_JUMPTEXT, CeladonDeptStoreRoofDirectoryText

	def_object_events
	object_event 13,  2, SPRITE_POKEMANIAC, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonDeptStoreRoofSuperNerdText, -1
	object_event 16,  5, SPRITE_SCHOOLBOY, SPRITEMOVEDATA_WANDER, 1, 2, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonDeptStoreRoofYoungsterText, -1
	object_event  5,  3, SPRITE_GAMEBOY_KID, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, CeladonDeptStoreRoofGameboyKid1Script, -1
	object_event  8,  2, SPRITE_GAMER_GIRL, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, CeladonDeptStoreRoofGameboyKid2Script, -1

CeladonDeptStoreRoofGameboyKid1Script:
	showtextfaceplayer .Text
	turnobject LAST_TALKED, DOWN
	end

.Text:
	text "I traded my #mon while it was"
	line "holding a Metal Coat."
	done

CeladonDeptStoreRoofGameboyKid2Script:
	showtextfaceplayer .Text
	turnobject LAST_TALKED, DOWN
	end

.Text:
	text "Yay! I'm finally getting"
	line "a Porymon!"

	para "I'm no good at the slots, so I"
	line "could never get enough coins…"

	para "I'll raise it well and see what it"
	line "Digivolves into!"
	done

CeladonDeptStoreRoofSuperNerdText:
	text "A vending machine with a"
	line "prize roulette…"

	para "You never see those anymore."
	done

CeladonDeptStoreRoofYoungsterText:
	text "I can play games on the"
	line "third floor,"

	para "then come here when I"
	line "get thirsty!"

	para "This store is great!"
	done

CeladonDeptStoreRoofDirectoryText:
	text "6F: Rooftop Square"
	line "Vending Machines"
	done
