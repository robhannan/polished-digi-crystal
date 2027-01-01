Route6SaffronGate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  0, SAFFRON_CITY, 12
	warp_event  5,  0, SAFFRON_CITY, 13
	warp_event  4,  7, ROUTE_6, 2
	warp_event  5,  7, ROUTE_6, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  0,  4, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, Route6SaffronGuardScript, -1

Route6SaffronGuardScript:
	checkevent EVENT_RESTORED_POWER_TO_KANTO
	iftrue_jumptextfaceplayer Route6SaffronGuardMagnetTrainText
	jumpthistextfaceplayer

	text "Welcome to Saffron City, home"
	line "of the Magnet Train!"

	para "…That's what I'd normally say,"

	para "but the Magnet Train isn't"
	line "running now."

	para "It's not getting any electricity"
	line "because there's something wrong"

	para "with the Power Plant."
	done

Route6SaffronGuardMagnetTrainText:
	text "The Magnet Train is the most"
	line "famous thing about Saffron."
	done
