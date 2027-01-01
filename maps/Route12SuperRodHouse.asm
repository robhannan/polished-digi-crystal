Route12SuperRodHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, ROUTE_12_SOUTH, 1
	warp_event  3,  7, ROUTE_12_SOUTH, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, Route12SuperRodHouseFishingGuruScript, -1

Route12SuperRodHouseFishingGuruScript:
	checkevent EVENT_GOT_SUPER_ROD
	iftrue_jumptextfaceplayer .GaveSuperRodText
	faceplayer
	opentext
	writetext OfferSuperRodText
	yesorno
	iffalsefwd .Refused
	writetext GiveSuperRodText
	promptbutton
	verbosegivekeyitem SUPER_ROD
	iffalsefwd .NoRoom
	setevent EVENT_GOT_SUPER_ROD
	jumpthisopenedtext

.GaveSuperRodText:
	text "Try your hand at fishing"
	line "wherever there is water."

	para "Remember--you can catch"
	line "different"

	para "#mon using different Rods."
	done

.Refused:
	writetext DontWantSuperRodText
	waitbutton
.NoRoom:
	endtext

OfferSuperRodText:
	text "I'm the Fishing Guru's younger"
	line "brother."

	para "I can see that you like fishing."

	para "There's no doubt in my mind"
	line "at all!"

	para "So? I know I'm right."
	done

GiveSuperRodText:
	text "Yes, yes. Just as I thought!"

	para "Here, fishing fan! Take this--"
	line "it's a Super Rod."
	done

DontWantSuperRodText:
	text "Huh? My own eyes deceived me?"
	done
