EmbeddedTower_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  6, 23, ROUTE_47, 6
	warp_event  7, 23, ROUTE_47, 6

	def_coord_events

	def_bg_events

	def_object_events
	object_event  8,  9, SPRITE_STEVEN, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, EmbeddedTowerSteven1Script, EVENT_EMBEDDED_TOWER_STEVEN_1
	object_event  4, 11, SPRITE_STEVEN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, EmbeddedTowerSteven2Script, EVENT_EMBEDDED_TOWER_STEVEN_2

	object_const_def
	const EMBEDDEDTOWER_STEVEN1
	const EMBEDDEDTOWER_STEVEN2

EmbeddedTowerSteven1Script:
	faceplayer
	opentext
	checkevent EVENT_BEAT_STEVEN
	iftruefwd .Beaten
	checkevent EVENT_LISTENED_TO_STEVEN_INTRO
	iftruefwd .HeardIntro
	writetext EmbeddedTowerSteven1IntroText
	waitbutton
	setevent EVENT_LISTENED_TO_STEVEN_INTRO
.HeardIntro
	writetext EmbeddedTowerSteven1TowerText
	waitbutton
	checkevent EVENT_BEAT_ELITE_FOUR
	iffalse_jumpopenedtext EmbeddedTowerSteven1NotNowText
	writetext EmbeddedTowerSteven1ChallengeText
	yesorno
	iffalse_jumpopenedtext EmbeddedTowerSteven1NoText
	writetext EmbeddedTowerSteven1YesText
	waitbutton
	closetext
	winlosstext EmbeddedTowerSteven1WinText, 0
	setlasttalked EMBEDDEDTOWER_STEVEN1
	loadtrainer STEVEN, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_STEVEN
	opentext
.Beaten:
	checkevent EVENT_GOT_MUSCLE_BAND_FROM_STEVEN
	iftrue_jumpopenedtext EmbeddedTowerSteven1AfterText
	writetext EmbeddedTowerSteven1ItemText
	waitbutton
	verbosegiveitem MUSCLE_BAND, iffalse_endtext
	setevent EVENT_GOT_MUSCLE_BAND_FROM_STEVEN
.GotMuscleBand
	jumpopenedtext EmbeddedTowerSteven1AfterText

EmbeddedTowerSteven2Script:
	checkevent EVENT_BEAT_STEVEN
	iftrue_jumptextfaceplayer EmbeddedTowerSteven2AfterText
	faceplayer
	opentext
	writetext EmbeddedTowerSteven2ChallengeText
	yesorno
	iffalse_jumpopenedtext EmbeddedTowerSteven2NoText
	writetext EmbeddedTowerSteven2YesText
	waitbutton
	closetext
	winlosstext EmbeddedTowerSteven2WinText, 0
	setlasttalked EMBEDDEDTOWER_STEVEN2
	loadtrainer STEVEN, 2
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_STEVEN
	opentext
	jumpopenedtext EmbeddedTowerSteven2AfterText

EmbeddedTowerSteven1IntroText:
	text "Hello! I'm Steven. Rare stones"
	line "are my passion."

	para "I'm from the Hoenn region."

	para "It's a beautiful place, with the"
	line "clearest ocean you can imagine."

	para "You should visit sometime."
	done

EmbeddedTowerSteven1TowerText:
	text "Steven: I'm here in search of"
	line "stones for my collection."

	para "This is the Embedded Tower."

	para "It was built by people from"
	line "Hoenn to bind together the sea,"

	para "the land, and the sky."
	done

EmbeddedTowerSteven1NotNowText:
	text "Steven: Your #mon are looking"
	line "pretty good."

	para "If you can beat the Elite Four,"

	para "come back here to battle"
	line "with me."
	done

EmbeddedTowerSteven1ChallengeText:
	text "Steven: Your #mon are looking"
	line "pretty good."

	para "Since we're both here, why don't"
	line "we have a battle?"
	done

EmbeddedTowerSteven1NoText:
EmbeddedTowerSteven2NoText:
	text "Steven: Hmm."

	para "If you change your mind, I'll be"
	line "right here."
	done

EmbeddedTowerSteven1YesText:
EmbeddedTowerSteven2YesText:
	text "Steven: I want you to hit me"
	line "with it all!"

	para "Now, bring it!"
	done

EmbeddedTowerSteven1WinText:
EmbeddedTowerSteven2WinText:
	text "You are a truly noble #mon"
	line "trainer!"
	done

EmbeddedTowerSteven1ItemText:
	text "Steven: Congratulations!"

	para "The feelings you have for"
	line "your #mon…"

	para "And the #mon that responded"
	line "to those feelings"

	para "with all their might…"

	para "They came together as one and"
	line "created an even greater power."

	para "And thus, you were able to"
	line "grasp victory!"

	para "I'm sure you can benefit from"
	line "this item."
	done

EmbeddedTowerSteven1AfterText:
	text "Steven: May our paths"
	line "cross again."
	done

EmbeddedTowerSteven2ChallengeText:
	text "Steven: We meet again,"
	line "<PLAYER>!"

	para "I've found some excellent stones"
	line "for my collection."

	para "So what have you been doing?"

	para "You battled the Elite Four and"
	line "won again? Great job!"

	para "Why don't we have another"
	line "battle?"
	done

EmbeddedTowerSteven2AfterText:
	text "Steven: In the end, you are still"
	line "the strongest."

	para "But I don't regret our battle."

	para "Because each time that I battle"
	line "you, I learn more about #mon!"
	done
