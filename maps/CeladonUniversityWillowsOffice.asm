CeladonUniversityWillowsOffice_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  5, CELADON_UNIVERSITY_2F, 3
	warp_event  4,  5, CELADON_UNIVERSITY_2F, 3

	def_coord_events

	def_bg_events
	bg_event  0,  0, BGEVENT_JUMPTEXT, CeladonUniversityWillowsOfficeBlackboardText
	bg_event  1,  0, BGEVENT_JUMPTEXT, CeladonUniversityWillowsOfficeBlackboardText
	bg_event  2,  1, BGEVENT_JUMPTEXT, CeladonUniversityWillowsOfficeBookshelf1Text
	bg_event  3,  1, BGEVENT_JUMPTEXT, CeladonUniversityWillowsOfficeBookshelf2Text
	bg_event  5,  2, BGEVENT_RIGHT, CeladonUniversityWillowsOfficeComputer

	def_object_events
	object_event  0,  2, SPRITE_WILLOW, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityWillowsOfficeWillowText, -1
	object_event  4,  3, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityWillowsOfficeScientistText, -1

CeladonUniversityWillowsOfficeWillowText:
	text "Hello there!"
	line "I am Prof.Willow."

	para "I supervise Candela, Blanche,"

	para "and Spark in their teaching"
	line "and research."

	para "You may run into them"
	line "in classes."

	para "I also study #mon habitats"
	line "and distribution."

	para "I'm very busy, but my excellent"
	line "assistants help get work done."
	done

CeladonUniversityWillowsOfficeScientistText:
	text "I get to work as Prof.Willow's"
	line "aide!"

	para "I'm cataloguing my observations"
	line "of Route 7."

	para "Today I saw 42 Gabumon and"
	line "37 Angemon…"
	cont "and one Fanbeemon!"
	done

CeladonUniversityWillowsOfficeBlackboardText:
	text "Someone wrote “DO NOT ERASE”"

	para "with an arrow toward an"
	line "illegible scrawl…"
	done

CeladonUniversityWillowsOfficeBookshelf1Text:
	text "It's a book about ecological"
	line "niches"

	para "and how #mon fit within"
	line "their environments."
	done

CeladonUniversityWillowsOfficeBookshelf2Text:
	text "It's a promotional flyer for the"
	line "Safari Zone."

	para "Lots of exotic-looking #mon"
	line "adorn it."
	done

CeladonUniversityWillowsOfficeComputer:
	jumpthistext

	text "“#mon Transfer System” is on"
	line "the screen."
	done
