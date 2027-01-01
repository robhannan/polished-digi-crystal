RedsHouse1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, PALLET_TOWN, 1
	warp_event  3,  7, PALLET_TOWN, 1
	warp_event  7,  0, REDS_HOUSE_2F, 1

	def_coord_events

	def_bg_events
	bg_event  5,  1, BGEVENT_UP, RedsHouse1FTVScript

	def_object_events
	object_event  5,  3, SPRITE_REDS_MOM, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, RedsMom, -1

RedsMom:
	checkevent EVENT_MET_REDS_MOM
	iftrue_jumptextfaceplayer .Text2
	setevent EVENT_MET_REDS_MOM
	jumpthistextfaceplayer

	text "Hi!"

	para "Red's been away for a long time."

	para "He hasn't written either,"

	para "so I have no idea where he is"
	line "or what he's been doing."

	para "They say that no word is proof"
	line "that he's doing fine,"

	para "but I do worry about him."
	done

.Text2:
	text "I worry about Red getting hurt"
	line "or sick, but he's a boy."

	para "I'm proud that he is doing what"
	line "he wants to do."
	done

RedsHouse1FTVScript:
	jumpthistext

	text "They have programs that aren't"
	line "shown in Johto…"
	done
