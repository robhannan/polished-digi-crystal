CeladonUniversityLounge_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 11, CELADON_UNIVERSITY_1F, 10
	warp_event  5, 11, CELADON_UNIVERSITY_1F, 10

	def_coord_events

	def_bg_events
	bg_event  7,  5, BGEVENT_JUMPTEXT, CeladonUniversityLoungeBookshelf1Text
	bg_event  7,  8, BGEVENT_READ, CeladonUniversityLoungeBookshelf2
	bg_event  0,  7, BGEVENT_RIGHT, CeladonUniversityLoungeComputer

	def_object_events
	object_event  5,  8, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_SPINCOUNTERCLOCKWISE, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CeladonUniversityLoungeNeeshaScript, -1
	object_event  3,  1, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityLoungeLassText, -1
	object_event  5,  3, SPRITE_RICH_BOY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityLoungeRichBoyText, -1
	object_event  5,  4, SPRITE_BATTLE_GIRL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityLoungeCooltrainerfText, -1
	object_event  2,  5, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityLoungeSuper_nerd1Text, -1
	object_event  1,  8, SPRITE_BUG_MANIAC, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_PURPLE, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityLoungeSuper_nerd2Text, -1

	object_const_def
	const CELADONUNIVERSITYLOUNGE_NEESHA

CeladonUniversityLoungeNeeshaScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_COOLTRAINERF_NEESHA
	iftruefwd .Beaten
	checkevent EVENT_INTRODUCED_CELADON_FOUR
	iftruefwd .IntroducedCeladonFour1
	writetext .IntroText1
	sjumpfwd .AfterIntro
.IntroducedCeladonFour1
	writetext .IntroText2
.AfterIntro
	yesorno
	iffalse_jumpopenedtext .NoBattleText
	writetext .SeenText
	waitbutton
	closetext
	winlosstext .BeatenText, 0
	setlasttalked CELADONUNIVERSITYLOUNGE_NEESHA
	loadtrainer COOLTRAINERF, NEESHA
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_COOLTRAINERF_NEESHA
	opentext
.Beaten
	setevent EVENT_INTRODUCED_CELADON_FOUR
	checkevent EVENT_BEAT_COOLTRAINERM_COREY
	iffalse_jumpopenedtext .AfterText1
	checkevent EVENT_BEAT_COOLTRAINERM_RAYMOND
	iffalse_jumpopenedtext .AfterText1
	checkevent EVENT_BEAT_COOLTRAINERM_FERGUS
	iffalse_jumpopenedtext .AfterText1
	checkevent EVENT_GOT_CHOICE_BAND_FROM_CELADON_FOUR
	iftrue_jumpopenedtext .FinalText
	writetext .AfterText2
	promptbutton
	verbosegiveitem CHOICE_BAND, iffalse_endtext
	setevent EVENT_GOT_CHOICE_BAND_FROM_CELADON_FOUR
	jumpopenedtext .FinalText

.IntroText1:
	text "Hi! I'm Neesha!"

	para "I'm one of top four trainers in"
	line "Celadon University."

	para "We're known as the Celadon"
	line "Four!"

	para "Want me to show you why we're"
	line "so famous?"

	para "Then let's battle!"
	done

.IntroText2:
	text "Hi! I'm Neesha!"
	line "I'm one of the Celadon Four!"

	para "It looks like you've heard of us."

	para "Then let's battle!"
	done

.NoBattleText:
	text "Not interested in a challenge?"
	done

.SeenText:
	text "We'll blow you away!"
	done

.BeatenText:
	text "A painful loss…"
	done

.AfterText1:
	text "You're a worthy opponent!"

	para "But you haven't seen everything"
	line "the Celadon Four can do."

	para "Why don't you find the rest of"
	line "us and challenge them?"
	done

.AfterText2:
	text "So you beat all of the"
	line "Celadon Four…"

	para "That's so cool!"

	para "Take this as a prize!"
	done

.FinalText:
	text "It's not often that someone"
	line "gives us"

	para "Celadon Four a real challenge."

	para "I won't forget you, trainer!"
	done

CeladonUniversityLoungeLassText:
	text "Next month we're going on a trip"
	line "to Mt.Moon."

	para "Maybe I'll see a Veemon!"
	done

CeladonUniversityLoungeRichBoyText:
	text "Have you ever wondered"

	para "why Ultra Balls have a yellow"
	line "letter H on the top?"

	para "It's because they were first"
	line "called Hyper Balls!"
	done

CeladonUniversityLoungeCooltrainerfText:
	text "#mon with reduced physical"
	line "strength instinctively attempt"

	para "to enter a # Ball."
	done

CeladonUniversityLoungeSuper_nerd1Text:
	text "What do you get if you cross a"
	line "joke with a rhetorical question?"

	para "………………………………"
	done

CeladonUniversityLoungeSuper_nerd2Text:
	text "I'm writing scripts for a game."

	para "Do not said use asm!"
	done

CeladonUniversityLoungeBookshelf1Text:
	text "It's stuffed full of copies of"
	line "#mon manga!"
	done

CeladonUniversityLoungeBookshelf2:
	opentext
	writetext .Text1
	waitbutton
	checkevent EVENT_GOT_PP_MAX_IN_UNIVERSITY
	iftruefwd .GotItem
	verbosegiveitem PP_MAX, iffalsefwd .Done
	setevent EVENT_GOT_PP_MAX_IN_UNIVERSITY
.Done
	endtext

.GotItem
	jumpopenedtext .Text2

.Text1:
	text "This book has a secret"
	line "compartment"

	para "where the pages should be!"
	done

.Text2:
	text "Too bad--it's empty."
	done

CeladonUniversityLoungeComputer:
	jumpthistext

	text "There's a player character"
	line "running around"

	para "a 2D Celadon City."
	done
