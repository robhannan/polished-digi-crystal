WarmBeachHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, WARM_BEACH, 3
	warp_event  3,  7, WARM_BEACH, 3

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  3, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, WarmBeachHouseGrampsText, -1
	object_event  5,  3, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, WarmBeachHouseGrannyText, -1
	object_event  3,  3, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, WarmBeachHouseBookScript, -1

WarmBeachHouseGrampsText:
	text "TODO"
	done

WarmBeachHouseGrannyText:
	text "TODO"
	done

WarmBeachHouseBookScript:
	opentext
	writetext .Text0
	yesorno
	iffalse_endtext
	writetext .Text1
	yesorno
	iffalse_endtext
	writetext .Text2
	yesorno
	iffalse_endtext
	jumpthisopenedtext

	text "From the trio of islands, ancient"
	line "spheres shall you take."

	para "For between life and death, all"
	line "the difference you'll make."

	para "Climb to the shrine to right"
	line "what is wrong,"

	para "and the world shall be healed"
	line "by the guardian's song…"
	done

.Text0:
	text "The Shamouti Prophecy"

	para "Want to read it?"
	done

.Text1:
	text "Disturb not the harmony of fire,"
	line "ice, or lightning, lest these"

	para "titans wreak destruction upon"
	line "the world in which they clash."

	para "Though the water's great"
	line "guardian shall arise"

	para "to quell the fighting, alone its"
	line "song will fail,"

	para "and thus the earth shall turn"
	line "to ash."

	para "Keep reading?"
	done

.Text2:
	text "O Chosen One, into thine hands"
	line "bring together all three."

	para "Their treasures combined tame"
	line "the beast of the sea."

	para "Keep reading?"
	done
