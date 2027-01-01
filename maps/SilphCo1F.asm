SilphCo1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, .SilphCo1FMoveOfficerCallback

	def_warp_events
	warp_event  2,  9, SAFFRON_CITY, 7
	warp_event  3,  9, SAFFRON_CITY, 21
	warp_event 13,  0, SILPH_CO_2F, 1

	def_coord_events

	def_bg_events
	bg_event  8,  0, BGEVENT_JUMPTEXT, SilphCoElevatorText

	def_object_events
	object_event 13,  1, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, SilphCoOfficerScript, -1
	object_event  4,  2, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_COMMAND, jumptextfaceplayer, SilphCoReceptionistText, -1
	object_event 11,  3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BROWN, OBJECTTYPE_COMMAND, jumptextfaceplayer, SilphCo1FGentlemanText, -1
	object_event  8,  4, SPRITE_BATTLE_GIRL, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, SilphCo1FCooltrainerfText, -1

	object_const_def
	const SILPHCO1F_OFFICER

.SilphCo1FMoveOfficerCallback:
	checkevent EVENT_RESTORED_POWER_TO_KANTO
	iffalsefwd .Nothing
	moveobject SILPHCO1F_OFFICER, 14, 1
.Nothing
	endcallback

SilphCoOfficerScript:
	faceplayer
	opentext
	checkevent EVENT_RESTORED_POWER_TO_KANTO
	iftruefwd .OfficerScriptAfterPowerRestored
	jumpthisopenedtext

	text "Only employees are permitted to"
	line "go upstairs."

	para "The main power isn't working,"

	para "and the CEO wants high security"
	line "in case of an emergency."

	para "We learned our lesson about"
	line "that three years ago."
	done

.OfficerScriptAfterPowerRestored
	jumpthisopenedtext

	text "You're responsible for restoring"
	line "the power supply?"

	para "Thank you! Now R&D can"
	line "continue."

	para "Feel free to take a tour"
	line "upstairs."
	done

SilphCoReceptionistText:
	text "Welcome. This is Silph Co.'s Head"
	line "Office Building."
	done


SilphCo1FGentlemanText:
	text "I have an appointment with the"
	line "chief engineer here at Silph Co."
	done

SilphCo1FCooltrainerfText:
	text "I'm trying to pluck up the"
	line "courage"

	para "to ask the receptionist out on"
	line "a date."

	para "Just as soon as she's done"
	line "answering her mail…"
	done

SilphCoElevatorText:
	text "Out Of Order"
	done
