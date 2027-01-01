SilphCo3F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 11,  0, SILPH_CO_2F, 2

	def_coord_events

	def_bg_events
	bg_event  8,  0, BGEVENT_JUMPTEXT, SilphCoElevatorText
	bg_event  4,  3, BGEVENT_JUMPTEXT, SilphCo3FDeptSignText
	bg_event 10,  3, BGEVENT_JUMPTEXT, SilphCo3FDeptSignText
	bg_event  0,  5, BGEVENT_JUMPTEXT, SilphCo3FPhotoText
	bg_event  1,  5, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  5,  0, BGEVENT_JUMPSTD, difficultbookshelf

	def_object_events
	object_event 10,  7, SPRITE_SILPH_EMPLOYEE, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, SilphCo3FSilphEmployeeScript, -1
	object_event  2,  5, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SilphCo3FScientist1Text, -1
	object_event  9,  9, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SilphCo3FScientist2Text, -1
	object_event 14,  5, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, pokemart, MARTTYPE_SILPH, MART_SILPH_CO, -1
	object_event 13,  1, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_COMMAND, jumptextfaceplayer, SilphCo3FOfficerText, -1
	object_event  7,  6, SPRITE_GENTLEMAN, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, SilphCo3FGentlemanText, -1

SilphCo3FSilphEmployeeScript:
	checkevent EVENT_GOT_CHERISH_BALL_FROM_SAFFRON
	iftrue_jumptextfaceplayer .Text2
	faceplayer
	opentext
	writetext .Text1
	promptbutton
	verbosegiveitem CHERISH_BALL, iffalse_endtext
	setevent EVENT_GOT_CHERISH_BALL_FROM_SAFFRON
	jumpthisopenedtext

.Text2:
	text "That's a very rare type of"
	line "# Ball."

	para "Don't waste it!"
	done

.Text1:
	text "I'm from a family of #"
	line "Ball creators."

	para "My father Kurt is teaching"
	line "my daughter"

	para "how to make Apricorn Balls while"
	line "I'm busy working here."

	para "You helped them out in Azalea"
	line "Town? Great!"

	para "I'm glad my Maizie is doing well."

	para "Take this as a thank-you!"
	done

SilphCo3FScientist1Text:
	text "Silph just entered a partnership"
	line "with Devon Corp."

	para "We licensed some of each"
	line "others' products."
	done

SilphCo3FScientist2Text:
	text "# Balls work on the"
	line "same principle"

	para "as the PC Storage System."

	para "#mon are converted into"
	line "digital data"

	para "and reformed in a new location."
	done

SilphCo3FOfficerText:
	text "I can't let you on the upper"
	line "floors,"

	para "even if you are trustworthy."

	para "Sorry, but those are the rules."
	done

SilphCo3FGentlemanText:
	text "I'm visiting from Devon"
	line "Corporation."

	para "We are working together"

	para "to advance # Ball technology"
	line "even further!"
	done

SilphCo3FDeptSignText:
	text "Silph Co. 3F"
	line "# Ball Tech"
	done

SilphCo3FPhotoText:
	text "It's a photo of Silph's Chief."

	para "He looks upset about something."
	done
