ViridianNicknameSpeechHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, VIRIDIAN_CITY, 2
	warp_event  3,  7, VIRIDIAN_CITY, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  4, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianNicknameSpeechHousePokefanMText, -1
	object_event  5,  4, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianNicknameSpeechHouseLassText, -1
	pokemon_event  5,  2, POROMON, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_WHITE_BROWN, HootyText, -1
	pokemon_event  6,  3, MOTIMON, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_WHITE_PURPLE, RatteyText, -1

ViridianNicknameSpeechHousePokefanMText:
	text "Do you put a lot of thought into"
	line "naming your #mon?"

	para "Giving them good nicknames"
	line "adds"

	para "to the fun of trading with"
	line "others."
	done

ViridianNicknameSpeechHouseLassText:
	text "They're Hooty--a Poromon--and"
	line "Rattey--a Motimon."
	done

HootyText:
	text "Hooty: Hoot!"
	done

RatteyText:
	text "Rattey: Kikiii!"
	done
