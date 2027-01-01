MahoganyPokeCenter1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  5,  7, MAHOGANY_TOWN, 4
	warp_event  6,  7, MAHOGANY_TOWN, 4
	warp_event  0,  7, POKECENTER_2F, 1

	def_coord_events

	def_bg_events
	bg_event 10,  1, BGEVENT_READ, PokemonJournalPryceScript

	def_object_events
	pc_nurse_event  5, 1
	object_event  9,  4, SPRITE_POKEFAN_M, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, MahoganyPokeCenter1FPokefanmText, -1
	object_event  1,  3, SPRITE_CAMPER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, MahoganyPokeCenter1FYoungsterText, -1
	object_event  2,  3, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, MahoganyPokeCenter1FCooltrainerfText, -1

PokemonJournalPryceScript:
	setflag ENGINE_READ_PRYCE_JOURNAL
	jumpthistext

	text "#mon Journal"

	para "Special Feature: Leader Pryce!"

	para "Pryce's middle name is Willow."

	para "His fighting style is said to be"
	line "as flexible"

	para "as a willow tree in winter,"

	para "which has earned him the"
	line "nickname “the winter trainer”."
	done

MahoganyPokeCenter1FPokefanmText:
	text "What's this? Team Rocket has"
	line "come back?"

	para "I saw some men in black at Lake"
	line "of Rage…"
	done

MahoganyPokeCenter1FYoungsterText:
	text "I stop my #mon from evolving"
	line "too early."

	para "I make them learn certain moves"
	line "before I let them evolve."
	done

MahoganyPokeCenter1FCooltrainerfText:
	text "#mon do become stronger"
	line "when they evolve,"

	para "but they also learn moves"
	line "more slowly."
	done
