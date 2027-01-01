VioletNicknameSpeechHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, VIOLET_CITY, 4
	warp_event  4,  7, VIOLET_CITY, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  3, SPRITE_POKEFAN_F, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, VioletNicknameSpeechHouseTeacherText, -1
	object_event  6,  4, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, VioletNicknameSpeechHouseLassText, -1
	object_event  5,  2, SPRITE_EEVEE, SPRITEMOVEDATA_WANDER, 1, 1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, VioletNicknameSpeechHouseBirdScript, -1
	object_event  0,  2, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_UP, 0, 0, (1 << EVE) | (1 << NITE), PAL_NPC_PURPLE, OBJECTTYPE_COMMAND, jumptextfaceplayer, VioletNicknameSpeechHouseGrampsText, -1

VioletNicknameSpeechHouseBirdScript:
	faceplayer
	showcrytext VioletNicknameSpeechHouseBirdText, EEVEE
	end

VioletNicknameSpeechHouseTeacherText:
	text "She uses the names of her"
	line "favorite things to eat."

	para "For the nicknames she gives to"
	line "her #mon, I mean."
	done

VioletNicknameSpeechHouseLassText:
	text "I call my Eevee Strawberry!"
	done

VioletNicknameSpeechHouseGrampsText:
	text "The Zephyr Badge is named"
	line "after an ancient god"

	para "of the west wind."

	para "Very fitting for a Flying-type"
	line "Gym."
	done

VioletNicknameSpeechHouseBirdText:
	text "Strawberry: Vui!"
	done
