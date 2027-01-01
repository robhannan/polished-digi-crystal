CeruleanBikeShop_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, CERULEAN_CITY, 8
	warp_event  3,  7, CERULEAN_CITY, 8

	def_coord_events

	def_bg_events

	def_object_events
	object_event  1,  2, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, CeruleanBikeShopClerkScript, -1

CeruleanBikeShopClerkScript:
	showtextfaceplayer CeruleanBikeShopClerkText
	turnobject LAST_TALKED, UP
	end

CeruleanBikeShopClerkText:
	text "A long time ago, this cool boy"
	line "rode my Bike around,"

	para "and that started a Bicycle boom."

	para "Then I decided to open a branch"
	line "at Goldenrod City."

	para "And they sold like the wind!"

	para "But no one comes to this"
	line "shop anymore."

	para "All I have left is a bicycle"
	line "pump…"

	para "Should I sell inflatable tubes?"
	done
