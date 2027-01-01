Route28FamousSpeechHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, ROUTE_28, 1
	warp_event  3,  7, ROUTE_28, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  3, SPRITE_BATTLE_GIRL, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, Celebrity, -1
	pokemon_event  6,  5, HALSEMON, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_RED_LITEGRAY, CelebritysSkarmoryText, -1

Celebrity:
	checkevent EVENT_GOT_TM47_STEEL_WING
	iftrue_jumptextfaceplayer CelebrityText2
	faceplayer
	opentext
	writetext CelebrityText1
	promptbutton
	verbosegivetmhm TM_STEEL_WING
	setevent EVENT_GOT_TM47_STEEL_WING
	endtext

CelebrityText1:
	text "Oh, dear."
	line "You've found me."

	para "Please don't tell anyone"
	line "about me."

	para "I'll give you this for keeping my"
	line "secret. Please?"
	done

CelebrityText2:
	text "It's tough being a top celebrity."

	para "Everywhere I go, people"
	line "chase me."

	para "I just want to be left alone…"
	done

CelebritysSkarmoryText:
	text "Halsemon: Scree!"
	done
