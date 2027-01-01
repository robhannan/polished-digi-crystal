EcruteakItemfinderHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, ECRUTEAK_CITY, 11
	warp_event  4,  7, ECRUTEAK_CITY, 11

	def_coord_events

	def_bg_events
	bg_event  2,  1, BGEVENT_JUMPSTD, radio2

	def_object_events
	object_event  2,  3, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakItemfinderGuy, -1
	object_event  3,  3, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakHistoryBook, -1

EcruteakItemfinderGuy:
	checkevent EVENT_GOT_ITEMFINDER
	iftrue_jumptextfaceplayer ItemfinderExplanationText
	faceplayer
	opentext
	writetext EcruteakItemfinderAdventureText
	yesorno
	iffalse_jumpopenedtext EcruteakItemfinderToEachHisOwnText
	writetext EcruteakItemfinderTrueSpiritText
	promptbutton
	verbosegivekeyitem ITEMFINDER
	setevent EVENT_GOT_ITEMFINDER
	jumpthisopenedtext

ItemfinderExplanationText:
	text "There are many items lying"
	line "about that aren't obvious."

	para "Use Itemfinder to check"

	para "if there is an item on the"
	line "ground near you."

	para "It doesn't show the exact spot,"
	line "so you'll have to look yourself."

	para "Oh yeah--I heard there"
	line "are items"

	para "in Ecruteak's Burned Tower."
	done

EcruteakHistoryBook:
	opentext
	writetext EcruteakHistoryBookText
	yesorno
	iffalse_endtext
	writetext EcruteakTwoTowersText
	yesorno
	iffalse_endtext
	jumpthisopenedtext

	text "Ecruteak was also home to"
	line "three #mon"

	para "that raced around the town."

	para "They were said to have been"
	line "born of water,"

	para "lightning and fire."

	para "But they could not contain their"
	line "excessive power."

	para "So they say the three ran like"
	line "the wind off into the grassland."
	done

EcruteakItemfinderAdventureText:
	text "Ah. You're on an adventure with"
	line "your #mon?"

	para "Well, what's an adventure"
	line "without treasure hunting?"

	para "Am I right, or am I right?"
	done

EcruteakItemfinderTrueSpiritText:
	text "Good! You understand the true"
	line "spirit of adventure."

	para "I like that! Take this with you."
	done

EcruteakItemfinderToEachHisOwnText:
	text "Oh… To each his own, I"
	line "suppose…"
	done

EcruteakHistoryBookText:
	text "History of Ecruteak"

	para "Want to read it?"
	done

EcruteakTwoTowersText:
	text "In Ecruteak, there were"
	line "two towers."

	para "Each tower was the roost of"
	line "powerful flying #mon."

	para "But one of the towers burned to"
	line "the ground."

	para "The two #mon haven't been"
	line "seen since…"

	para "Keep reading?"
	done
