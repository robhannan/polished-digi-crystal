EcruteakLugiaSpeechHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, ECRUTEAK_CITY, 7
	warp_event  4,  7, ECRUTEAK_CITY, 7

	def_coord_events

	def_bg_events
	bg_event  2,  1, BGEVENT_JUMPSTD, radio2

	def_object_events
	object_event  2,  3, SPRITE_GRAMPS, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, EcruteakLugiaSpeechHouseGrampsText, -1
	object_event  5,  4, SPRITE_SCHOOLBOY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, EcruteakLugiaSpeechHouseYoungsterText, -1

EcruteakLugiaSpeechHouseGrampsText:
	text "This happened when I"
	line "was young."

	para "The sky suddenly turned black."

	para "A giant flying #mon was"
	line "blocking out the sun."

	para "I wonder what that #mon"
	line "was?"

	para "It was like a bird and a dragon."
	done

EcruteakLugiaSpeechHouseYoungsterText:
	text "Is there really a #mon"
	line "that big?"

	para "If it exists, it must be"
	line "powerful."
	done
