Route10PokeCenter1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  5,  7, ROUTE_10_NORTH, 1
	warp_event  6,  7, ROUTE_10_NORTH, 1
	warp_event  0,  7, POKECENTER_2F, 1

	def_coord_events

	def_bg_events
	bg_event 10,  1, BGEVENT_READ, PokemonJournalAgathaScript

	def_object_events
	pc_nurse_event  5, 1
	object_event  8,  2, SPRITE_GYM_GUY, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, Route10PokeCenter1FGymGuyScript, -1
	object_event  9,  4, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route10PokeCenter1FGentlemanText, -1
	object_event  2,  3, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route10PokeCenter1FCooltrainerfText, -1

PokemonJournalAgathaScript:
	setflag ENGINE_READ_AGATHA_JOURNAL
	jumpthistext

	text "#mon Journal"

	para "Special Feature: Ex-Elite Agatha!"

	para "In their youth, Agatha and Prof."
	line "Oak were rivals who vied"

	para "for supremacy as trainers."
	done

Route10PokeCenter1FGymGuyScript:
	checkevent EVENT_RESTORED_POWER_TO_KANTO
	iftrue_jumptextfaceplayer .Text2
	jumpthistextfaceplayer

	text "The Power Plant's Manager"
	line "is looking"

	para "for a strong #mon trainer."

	para "He needs help getting back"
	line "something that was stolen."
	done

.Text2:
	text "I hear Team Rocket got back"
	line "together in Johto"

	para "but fell apart right away."

	para "I didn't know anything"
	line "about that."
	done

Route10PokeCenter1FGentlemanText:
	text "A #mon Center near a cave?"

	para "That's mighty convenient."
	done

Route10PokeCenter1FCooltrainerfText:
	text "When you go outside, you can"
	line "see the roof of a big building."

	para "That's the Power Plant."
	done
