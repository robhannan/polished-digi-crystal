IlexForestAzaleaGate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  0,  4, ILEX_FOREST, 2
	warp_event  0,  5, ILEX_FOREST, 3
	warp_event  9,  4, AZALEA_TOWN, 7
	warp_event  9,  5, AZALEA_TOWN, 8

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, IlexForestAzaleaGateOfficerText, -1
	object_event  1,  6, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, IlexForestAzaleaGateGrannyText, -1
	object_event  8,  3, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ProfOaksAide1Script, -1

ProfOaksAide1Script:
	faceplayer
	opentext
	checkevent EVENT_GOT_EXP_SHARE_FROM_PROF_OAKS_AIDE
	iftruefwd .Explain
	writetext ProfOaksAide1HiText
	waitbutton
	setval16 15
	special CountCaught
	iftruefwd .HereYouGo
.UhOh
	jumpopenedtext ProfOaksAide1UhOhText

.HereYouGo
	writetext ProfOaksAide1HereYouGoText
	waitbutton
	verbosegiveitem EXP_SHARE, iffalsefwd .NoRoom
	setevent EVENT_GOT_EXP_SHARE_FROM_PROF_OAKS_AIDE
.Explain
	jumpthisopenedtext

	text "That Exp.Share helps a #mon"
	line "gain experience"

	para "without even battling."

	para "Use it to complete the Digivice!"
	done

.NoRoom
	jumpthisopenedtext

	text "Oh! I see you don't have any"
	line "room for this."
	done

IlexForestAzaleaGateOfficerText:
	text "Ilex Forest is big. Be careful!"
	line "Don't get lost."
	done

IlexForestAzaleaGateGrannyText:
	text "The Forest is watched over by"
	line "its protector."

	para "Stay out of mischief!"
	done

ProfOaksAide1HiText:
	text "Hello there! I'm Prof.Oak's aide."

	para "If you caught 15 kinds"
	line "of #mon,"

	para "I'm supposed to give you"
	line "an item."

	para "So, <PLAYER>, have you caught"
	line "at least 15 kinds of #mon?"
	done

ProfOaksAide1UhOhText:
	text "Let's see…"
	line "Uh-oh!"

	para "You've only caught "
	text_decimal wTempDexOwn, 2, 3
	text " kinds"
	line "of #mon."

	para "Come back and see me when you"
	line "catch 15 kinds."
	done

ProfOaksAide1HereYouGoText:
	text "Let's see…"
	line "Great job!"

	para "You've caught "
	text_decimal wTempDexOwn, 2, 3
	text " kinds"
	line "of #mon."

	para "Congratulations! Here you go!"
	done
