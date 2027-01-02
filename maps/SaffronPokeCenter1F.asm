SaffronPokeCenter1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  5,  7, SAFFRON_CITY, 4
	warp_event  6,  7, SAFFRON_CITY, 4
	warp_event  0,  7, POKECENTER_2F, 1

	def_coord_events

	def_bg_events
	bg_event 10,  1, BGEVENT_READ, PokemonJournalSabrinaScript

	def_object_events
	pc_nurse_event  5, 1
	object_event 11,  5, SPRITE_FIREBREATHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, SaffronPokeCenter1FFisherScript, -1
	object_event  2,  4, SPRITE_TEACHER, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronPokeCenter1FTeacherText, -1
	object_event  8,  4, SPRITE_BIRD_KEEPER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronPokeCenter1FYoungsterText, -1

PokemonJournalSabrinaScript:
	setflag ENGINE_READ_SABRINA_JOURNAL
	jumpthistext

	text "#mon Journal"

	para "Special Feature: Chosen Child"
	line "Kari!"

	para "Kari is rarely seen without her"
	line "camera."

	para "She says she wants to be a"
	line "teacher one day."
	done

SaffronPokeCenter1FFisherScript:
	checkevent EVENT_RESTORED_POWER_TO_KANTO
	iftrue_jumptextfaceplayer .Text2
	jumpthistextfaceplayer

	text "I just happened to come through"
	line "Rock Tunnel."

	para "There was some commotion at"
	line "the Power Plant."
	done

.Text2:
	text "Caves collapse easily."

	para "Several caves have disappeared"
	line "in the past few years,"

	para "like the one outside Cerulean."

	para "As a pro Hiker, that's common"
	line "knowledge."
	done

SaffronPokeCenter1FTeacherText:
	text "What are Johto's #mon"
	line "Centers like?"

	para "…Oh, I see."

	para "So they're not much different"
	line "from the ones in Kanto."

	para "I can go to Johto without"
	line "worrying, then!"
	done

SaffronPokeCenter1FYoungsterText:
	text "Silph Co.'s Head Office and the"
	line "Magnet Train Station--they're"

	para "the places to see in Saffron."
	done
