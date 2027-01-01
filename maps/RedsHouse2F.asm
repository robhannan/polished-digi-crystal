RedsHouse2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7,  0, REDS_HOUSE_1F, 3

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_JUMPTEXT, RedsHouse2FPCText
	bg_event  3,  5, BGEVENT_JUMPTEXT, RedsHouse2FSNESText
	bg_event  4,  1, BGEVENT_READ, PokemonJournalProfOakScript
	bg_event  5,  1, BGEVENT_READ, PokemonJournalProfOakScript

	def_object_events

PokemonJournalProfOakScript:
	setflag ENGINE_READ_PROF_OAK_JOURNAL
	jumpthistext

	text "#mon Journal"

	para "Special Feature: #mon"
	line "Prof.Oak!"

	para "Samuel Oak's grandchildren, Blue"
	line "and Daisy,"

	para "live near his lab in Pallet Town."

	para "His cousin Samson is rumored to"
	line "live in the far-off Alola region."
	done

RedsHouse2FPCText:
	text "It looks like it hasn't been used"
	line "in a long time…"
	done

RedsHouse2FSNESText:
	text "<PLAYER> played the SNES."

	para "Better get going--no time"
	line "to lose!"
	done
