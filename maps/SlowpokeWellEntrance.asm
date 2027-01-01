SlowpokeWellEntrance_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 11,  7, AZALEA_TOWN, 6
	warp_event  7,  5, SLOWPOKE_WELL_B1F, 1

	def_coord_events

	def_bg_events
	bg_event  6, 13, BGEVENT_ITEM + SUPER_POTION, EVENT_SLOWPOKE_WELL_ENTRANCE_HIDDEN_SUPER_POTION

	def_object_events
	object_event  8,  9, SPRITE_KURT, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SlowpokeWellEntranceKurtText, EVENT_SLOWPOKE_WELL_KURT

SlowpokeWellEntranceKurtText:
	text "Kurt: Hey there, <PLAYER>!"

	para "The guard up top took off when"
	line "I shouted at him."

	para "But then I took a tumble down"
	line "the well."

	para "I slammed down hard on my"
	line "back, so I can't move."

	para "Rats! If I were fit, my #mon"
	line "would've punished them…"

	para "Ah, it can't be helped."

	para "<PLAYER>, show them how gutsy"
	line "you are in my place!"
	done
