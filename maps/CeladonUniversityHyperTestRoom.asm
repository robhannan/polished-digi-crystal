CeladonUniversityHyperTestRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2, 11, CELADON_UNIVERSITY_2F, 4
	warp_event  3, 11, CELADON_UNIVERSITY_2F, 4

	def_coord_events

	def_bg_events
	bg_event  2,  1, BGEVENT_READ, CeladonUniversityHyperTestRoomMagikarpSign
	bg_event  6,  1, BGEVENT_JUMPTEXT, CeladonUniversityHyperTestRoomBookshelf1Text
	bg_event  7,  1, BGEVENT_JUMPTEXT, CeladonUniversityHyperTestRoomBookshelf2Text
	bg_event  7,  4, BGEVENT_RIGHT, CeladonUniversityHyperTestRoomComputer
	bg_event  7,  6, BGEVENT_RIGHT, CeladonUniversityHyperTestRoomComputer

	def_object_events
	object_event  4,  2, SPRITE_WESTWOOD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CeladonUniversityHyperTestRoomWestwoodScript, -1
	object_event  6,  7, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityHyperTestRoomScientistText, -1
	object_event  1,  6, SPRITE_SCHOOLGIRL, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityHyperTestRoomTwin1Text, -1
	object_event  1,  8, SPRITE_SCHOOLGIRL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityHyperTestRoomTwin2Text, -1

CeladonUniversityHyperTestRoomWestwoodScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_DRAGON_RAGE_MAGIKARP
	iftrue_jumpopenedtext .TestOverText
	checkevent EVENT_PASSED_CELADON_HYPER_TEST
	iftruefwd .GiveMagikarp
	writetext .GreetingText
	waitbutton
	checkevent EVENT_LISTENED_TO_WESTWOOD_INTRO
	iftruefwd .HeardIntro
	writetext .IntroText
	waitbutton
	setevent EVENT_LISTENED_TO_WESTWOOD_INTRO
.HeardIntro
	writetext .QuestionText
	yesorno
	iffalse_jumpopenedtext .RefusedText
	checkflag ENGINE_TOOK_HYPER_TEST
	iftrue_jumpopenedtext .AlreadyTookText
	setflag ENGINE_TOOK_HYPER_TEST
	writetext .BeginText
	waitbutton

	writetext .Question1IntroText
	waitbutton
	closetext
	reanchormap
	trainerpic SILHOUETTE
	waitbutton
	closepokepic
	opentext
	writetext .Question1QuestionText
	loadmenu .Question1MenuData
	verticalmenu
	closewindow
	ifnotequal $2, .WrongAnswer
	waitsfx
	playsound SFX_ELEVATOR_END
	writetext .CorrectText
	promptbutton

	writetext .Question2IntroText
	waitbutton
	closetext
	cry SLOWKING
	waitsfx
	opentext
	writetext .Question2QuestionText
	loadmenu .Question2MenuData
	verticalmenu
	closewindow
	ifnotequal $3, .WrongAnswer
	waitsfx
	playsound SFX_ELEVATOR_END
	writetext .CorrectText
	promptbutton

	writetext .Question3IntroText
	waitbutton
	writetext .Question3QuestionText
	loadmenu .Question3MenuData
	verticalmenu
	closewindow
	ifnotequal $4, .WrongAnswer
	waitsfx
	playsound SFX_ELEVATOR_END
	writetext .CorrectText
	promptbutton

	writetext .Question4IntroText
	waitbutton
	writetext .Question4QuestionText
	loadmenu .Question4MenuData
	verticalmenu
	closewindow
	ifnotequal $1, .WrongAnswer
	waitsfx
	playsound SFX_ELEVATOR_END
	writetext .CorrectText
	promptbutton

	writetext .Question5IntroText
	waitbutton
	writetext .Question5QuestionText
	loadmenu .Question5MenuData
	verticalmenu
	closewindow
	ifnotequal $3, .WrongAnswer
	waitsfx
	playsound SFX_ELEVATOR_END
	writetext .CorrectText
	promptbutton

	writetext .Question6IntroText
	waitbutton
	writetext .Question6QuestionText
	loadmenu .Question6MenuData
	verticalmenu
	closewindow
	ifnotequal $4, .WrongAnswer
	waitsfx
	playsound SFX_ELEVATOR_END
	writetext .CorrectText
	promptbutton

	setevent EVENT_PASSED_CELADON_HYPER_TEST
.GiveMagikarp:
	writetext .CongratulationsText
	waitbutton

	givepoke SWIMMON, MAGIKARP_MASK1_FORM, 10, EVIOLITE, ULTRA_BALL, DRAGON_RAGE
	iffalse_jumpopenedtext .PartyAndBoxFullText
	setevent EVENT_GOT_DRAGON_RAGE_MAGIKARP
	jumpopenedtext .TestOverText

.WrongAnswer:
	waitsfx
	playsound SFX_WRONG
	jumpthisopenedtext

	text "I'm sorry, that's incorrect!"

	para "You may try and retake the"
	line "Hyper Test tomorrow."
	done

.GreetingText:
	text "Prof.Westwood? That would"
	line "be me."
	done

.IntroText:
	text "A researcher extraordinaire!"

	para "My findings are second to none."

	para "No doubt I'll win a commendation"
	line "before long…"
	done

.QuestionText:
	text "Ahem. What was that?"

	para "You came to take the Celadon"
	line "University Hyper Test?"
	done

.BeginText:
	text "Excellent!"

	para "The Hyper Test is a series of"
	line "six questions,"

	para "testing all of your senses"
	line "under pressure!"

	para "If you pass, you'll receive a"
	line "prize worthy of our university!"
	done

.CorrectText:
	text "Correct!"
	done

.Question1IntroText:
	text "Question 1:"
	line "Look closely!"
	done

.Question1QuestionText:
	text "What #mon's silhouette"
	line "is this?"
	done

.Question2IntroText:
	text "Question 2:"
	line "Listen carefully!"
	done

.Question2QuestionText:
	text "What #mon's cry is this?"
	done

.Question3IntroText:
	text "Question 3:"
	done

.Question3QuestionText:
	text "Which medicine tastes bitter?"
	done

.Question4IntroText:
	text "Question 4:"
	done

.Question4QuestionText:
	text "Which #mon has Dry Skin?"
	done

.Question5IntroText:
	text "Question 5:"
	done

.Question5QuestionText:
	text "Which Berry smells blue?"
	done

.Question6IntroText:
	text "Question 6:"
	line "Think wisely!"
	done

.Question6QuestionText:
	text "Who is the most accomplished"
	line "professor?"
	done

.CongratulationsText:
	text "Congratulations!"

	para "You passed the Hyper Test with"
	line "flying colors!"

	para "Here's your prize--a uniquely"
	line "bred Swimmon"

	para "that knows Dragon Rage!"
	done

.TestOverText:
	text "Our students have the tenacity"
	line "of a Swimmon struggling"

	para "to Digivolve. And so do you!"
	done

.PartyAndBoxFullText:
	text "Oh no! Your party and Box"
	line "are full…"
	done

.RefusedText:
	text "Well, if you're certain."
	done

.AlreadyTookText:
	text "But you already attempted the"
	line "test today!"

	para "You may retake it tomorrow."
	done


.Question1MenuData:
	db MENU_BACKUP_TILES
	menu_coords 0, 1, 11, 11
	dw .Question1MenuData2
	db 1 ; default option

.Question1MenuData2:
	db $81 ; flags
	db 4 ; items
	db "Umbreon@"
	db "Glaceon@"
	db "Flamedrmon@"
	db "Girafarig@"

.Question2MenuData:
	db MENU_BACKUP_TILES
	menu_coords 0, 1, 10, 11
	dw .Question2MenuData2
	db 1 ; default option

.Question2MenuData2:
	db $81 ; flags
	db 4 ; items
	db "Blissey@"
	db "Submarimon@"
	db "Slowking@"
	db "Vikemon@"

.Question3MenuData:
	db MENU_BACKUP_TILES
	menu_coords 0, 1, 13, 11
	dw .Question3MenuData2
	db 1 ; default option

.Question3MenuData2:
	db $81 ; flags
	db 4 ; items
	db "Elixir@"
	db "Calcium@"
	db "Antidote@"
	db "Heal Powder@"

.Question4MenuData:
	db MENU_BACKUP_TILES
	menu_coords 0, 1, 12, 11
	dw .Question4MenuData2
	db 1 ; default option

.Question4MenuData2:
	db $81 ; flags
	db 4 ; items
	db "Birdramon@"
	db "Magmar@"
	db "Mammothmon@"
	db "Cherrymon@"

.Question5MenuData:
	db MENU_BACKUP_TILES
	menu_coords 0, 1, 13, 11
	dw .Question5MenuData2
	db 1 ; default option

.Question5MenuData2:
	db $81 ; flags
	db 4 ; items
	db "Cheri Berry@"
	db "Lum Berry@"
	db "Oran Berry@"
	db "Pecha Berry@"

.Question6MenuData:
	db MENU_BACKUP_TILES
	menu_coords 0, 1, 15, 11
	dw .Question6MenuData2
	db 1 ; default option

.Question6MenuData2:
	db $81 ; flags
	db 4 ; items
	db "Prof.Oak@"
	db "Prof.Elm@"
	db "Prof.Willow@"
	db "Prof.Westwood@"

CeladonUniversityHyperTestRoomScientistText:
	text "The Hyper Test is a rite"
	line "of passage"

	para "for all Celadon University"
	line "graduates."

	para "It tests all of their faculties to"
	line "the utmost!"
	done

CeladonUniversityHyperTestRoomTwin1Text:
	text "I'll pass the Hyper Test"
	line "before you!"
	done

CeladonUniversityHyperTestRoomTwin2Text:
	text "No, I'll pass the Hyper Test"
	line "before you!"
	done

CeladonUniversityHyperTestRoomMagikarpSign:
	reanchormap
	pokepic SWIMMON, MAGIKARP_MASK1_FORM
	cry SWIMMON
	waitbutton
	closepokepic
	jumpthistext

	text "A Swimmon is swimming around."
	done

CeladonUniversityHyperTestRoomBookshelf1Text:
	text "This book has a bookmark in it."

	para "Someone's not done with it yet!"
	done

CeladonUniversityHyperTestRoomBookshelf2Text:
	text "It's a copy of Nintendo Power!"

	para "A Gatomon picture fills the"
	line "front cover."
	done

CeladonUniversityHyperTestRoomComputer:
	jumpthistext

	text "There's a file on the desktop"
	line "named questions.txt."

	para "Better not cheat!"
	done
