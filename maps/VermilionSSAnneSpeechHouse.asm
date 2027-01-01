VermilionSSAnneSpeechHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, VERMILION_CITY, 14
	warp_event  3,  7, VERMILION_CITY, 14

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  3, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_RIGHT, 1, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_COMMAND, jumptextfaceplayer, VermilionSSAnneSpeechHouseGrampsText, -1
	object_event  5,  4, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_LEFT, 1, 0, -1, PAL_NPC_PURPLE, OBJECTTYPE_COMMAND, jumptextfaceplayer, VermilionSSAnneSpeechHouseBeautyText, -1

VermilionSSAnneSpeechHouseGrampsText:
	text "Once a year,"

	para "a cruise ship named the S.S.Anne"
	line "used to dock here in Vermilion."

	para "That is, until one year, when"
	line "tragedy struck."

	para "Something went wrong and the"
	line "ship sank deep into the ocean,"

	para "never to be seen again."
	done

VermilionSSAnneSpeechHouseBeautyText:
	text "I've seen a model of the"
	line "S.S.Anne"

	para "in an Oceanic Museum far away."
	done
