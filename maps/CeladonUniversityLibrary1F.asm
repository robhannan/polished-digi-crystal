CeladonUniversityLibrary1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  6, 11, CELADON_UNIVERSITY_1F, 4
	warp_event  7, 11, CELADON_UNIVERSITY_1F, 4
	warp_event  7,  0, CELADON_UNIVERSITY_LIBRARY_2F, 1

	def_coord_events

	def_bg_events
	bg_event  4,  0, BGEVENT_JUMPTEXT, CeladonUniversityLibrary1FSignpost1Text
	bg_event 10,  0, BGEVENT_JUMPTEXT, CeladonUniversityLibrary1FSignpost2Text
	bg_event  0,  3, BGEVENT_JUMPTEXT, CeladonUniversityLibrary1FBookshelf1Text
	bg_event  1,  3, BGEVENT_JUMPTEXT, CeladonUniversityLibrary1FBookshelf2Text
	bg_event  2,  3, BGEVENT_JUMPTEXT, CeladonUniversityLibrary1FBookshelf3Text
	bg_event  3,  3, BGEVENT_JUMPTEXT, CeladonUniversityLibrary1FBookshelf4Text
	bg_event  4,  3, BGEVENT_JUMPTEXT, CeladonUniversityLibrary1FBookshelf5Text
	bg_event  5,  3, BGEVENT_JUMPTEXT, CeladonUniversityLibrary1FBookshelf6Text
	bg_event  0,  7, BGEVENT_JUMPTEXT, CeladonUniversityLibrary1FBookshelf7Text
	bg_event  1,  7, BGEVENT_JUMPTEXT, CeladonUniversityLibrary1FBookshelf8Text
	bg_event  2,  7, BGEVENT_JUMPTEXT, CeladonUniversityLibrary1FBookshelf9Text
	bg_event  3,  7, BGEVENT_JUMPTEXT, CeladonUniversityLibrary1FBookshelf10Text
	bg_event  4,  7, BGEVENT_JUMPTEXT, CeladonUniversityLibrary1FBookshelf11Text
	bg_event  5,  7, BGEVENT_JUMPTEXT, CeladonUniversityLibrary1FBookshelf12Text

	def_object_events
	object_event  6,  3, SPRITE_AROMA_LADY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityLibrary1FLadyText, -1
	object_event 11,  7, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityLibrary1FGentlemanText, -1
	object_event  0,  5, SPRITE_BATTLE_GIRL, SPRITEMOVEDATA_WANDER, 1, 1, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityLibrary1FCooltrainerfText, -1
	object_event  9,  5, SPRITE_GAMEBOY_KID, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, CeladonUniversityLibrary1FGameboyKidScript, -1
	object_event  3,  8, SPRITE_MATRON, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityLibrary1FPokefan_fText, -1
	object_event 11,  3, SPRITE_COOL_DUDE, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_PURPLE, OBJECTTYPE_SCRIPT, 0, CeladonUniversityLibrary1FCooltrainermScript, -1
	object_event  2, 11, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityLibrary1FTeacherText, -1
	object_event 10,  7, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptext, CeladonUniversityLibrary1FBookText, -1

CeladonUniversityLibrary1FLadyText:
	text "This library is on university"
	line "grounds,"

	para "but it's open for anyone to use."

	para "Isn't that great?"
	done

CeladonUniversityLibrary1FGentlemanText:
	text "Shh! Can't you see I'm"
	line "reading here?"
	done

CeladonUniversityLibrary1FCooltrainerfText:
	text "Prof.Oak used to teach here,"

	para "so the library has copies of all"
	line "his journal articles."

	para "I've read each one cover"
	line "to cover!"
	done

CeladonUniversityLibrary1FGameboyKidScript:
	showtextfaceplayer .Text
	turnobject LAST_TALKED, DOWN
	end

.Text:
	text "My Digivice has a game upgrade."

	para "I'm playing Tetris!"
	done

CeladonUniversityLibrary1FPokefan_fText:
	text "We have a mutual lending"
	line "agreement"

	para "with Canalave Library in Sinnoh."
	done

CeladonUniversityLibrary1FCooltrainermScript:
	checkevent EVENT_GOT_FOCUS_BAND_IN_UNIVERSITY
	iftrue_jumptextfaceplayer .Text2
	faceplayer
	opentext
	writetext .Text1
	promptbutton
	verbosegiveitem FOCUS_BAND, iffalse_endtext
	setevent EVENT_GOT_FOCUS_BAND_IN_UNIVERSITY
	jumpopenedtext .Text2

.Text1:
	text "I have a big test coming up, so"
	line "I'm planning to be here a while."

	para "I just need to hang in there."

	para "This is what helps me out."
	done

.Text2:
	text "If you want your #mon to"
	line "hang in there, give them that"
	cont "Focus Band."
	done

CeladonUniversityLibrary1FTeacherText:
	text "I'm the head librarian."

	para "If you need anything, just"
	line "shout."

	para "Quietly, though. This IS"
	line "a library."
	done

CeladonUniversityLibrary1FBookText:
	text "It's a book about flower"
	line "arranging."

	para "A Sunflora is on the cover."
	done

CeladonUniversityLibrary1FSignpost1Text:
	text "Please do not disturb students"
	line "reading in the library."
	done

CeladonUniversityLibrary1FSignpost2Text:
	text "Please do not bring food or"
	line "beverages into the library."
	done

CeladonUniversityLibrary1FBookshelf1Text:
	text "Huh? Someone left an old"
	line "photograph in this book."

	para "Erika and a man with a gentle"
	line "smile are posing"

	para "happily alongside a Goblimon."
	done

CeladonUniversityLibrary1FBookshelf2Text:
	text "It's a photo album containing"
	line "many pictures of #mon."

	para "“Todd Snap's Scrapfolio” is"
	line "written on the cover."
	done

CeladonUniversityLibrary1FBookshelf3Text:
	text "It's a book about a man who"
	line "taught his #mon"

	para "to play a musical instrument."

	para "They seem the best of friends."
	done

CeladonUniversityLibrary1FBookshelf4Text:
	text "It's a book about #mon"
	line "palindromes."

	para "There's an Eevee and a"
	line "Girafarig on the cover."
	done

CeladonUniversityLibrary1FBookshelf5Text:
	text "This book is about Toy #mon"
	line "that come"

	para "to life after being wound up by"
	line "a Wonder Key."

	para "They look kinda cute."
	done

CeladonUniversityLibrary1FBookshelf6Text:
	text "It's a book about a #mon"
	line "puppet that can't tell lies."

	para "“Pinpokéo” is written on"
	line "the cover."
	done

CeladonUniversityLibrary1FBookshelf7Text:
	text "It's a bo…"
	line "wait…"

	para "This is a video game!"

	para "A #mon pinball machine is"
	line "shown proudly on the box art."
	done

CeladonUniversityLibrary1FBookshelf8Text:
	text "It's a book written by a fishing"
	line "guru providing advice"

	para "to new anglers."

	para "“Odds and Rods” is written on"
	line "the cover."
	done

CeladonUniversityLibrary1FBookshelf9Text:
	text "It's a manual explaining the"
	line "#mon Trading Card game."
	done

CeladonUniversityLibrary1FBookshelf10Text:
	text "It's a cookbook full of"
	line "#mon-themed recipes!"

	para "Candlemon Jello, Guilmon"
	line "Chutney, Munchlax Snacks…"
	done

CeladonUniversityLibrary1FBookshelf11Text:
	text "It's a guide to Poffin blending."

	para "A famous #mon breeder is on"
	line "the cover."
	done

CeladonUniversityLibrary1FBookshelf12Text:
	text "“The Secret Life of Laughter”"
	line "by Joe King. Puntastic!"
	done
