CeladonUniversityClassroom1_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2, 11, CELADON_UNIVERSITY_1F, 6
	warp_event  3, 11, CELADON_UNIVERSITY_1F, 6

	def_coord_events

	def_bg_events
	bg_event  2,  0, BGEVENT_JUMPTEXT, CeladonUniversityClassroom1BlackboardText
	bg_event  3,  0, BGEVENT_JUMPTEXT, CeladonUniversityClassroom1BlackboardText
	bg_event  4,  0, BGEVENT_JUMPTEXT, CeladonUniversityClassroom1BlackboardText
	bg_event  6,  1, BGEVENT_JUMPTEXT, CeladonUniversityClassroom1Bookshelf1Text
	bg_event  7,  1, BGEVENT_JUMPTEXT, CeladonUniversityClassroom1Bookshelf2Text

	def_object_events
	object_event  0,  6, SPRITE_IMAKUNI, SPRITEMOVEDATA_WANDER, 2, 1, -1, 0, OBJECTTYPE_SCRIPT, 0, CeladonUniversityClassroom1ImakuniScript, -1
	object_event  1,  2, SPRITE_ANDY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityClassroom1AndyText, -1
	object_event  5,  2, SPRITE_DRAGON_TAMER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptext, CeladonUniversityClassroom1Dragon_tamerText, -1
	object_event  2,  5, SPRITE_LADY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityClassroom1LadyText, -1
	object_event  5,  5, SPRITE_ARTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityClassroom1Artist1Text, -1
	object_event  4,  7, SPRITE_ARTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, (1 << MORN) | (1 << DAY), PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityClassroom1Artist2Text, -1
	object_event  3,  9, SPRITE_ARTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, (1 << EVE) | (1 << NITE), PAL_NPC_PURPLE, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityClassroom1Artist3Text, -1

	object_const_def
	const CELADONUNIVERSITYCLASSROOM1_IMAKUNI

CeladonUniversityClassroom1ImakuniScript:
	readvar VAR_FACING
	ifequalfwd UP, .Up
	ifequalfwd DOWN, .Down
	ifequalfwd LEFT, .Left
	turnobject CELADONUNIVERSITYCLASSROOM1_IMAKUNI, RIGHT
	sjumpfwd .Continue

.Up:
	turnobject CELADONUNIVERSITYCLASSROOM1_IMAKUNI, UP
	sjumpfwd .Continue

.Down:
	turnobject CELADONUNIVERSITYCLASSROOM1_IMAKUNI, DOWN
	sjumpfwd .Continue

.Left:
	turnobject CELADONUNIVERSITYCLASSROOM1_IMAKUNI, LEFT
.Continue:
	checkevent EVENT_BEAT_IMAKUNI
	iftruefwd .Beaten
	opentext
	writetext .Text1
	yesorno
	iffalse_jumpopenedtext .Text2
	writetext .Text3
	waitbutton
	closetext
	winlosstext .Text4, 0
	setlasttalked CELADONUNIVERSITYCLASSROOM1_IMAKUNI
	loadtrainer IMAKUNI, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_IMAKUNI
.Beaten
	checkevent EVENT_GOT_PERSIM_BERRY_FROM_IMAKUNI
	iftrue_jumptext .Text6
	opentext
	writetext .Text5
	promptbutton
	verbosegiveitem PERSIM_BERRY, iffalse_endtext
	setevent EVENT_GOT_PERSIM_BERRY_FROM_IMAKUNI
	jumpthisopenedtext

.Text6:
	text "In both battle and dance, soul"
	line "and rhythm are the secret."

	para "Hey, that sounds pretty cool!"

	para "Maybe I'll become a poet!"
	done

.Text1:
	text "Huh? W…Who are you?"

	para "Who? Me? You don't know who"
	line "I am?"

	para "I am the super musical"
	line "star, Imakuni!"

	para "I'll sing the #Rap--you dance!"

	para "♪ La di da di da, La di da di"
	line "da… ♪"

	para "Hey! Move those feet!"

	para "What? #mon?"

	para "You want to battle me?"
	done

.Text2:
	text "Come on, don't be cruel!"

	para "You're going to make me cry!"
	done

.Text3:
	text "OK, but if I win, you dance!"
	done

.Text4:
	text "Even if I lost, is it really"
	line "so bad?"
	done

.Text5:
	text "Hey! You're pretty good!"

	para "I'll give you this Berry, so don't"
	line "tell anyone I lost, OK?"
	done

CeladonUniversityClassroom1AndyText:
	text "Hello there!"

	para "I'm Prof.Andy, and I teach what"
	line "I love--art!"

	para "Remember, draw what you see,"
	line "not what you think you see."

	para "Get past your preconceptions"
	line "about how things look."
	done

CeladonUniversityClassroom1Dragon_tamerText:
	text "I've been holding this pose for"
	line "a while now."
	done

CeladonUniversityClassroom1LadyText:
	text "You meet some unique people in"
	line "art class,"

	para "but that guy in the black"
	line "costume is really suspicious!"
	done

CeladonUniversityClassroom1Artist1Text:
	text "It's tough getting the folds of"
	line "this cape just right."
	done

CeladonUniversityClassroom1Artist2Text:
	text "Aah-choo!"

	para "Ugh. We just had a"
	line "flower-arranging seminar,"

	para "but now I can't stop sneezing."

	para "I must be allergic…"
	done

CeladonUniversityClassroom1Artist3Text:
	text "I work a lot during the day, so"
	line "I take classes in the evenings."
	done

CeladonUniversityClassroom1BlackboardText:
	text "There's a description of"
	line "two-point"

	para "and three-point perspective."
	done

CeladonUniversityClassroom1Bookshelf1Text:
	text "It's a book about Smeargle, a"
	line "#mon artist."

	para "It's full of beautiful drawings."
	done

CeladonUniversityClassroom1Bookshelf2Text:
	text "It's a brochure showcasing"
	line "fine art"

	para "from a place called Lilycove"
	line "Museum."
	done
