SafariZoneWardensHome_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  7, FUCHSIA_CITY, 5
	warp_event  5,  7, FUCHSIA_CITY, 5

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_JUMPSTD, picturebookshelf
	bg_event  5,  0, BGEVENT_JUMPTEXT, WardenPhotoText
	bg_event  7,  0, BGEVENT_JUMPTEXT, SafariZonePhotoText
	bg_event  8,  1, BGEVENT_JUMPTEXT, WardensHouseCuriosText
	bg_event  9,  1, BGEVENT_JUMPTEXT, WardensHouseCuriosText

	def_object_events
	object_event  2,  4, SPRITE_CUTE_GIRL, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, WardensGranddaughter, -1

WardensGranddaughter:
	faceplayer
	opentext
	checkevent EVENT_TALKED_TO_WARDENS_GRANDDAUGHTER
	iftruefwd .AlreadyMet
	writetext WardensGranddaughterText1
	yesorno
	iffalse_jumpopenedtext WardensGranddaughterText2
	writetext WardensGranddaughterText3
	waitbutton
	closetext
	setevent EVENT_TALKED_TO_WARDENS_GRANDDAUGHTER
	end
.AlreadyMet:
	jumpthisopenedtext

	text "Many people were disappointed"

	para "that the Safari Game closed"
	line "down, but I don't really miss it."

	para "I just miss my grandpa…"
	done

WardensGranddaughterText1:
	text "My grandpa is the Warden for"
	line "the Safari Zone."

	para "At least he was…"

	para "If I tell you the story, do you"
	line "promise not to gossip about it?"
	done

WardensGranddaughterText2:
	text "…I see…"
	done

WardensGranddaughterText3:
	text "Three years ago, it turned out"
	line "he had allowed Team Rocket"

	para "to poach #mon from the"
	line "Safari Zone"

	para "to be sold at the Rocket"
	line "Game Corner."

	para "He took off overseas to avoid"
	line "being arrested."

	para "…It's not fair."

	para "I hear Silph's chief was just as"
	line "involved with Team Rocket,"

	para "but he paid for charity work"
	line "doing #mon conservation,"

	para "and still has his job."
	done

WardenPhotoText:
	text "It's a photo of a grinning old"
	line "man who's surrounded"

	para "by #mon."
	done

SafariZonePhotoText:
	text "It's a photo of a huge"
	line "grassy plain"

	para "with rare #mon frolicking"
	line "in it."
	done

WardensHouseCuriosText:
	text "It's a curio cabinet full"
	line "of fossils"

	para "and old #mon merchandise."
	done
