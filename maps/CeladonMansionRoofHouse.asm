CeladonMansionRoofHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, CELADON_MANSION_ROOF, 3
	warp_event  3,  7, CELADON_MANSION_ROOF, 3

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  2, SPRITE_PHARMACIST, SPRITEMOVEDATA_STANDING_DOWN, 2, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, CeladonMansionRoofHousePharmacistScript, -1

CeladonMansionRoofHousePharmacistScript:
	checkevent EVENT_GOT_TM03_CURSE
	iftrue_jumptextfaceplayer .CurseText
	faceplayer
	opentext
	writetext .IntroText
	promptbutton
	checktime 1 << NITE
	iffalse_jumpopenedtext .NotNiteText
	writetext .StoryText
	promptbutton
	verbosegivetmhm TM_CURSE
	setevent EVENT_GOT_TM03_CURSE
	jumpthisopenedtext

.CurseText:
	text "TM03 is Curse."

	para "It's a terrifying move that"
	line "slowly whittles"

	para "down the victim's HP."
	done

.IntroText:
	text "Let me recount a terrifying"
	line "tale…"
	done

.NotNiteText:
	text "Then again, it's not as scary"
	line "while it's still light outside."

	para "Come back after sunset, OK?"
	done

.StoryText:
	text "Once upon a time,"

	para "there was a little boy who was"
	line "given a new Bicycle…"

	para "He wanted to try it right away…"

	para "He was having so much fun"

	para "that he didn't notice the sun"
	line "had set…"

	para "While riding home in the"
	line "pitch-black night,"

	para "the bike suddenly slowed!"

	para "The pedals became heavy!"

	para "When he stopped pedaling, the"
	line "bike began slipping backwards!"

	para "It was as if the bike were"
	line "cursed and trying"

	para "to drag him into oblivion!"

	para "…"

	para "…"

	para "SHRIEEEEK!"

	para "The boy had been riding uphill"
	line "on Cycling Road!"

	para "…"
	line "Ba-dum ba-dum!"

	para "For listening so patiently, you"
	line "may take this--TM03!"
	done
