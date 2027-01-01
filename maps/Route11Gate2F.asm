Route11Gate2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7,  7, ROUTE_11_GATE_2F, -1

	def_coord_events

	def_bg_events
	bg_event  1,  2, BGEVENT_UP, Route11Gate2FBinoculars1
	bg_event  6,  2, BGEVENT_UP, Route11Gate2FBinoculars2

	def_object_events

Route11Gate2FBinoculars1:
	jumpthistext

	text "Looked into the binoculars."

	para "It's a beautiful view!"
	done

Route11Gate2FBinoculars2:
	jumpthistext

	text "Looked into the binoculars."

	para "The only way to get from"
	line "Cerulean City"

	para "to Lavender is by way of the"
	line "Rock Tunnel."
	done
