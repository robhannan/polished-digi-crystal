OlivineGoodRodHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, OLIVINE_CITY, 5
	warp_event  3,  7, OLIVINE_CITY, 5

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, GoodRodGuru, -1

GoodRodGuru:
	faceplayer
	opentext
	checkevent EVENT_GOT_GOOD_ROD
	iftrue_jumpopenedtext HaveGoodRodText
	writetext OfferGoodRodText
	yesorno
	iffalse_jumpopenedtext DontWantGoodRodText
	writetext GiveGoodRodText
	promptbutton
	verbosegivekeyitem GOOD_ROD
	writetext GaveGoodRodText
	waitbutton
	closetext
	setevent EVENT_GOT_GOOD_ROD
	end

OfferGoodRodText:
	text "Olivine is on the sea!"

	para "And if it's on the sea, there are"
	line "bound to be fish!"

	para "I've fished here for 30 years."

	para "Would you like to face the sea"
	line "and fish?"
	done

GiveGoodRodText:
	text "Ah, hahah!"
	line "We have ourselves a new angler!"
	done

GaveGoodRodText:
	text "Fish aren't found in the"
	line "sea alone."

	para "They go wherever there"
	line "is water."
	done

DontWantGoodRodText:
	text "Whaaat? You don't like to"
	line "fish?! Incomprehensible!"
	done

HaveGoodRodText:
	text "How are things? Land the"
	line "big one?"
	done
