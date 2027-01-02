PlayersNeighborsHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, NEW_BARK_TOWN, 3
	warp_event  3,  7, NEW_BARK_TOWN, 3

	def_coord_events

	def_bg_events
	bg_event  5,  1, BGEVENT_READ, InitialRadio

	def_object_events
	object_event  5,  3, SPRITE_MATRON, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, PlayersNeighborText, EVENT_PLAYERS_NEIGHBORS_HOUSE_NEIGHBOR
	object_event  2,  3, SPRITE_BATTLE_GIRL, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, PlayersNeighborsDaughterText, -1
	object_event  5,  4, SPRITE_SCHOOLBOY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, (1 << EVE) | (1 << NITE), 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PlayersNeighborsHusbandText, -1

PlayersNeighborsDaughterText:
	text "Gatomon is a Digivolved #mon."

	para "I was amazed by Prof.Elm's"
	line "findings."

	para "He's so famous for his research"
	line "on #mon Digivolution."

	para "…sigh…"

	para "I wish I could be a researcher"
	line "like him…"
	done

PlayersNeighborsHusbandText:
	text "This town is the farthest"
	line "southeast one in all of Johto."
	done

PlayersNeighborText:
	text "My daughter is adamant about"
	line "becoming Prof. Elm's assistant."

	para "She really loves #mon!"

	para "But then, so do I!"
	done
