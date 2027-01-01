ElmsHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7,  4, NEW_BARK_TOWN, 5
	warp_event  7,  5, NEW_BARK_TOWN, 5

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_JUMPTEXT, ElmsHouseFridgeText
	bg_event  6,  1, BGEVENT_JUMPTEXT, ElmsHousePCText
	bg_event  7,  1, BGEVENT_JUMPSTD, difficultbookshelf

	def_object_events
	object_event  1,  5, SPRITE_POKEFAN_F, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, ElmsWifeText, -1
	object_event  4,  5, SPRITE_CHILD, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_BROWN, OBJECTTYPE_COMMAND, jumptextfaceplayer, ElmsSonText, -1

ElmsWifeText:
	text "Hi, <PLAYER>! My husband's"
	line "always so busy--I hope he's OK."

	para "When he's caught up in his"
	line "#mon research,"

	para "he even forgets to eat."
	done

ElmsSonText:
	text "When I grow up, I'm going to"
	line "help my dad!"

	para "I'm going to be a great"
	line "#mon professor!"
	done

ElmsHouseFridgeText:
	text "There's some food here. This"
	line "must be for #mon."
	done

ElmsHousePCText:
	text "#mon. Where do they"
	line "come from?"

	para "Where are they going?"

	para "Why has no one ever witnessed"
	line "a #mon's birth?"

	para "I want to know! I will dedicate"
	line "my life to the study of #mon!"

	para "…"

	para "It's a part of Prof.Elm's"
	line "research papers."
	done
