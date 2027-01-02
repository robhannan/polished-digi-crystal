BillsHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, CERULEAN_CAPE, 1
	warp_event  3,  7, CERULEAN_CAPE, 1

	def_coord_events

	def_bg_events
	bg_event  6,  1, BGEVENT_READ, PokemonJournalBillScript
	bg_event  7,  1, BGEVENT_READ, PokemonJournalBillScript
	bg_event  5,  1, BGEVENT_JUMPTEXT, BillsHousePCText

	def_object_events
	object_event  2,  3, SPRITE_BILL, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, BillsHouseBillScript, EVENT_NEVER_MET_BILL

PokemonJournalBillScript:
	setflag ENGINE_READ_BILL_JOURNAL
	jumpthistext

	text "#mon Journal"

	para "Special Feature: #Maniac Bill!"

	para "Bill invented the #mon"
	line "Storage System"

	para "to hold his own vast #mon"
	line "collection."

	para "Apparently, the first one he"
	line "caught was a Wizardmon."
	done

BillsHousePCText:
	text "There's a spinning 3D model of"
	line "a Porymon."
	done

BillsHouseBillScript:
	checkevent EVENT_BEAT_POKEMANIAC_BILL
	iftrue_jumptextfaceplayer .AfterText
	special SpecialBeastsCheck
	iffalse_jumptextfaceplayer .IntroText
	faceplayer
	opentext
	writetext .IntroText
	waitbutton
	writetext .SeenText
	waitbutton
	closetext
	winlosstext .BeatenText, 0
	loadtrainer BILL_T, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_POKEMANIAC_BILL
	jumpthistext

.AfterText:
	text "That was one rad battle!"

	para "Any #Maniac would be thrilled"
	line "to see what you've caught."
	done

.IntroText:
	text "Bill: Eevee is such a fascinating"
	line "#mon."

	para "Some say that the three"
	line "legendary beasts of Johto"

	para "were once three #mon that"
	line "Digivolve from Eevee."

	para "But that might be only a rumor."

	para "Still, I'd sure love to see them…"
	done

.SeenText:
	text "You caught all three of the"
	line "legendary beasts?"

	para "That's so cool, <PLAYER>!"

	para "Do you think they were once"
	line "related to Eevee?"

	para "Oh man, now I have to show you"
	line "my team!"

	para "You can compare the three"
	line "legends you battled"

	para "to my own #mon!"
	done

.BeatenText:
	text "Yeehah!"
	done
