Route38EcruteakGate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  0,  4, ROUTE_38, 1
	warp_event  0,  5, ROUTE_38, 2
	warp_event  9,  4, ECRUTEAK_CITY, 14
	warp_event  9,  5, ECRUTEAK_CITY, 15

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route38EcruteakGateOfficerText, -1
	object_event  8,  3, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ProfOaksAide2Script, -1

ProfOaksAide2Script:
	faceplayer
	opentext
	checkevent EVENT_GOT_LINKING_CORD_FROM_PROF_OAKS_AIDE
	iftruefwd .Explain
	writetext ProfOaksAide2HiText
	waitbutton
	setval16 30
	special CountCaught
	iftruefwd .HereYouGo
.UhOh
	jumpopenedtext ProfOaksAide2UhOhText

.HereYouGo
	writetext ProfOaksAide2HereYouGoText
	waitbutton
	verbosegiveitem LINKING_CORD, iffalsefwd .NoRoom
	setevent EVENT_GOT_LINKING_CORD_FROM_PROF_OAKS_AIDE
.Explain
	jumpthisopenedtext

	text "That Linking Cord gives certain"
	line "#mon a sense of connection"

	para "that may help them Digivolve."

	para "Use it to complete the Digivice!"
	done

.NoRoom
	jumpthisopenedtext

	text "Oh! I see you don't have any"
	line "room for this."
	done

Route38EcruteakGateOfficerText:
	text "Where did you say you're from?"

	para "New Bark Town?"

	para "Prof.Elm lives over there, right?"

	para "You've come a long way to"
	line "get here."
	done

ProfOaksAide2HiText:
	text "Hello there! I'm Prof.Oak's aide."

	para "If you caught 30 kinds"
	line "of #mon,"

	para "I'm supposed to give you"
	line "an item."

	para "So, <PLAYER>, have you caught"
	line "at least 30 kinds of #mon?"
	done

ProfOaksAide2UhOhText:
	text "Let's see…"
	line "Uh-oh!"

	para "You've only caught "
	text_decimal wTempDexOwn, 2, 3
	text " kinds"
	line "of #mon."

	para "Come back and see me when you"
	line "catch 30 kinds."
	done

ProfOaksAide2HereYouGoText:
	text "Let's see…"
	line "Great job!"

	para "You've caught "
	text_decimal wTempDexOwn, 2, 3
	text " kinds"
	line "of #mon."

	para "Congratulations! Here you go!"
	done
