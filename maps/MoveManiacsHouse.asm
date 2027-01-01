MoveManiacsHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, CIANWOOD_CITY, 7
	warp_event  3,  7, CIANWOOD_CITY, 7

	def_coord_events

	def_bg_events
	bg_event  7,  1, BGEVENT_JUMPSTD, magazinebookshelf

	def_object_events
	object_event  2,  3, SPRITE_COSPLAYER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, MoveReminderScript, -1

MoveReminderScript:
	faceplayer
	opentext
	writetext MoveReminderIntroText
	waitbutton
	checkitem GOLD_LEAF
	iffalsefwd .no_gold_leaf
	writetext MoveReminderPromptText
	yesorno
	iffalsefwd .refused
	setval NO_MOVE ; to toggle move relearner
	writetext MoveReminderWhichMonText
	waitbutton
	special Special_MoveTutor
	ifequalfwd $0, .teach_move
.refused
	jumpopenedtext MoveReminderCancelText

.no_gold_leaf
	jumpopenedtext MoveReminderNoGoldLeafText

.teach_move
	takeitem GOLD_LEAF
	jumpopenedtext MoveReminderCancelText

MoveReminderIntroText::
	text "Me? I'm the Move Maniac."

	para "I'll make your #mon remember"
	line "a move"

	para "if you'll trade me a Gold Leaf!"
	done

MoveReminderPromptText::
	text "Do you want me to teach one of"
	line "your #mon a move?"
	done

MoveReminderWhichMonText::
	text "Yay! Which #mon needs"
	line "tutoring?"
	done

MoveReminderNoGoldLeafText::
	text "Huh? You don't have any"
	line "Gold Leaves."

	para "Sometimes you can find them on"
	line "wild Lalamon."
	done

MoveReminderNoMovesText::
	text "Sorry… There isn't any move I"
	line "can make that #mon remember."
	prompt

MoveReminderCancelText::
	text "If your #mon needs to learn"
	line "a move,"

	para "come back with a Gold Leaf!"
	done
