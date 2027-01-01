Route1617Gate2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7,  7, ROUTE_16_17_GATE_2F, -1

	def_coord_events

	def_bg_events
	bg_event  1,  2, BGEVENT_UP, Route1617Gate2FBinoculars1
	bg_event  6,  2, BGEVENT_UP, Route1617Gate2FBinoculars2

	def_object_events
	object_event 2, 5, SPRITE_PSYCHIC, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route1617Gate2FPsychicScript, -1

Route1617Gate2FPsychicScript:
	faceplayer
	opentext
	checkevent EVENT_LISTENED_TO_TRICK_ROOM_INTRO
	iftruefwd Route1617Gate2FTutorTrickRoomScript
	writetext Route1617Gate2FPsychicText
	waitbutton
	setevent EVENT_LISTENED_TO_TRICK_ROOM_INTRO
Route1617Gate2FTutorTrickRoomScript:
	writetext Text_Route1617Gate2FTutorTrickRoom
	waitbutton
	checkitem SILVER_LEAF
	iffalsefwd .NoSilverLeaf
	writetext Text_Route1617Gate2FTutorQuestion
	yesorno
	iffalsefwd .TutorRefused
	setval TRICK_ROOM
	writetext ClearText
	special Special_MoveTutor
	ifequalfwd $0, .TeachMove
.TutorRefused
	jumpthisopenedtext

	text "What a pity."
	done

.NoSilverLeaf
	jumpthisopenedtext

	text "But I'll need a Silver Leaf first,"
	line "so come back when you get one."
	done

.TeachMove
	takeitem SILVER_LEAF
	jumpthisopenedtext

	text "My technique is pretty clever,"
	line "don't you think?"
	done

Route1617Gate2FBinoculars1:
	jumpthistext

	text "Looked into the binoculars."

	para "It's Celadon Dept. Store!"
	done

Route1617Gate2FBinoculars2:
	jumpthistext

	text "Looked into the binoculars."

	para "There's a long path over water!"
	done

Route1617Gate2FPsychicText:
	text "There's a Psychic not far from"
	line "here who has the power"

	para "to change his surroundings in a"
	line "#mon battle."

	para "He's an inspiration of mine,"

	para "so I've worked on my own"
	line "technique."
	done

Text_Route1617Gate2FTutorTrickRoom:
	text "I can teach your #mon the"
	line "move Trick Room."

	para "This will let slower #mon"
	line "outspeed faster ones for a time."
	done

Text_Route1617Gate2FTutorQuestion:
	text "Is a Silver Leaf a fair price?"
	done
