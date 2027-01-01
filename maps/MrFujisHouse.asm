MrFujisHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, LAVENDER_TOWN, 2
	warp_event  3,  7, LAVENDER_TOWN, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  4,  1, SPRITE_POKEMANIAC, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, MrFujisHouseSuperNerdText, -1
	object_event  3,  4, SPRITE_CUTE_GIRL, SPRITEMOVEDATA_WANDER, 1, 1, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, MrFujisHouseLassText, -1
	pokemon_event  8,  4, PATAMON, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_WHITE_YELLOW, MrFujisPsyduckText, -1
	pokemon_event  5,  5, TENTOMON, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_WHITE_PURPLE, MrFujisNidorinoText, -1
	pokemon_event  1,  3, WORMMON, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_TAN_BROWN, MrFujisPidgeyText, -1

MrFujisHouseSuperNerdText:
	text "Mr.Fuji does live here, but he's"
	line "not home now."

	para "He might be at the House"
	line "of Souls."
	done

MrFujisHouseLassText:
	text "Some cold-hearted people stop"
	line "caring for their #mon."

	para "Grandpa takes in the poor"
	line "homeless #mon"

	para "and takes care of them."
	done

MrFujisPsyduckText:
	text "Patamon: Gu-guwa?"
	done

MrFujisNidorinoText:
	text "Tentomon: Gyun!"
	done

MrFujisPidgeyText:
	text "Wormmon: Pijji!"
	done
