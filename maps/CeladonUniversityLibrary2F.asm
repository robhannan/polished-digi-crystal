CeladonUniversityLibrary2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7,  0, CELADON_UNIVERSITY_LIBRARY_1F, 3

	def_coord_events

	def_bg_events
	bg_event  4,  0, BGEVENT_JUMPTEXT, CeladonUniversityLibrary1FSignpost1Text
	bg_event 10,  0, BGEVENT_JUMPTEXT, CeladonUniversityLibrary1FSignpost2Text
	bg_event  0,  3, BGEVENT_JUMPTEXT, CeladonUniversityLibrary2FBookshelf1Text
	bg_event  1,  3, BGEVENT_JUMPTEXT, CeladonUniversityLibrary2FBookshelf2Text
	bg_event  2,  3, BGEVENT_JUMPTEXT, CeladonUniversityLibrary2FBookshelf3Text
	bg_event  3,  3, BGEVENT_JUMPTEXT, CeladonUniversityLibrary2FBookshelf4Text
	bg_event  4,  3, BGEVENT_JUMPTEXT, CeladonUniversityLibrary2FBookshelf5Text
	bg_event  5,  3, BGEVENT_JUMPTEXT, CeladonUniversityLibrary2FBookshelf6Text
	bg_event  8,  3, BGEVENT_JUMPTEXT, CeladonUniversityLibrary2FBookshelf7Text
	bg_event  9,  3, BGEVENT_JUMPTEXT, CeladonUniversityLibrary2FBookshelf8Text
	bg_event 10,  3, BGEVENT_JUMPTEXT, CeladonUniversityLibrary2FBookshelf9Text
	bg_event 11,  3, BGEVENT_JUMPTEXT, CeladonUniversityLibrary2FBookshelf10Text
	bg_event 12,  3, BGEVENT_JUMPTEXT, CeladonUniversityLibrary2FBookshelf11Text
	bg_event 13,  3, BGEVENT_JUMPTEXT, CeladonUniversityLibrary2FBookshelf12Text
	bg_event  6,  7, BGEVENT_JUMPTEXT, CeladonUniversityLibrary2FBookshelf13Text
	bg_event  7,  7, BGEVENT_JUMPTEXT, CeladonUniversityLibrary2FBookshelf14Text
	bg_event  8,  7, BGEVENT_JUMPTEXT, CeladonUniversityLibrary2FBookshelf15Text
	bg_event  9,  7, BGEVENT_JUMPTEXT, CeladonUniversityLibrary2FBookshelf16Text
	bg_event 10,  7, BGEVENT_JUMPTEXT, CeladonUniversityLibrary2FBookshelf17Text
	bg_event 11,  7, BGEVENT_JUMPTEXT, CeladonUniversityLibrary2FBookshelf18Text
	bg_event 12,  7, BGEVENT_JUMPTEXT, CeladonUniversityLibrary2FBookshelf19Text
	bg_event 13,  7, BGEVENT_JUMPTEXT, CeladonUniversityLibrary2FBookshelf20Text
	bg_event  1,  6, BGEVENT_RIGHT, CeladonUniversityLibrary2FComputer1
	bg_event  3,  6, BGEVENT_RIGHT, CeladonUniversityLibrary2FComputer2
	bg_event  1,  8, BGEVENT_RIGHT, CeladonUniversityLibrary2FComputer3
	bg_event  3,  8, BGEVENT_RIGHT, CeladonUniversityLibrary2FComputer1
	bg_event  1, 10, BGEVENT_RIGHT, CeladonUniversityLibrary2FComputer1
	bg_event  3, 10, BGEVENT_RIGHT, CeladonUniversityLibrary2FComputer4

	def_object_events
	object_event  3,  4, SPRITE_COSPLAYER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityLibrary2FCosplayerText, -1
	object_event 11,  5, SPRITE_CUTE_GIRL, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityLibrary2FLassText, -1
	object_event  0,  9, SPRITE_ARTIST, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CeladonUniversityLibrary2FArtistScript, -1
	object_event  2, 11, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityLibrary2FSuper_nerdText, -1
	object_event  8, 11, SPRITE_BATTLE_GIRL, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityLibrary2FCooltrainerfText, -1
	object_event 11, 10, SPRITE_SCHOOLBOY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityLibrary2FYoungsterText, -1
	itemball_event  0,  1, TIMER_BALL, 1, EVENT_CELADON_UNIVERSITY_LIBRARY_2F_TIMER_BALL

CeladonUniversityLibrary2FCosplayerText:
	text "It's great being in the city!"

	para "I can wear my costume in public"
	line "and people don't bat an eye!"
	done

CeladonUniversityLibrary2FLassText:
	text "Never judge a book by its cover."

	para "Sometimes even the dullest"
	line "exterior can"

	para "hide the best stories."
	done

CeladonUniversityLibrary2FArtistScript:
	showtext .Text1
	showtextfaceplayer .Text2
	turnobject LAST_TALKED, RIGHT
	end

.Text1:
	text "“Tentomon gazed into Palmon's"
	line "deep green eyes…”"
	done

.Text2:
	text "Huh? Go away!"

	para "It's rude to read over"
	line "someone's shoulder!"
	done

CeladonUniversityLibrary2FSuper_nerdText:
	text "The “net send” command will"
	line "show a message"

	para "on everyone else's computer"
	line "screen!"

	para "Hmm, what to send…"

	para "“Free pizza in Prof.Westwood's"
	line "office!”"

	para "Hehehe."
	done

CeladonUniversityLibrary2FCooltrainerfText:
	text "This is my book. And I'm going"
	line "to READ IT!"
	done

CeladonUniversityLibrary2FYoungsterText:
	text "I'm reading about a legendary"
	line "#mon"

	para "with the power to distort space."

	para "It's pretty scary…"
	done

CeladonUniversityLibrary2FBookshelf1Text:
	text "It's a book containing #mon of"
	line "an ancient alphabet."

	para "With one of each kind, they can"
	line "grant wishes."
	done

CeladonUniversityLibrary2FBookshelf2Text:
	text "This book is falling apart."

	para "The title is no longer readable,"

	para "but there's a picture of a"
	line "#mon wearing heavy armor."
	done

CeladonUniversityLibrary2FBookshelf3Text:
	text "It's a book with a giant padlock"
	line "on the cover."

	para "Better leave it alone."
	done

CeladonUniversityLibrary2FBookshelf4Text:
	text "This book's written in a"
	line "foreign language!"

	para "Better put it back…"
	done

CeladonUniversityLibrary2FBookshelf5Text:
	text "Behind these books…"

	para "Nope. There's nothing here."
	done

CeladonUniversityLibrary2FBookshelf6Text:
	text "It's a book about #mon that"
	line "have regional differences."

	para "There's a picture of an"
	line "Angewomon that looks a"
	cont "little strange…"
	done

CeladonUniversityLibrary2FBookshelf7Text:
	text "It's a book about #mon"
	line "Contests."

	para "An impressive-looking building"
	line "is pictured on the cover."
	done

CeladonUniversityLibrary2FBookshelf8Text:
	text "A boy is shown riding a #mon"
	line "on the cover of this book."

	para "“How to Train Your Kimeramon”"
	line "is written in bold."
	done

CeladonUniversityLibrary2FBookshelf9Text:
	text "It's a book depicting a world"
	line "inhabited entirely by #mon!"

	para "“Gatomon's Adventures"
	line "in #Park”"

	para "is written on the cover."
	done

CeladonUniversityLibrary2FBookshelf10Text:
	text "It's a book about an island of"
	line "giant #mon robots."

	para "“#mon Robotics” by Anne"
	line "Droid…"
	done

CeladonUniversityLibrary2FBookshelf11Text:
	text "“Forgive and Forget” by"
	line "Saul Goode."

	para "There's a picture of a man with"
	line "a big grin."
	done

CeladonUniversityLibrary2FBookshelf12Text:
	text "“Weightlessness” by Andy"
	line "Gravity. Sounds flighty!"
	done

CeladonUniversityLibrary2FBookshelf13Text:
	text "It's a book explaining the"
	line "biology of #mon."

	para "It's enormous!"
	done

CeladonUniversityLibrary2FBookshelf14Text:
	text "This book is covered in"
	line "cobwebs."

	para "Guess it hasn't been read in"
	line "a while."
	done

CeladonUniversityLibrary2FBookshelf15Text:
	text "It's a book depicting a"
	line "fearsome #mon."

	para "“Absofusion and the Tao Trio”"
	line "is written in big letters."
	done

CeladonUniversityLibrary2FBookshelf16Text:
	text "“Ancient #mopolis: A History"
	line "of Extinct #mon”"

	para "Sounds interesting!"
	done

CeladonUniversityLibrary2FBookshelf17Text:
	text "It's a book titled “Typecasting:"
	line "The Mystery of Stingmon”."
	done

CeladonUniversityLibrary2FBookshelf18Text:
	text "It's a book about an ancient"
	line "tree guarded by three titans."

	para "It looks almost magical."
	done

CeladonUniversityLibrary2FBookshelf19Text:
	text "It's a copy of the original route"
	line "for the Magnet Train!"

	para "It shows a planned stop-off"
	line "station in Ecruteak City."
	done

CeladonUniversityLibrary2FBookshelf20Text:
	text "Red books, blue books, yellow"
	line "books, green books…"

	para "Books of every color!"
	done

CeladonUniversityLibrary2FComputer1:
	jumpthistext

	text "There's a login screen with a"
	line "background image of a Swimmon."
	done

CeladonUniversityLibrary2FComputer2:
	jumpthistext

	text "Someone forgot to log out!"
	done

CeladonUniversityLibrary2FComputer3:
	jumpthistext

	text "There's a story full of grammar"
	line "and spelling errors."
	done

CeladonUniversityLibrary2FComputer4:
	jumpthistext

	text "There's a web page about how"
	line "to be a “l33t h4x0r”."
	done
