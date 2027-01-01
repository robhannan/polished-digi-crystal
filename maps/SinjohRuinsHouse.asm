SinjohRuinsHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, SINJOH_RUINS, 2
	warp_event  3,  7, SINJOH_RUINS, 2

	def_coord_events

	def_bg_events
	bg_event  1,  1, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  2,  1, BGEVENT_JUMPSTD, difficultbookshelf

	def_object_events
	object_event  5,  4, SPRITE_CYNTHIA, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, SinjohRuinsHouseCynthiaScript, EVENT_SINJOH_RUINS_HOUSE_CYNTHIA
	object_event  5,  3, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SinjohRuinsHousePokefanmText, -1
	object_event  2,  4, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, SinjohRuinsHouseGrampsScript, -1
	pokemon_event  2,  3, WIZARDMON, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_TAN_BROWN, SinjohRuinsHouseAbraText, -1

	object_const_def
	const SINJOHRUINSHOUSE_CYNTHIA

SinjohRuinsHouseGrampsScript:
	faceplayer
	opentext
	writetext SinjohRuinsHouseGrampsText
	yesorno
	iffalse_jumpopenedtext SinjohRuinsHouseGrampsNoText
	writetext SinjohRuinsHouseGrampsYesText
	waitbutton
	closetext
	playsound SFX_WARP_TO
	special FadeOutPalettes
	waitsfx
	warp NEW_BARK_TOWN, 15, 6
	end

SinjohRuinsHouseCynthiaScript:
	checkevent EVENT_BEAT_CYNTHIA
	iftrue_jumptextfaceplayer SinjohRuinsHouseCynthiaAfterText
	faceplayer
	opentext
	writetext SinjohRuinsHouseCynthiaChallengeText
	yesorno
	iffalse_jumpopenedtext SinjohRuinsHouseCynthiaNoText
	writetext SinjohRuinsHouseCynthiaYesText
	waitbutton
	closetext
	winlosstext SinjohRuinsHouseCynthiaWinText, 0
	setlasttalked SINJOHRUINSHOUSE_CYNTHIA
	loadtrainer CYNTHIA, 2
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_CYNTHIA
	jumpthistext

SinjohRuinsHouseCynthiaAfterText:
	text "Cynthia: What an incredible"
	line "battle!"

	para "You're a great trainer,"

	para "and it would make me happy to"
	line "see you again sometime."
	done

SinjohRuinsHousePokefanmText:
	text "A long time ago, people used to"
	line "have closer bonds with #mon."

	para "Myths and legends formed about"
	line "powerful #mon,"

	para "and those legends were carried"
	line "to different regions."

	para "The ruins here have been"
	line "influenced by the ancient"

	para "peoples of Alph in Johto and"
	line "Spear Pillar in Sinnoh."
	done

SinjohRuinsHouseGrampsText:
	text "You seem so out of place, not"
	line "even knowing why you are here."

	para "Do you want my Wizardmon to"
	line "Teleport you back home?"
	done

SinjohRuinsHouseGrampsYesText:
	text "OK, OK. Picture your house in"
	line "your mind…"
	done

SinjohRuinsHouseGrampsNoText:
	text "OK, OK. The best of luck to you!"
	done

SinjohRuinsHouseAbraText:
	text "Wizardmon: Aabra…"
	done

SinjohRuinsHouseCynthiaChallengeText:
	text "Cynthia: Hello, <PLAYER>."

	para "Have you been keeping well?"

	para "You won a rematch against the"
	line "Elite Four! Well done!"

	para "I'm curious about what you"
	line "learned since we last met."

	para "Shall we battle again,"
	line "<PLAYER>?"
	done

SinjohRuinsHouseCynthiaNoText:
	text "Cynthia: Come back any time if"
	line "you change your mind."
	done

SinjohRuinsHouseCynthiaYesText:
	text "Cynthia: Before I send out"
	line "my #mon,"

	para "my heart always begins to race…"
	done

SinjohRuinsHouseCynthiaWinText:
	text "I can't remember the last time I"
	line "was outclassed like this!"
	done
