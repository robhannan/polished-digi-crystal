CeladonUniversityClassroom2_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2, 11, CELADON_UNIVERSITY_1F, 7
	warp_event  3, 11, CELADON_UNIVERSITY_1F, 7

	def_coord_events

	def_bg_events
	bg_event  2,  0, BGEVENT_JUMPTEXT, CeladonUniversityClassroom2BlackboardText
	bg_event  3,  0, BGEVENT_JUMPTEXT, CeladonUniversityClassroom2BlackboardText
	bg_event  4,  0, BGEVENT_JUMPTEXT, CeladonUniversityClassroom2BlackboardText
	bg_event  6,  1, BGEVENT_JUMPTEXT, CeladonUniversityClassroom2Bookshelf1Text
	bg_event  7,  1, BGEVENT_JUMPTEXT, CeladonUniversityClassroom2Bookshelf2Text

	def_object_events
	object_event  2,  1, SPRITE_BLANCHE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, (1 << MORN) | (1 << DAY), 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityClassroom2BlancheText, -1
	object_event  2,  1, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, (1 << EVE) | (1 << NITE), PAL_NPC_BLUE, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityClassroom2TeacherText, -1
	object_event  4,  5, SPRITE_SCHOOLBOY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityClassroom2YoungsterText, -1
	object_event  2,  7, SPRITE_CHILD, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_PURPLE, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityClassroom2ChildText, -1
	object_event  5,  7, SPRITE_LADY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityClassroom2LadyText, -1
	object_event  3,  9, SPRITE_COOL_DUDE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, CeladonUniversityClassroom2CooltrainermScript, -1

CeladonUniversityClassroom2BlancheText:
	text "I am Blanche."
	line "I teach History here."

	para "We must learn from history, or"
	line "we will be doomed to repeat it."
	done

CeladonUniversityClassroom2TeacherText:
	text "I'm afraid Blanche isn't available."

	para "They only teach during the day."
	done

CeladonUniversityClassroom2YoungsterText:
	text "Flipping through my notes at"
	line "the speed of--YOW! Paper cut…"
	done

CeladonUniversityClassroom2ChildText:
	text "We just had a lecture on Prof."
	line "Westwood's contributions"

	para "to the Digivice."

	para "I heard that towards the end he"
	line "got lazy"

	para "and just made some of it up!"
	done

CeladonUniversityClassroom2LadyText:
	text "You're from Johto? That region"
	line "has such fascinating history!"
	done

CeladonUniversityClassroom2CooltrainermScript:
	showtext .Text1
	showtextfaceplayer .Text2
	turnobject LAST_TALKED, UP
	end

.Text1: ; text > text
	text "…Zzz…"
	line "Aah!"
	done

.Text2:
	text "Ahem."

	para "Sorry about that--you"
	line "startled me."

	para "I stayed up late to finish"
	line "an assignment,"

	para "so now I'm exhausted."
	done

CeladonUniversityClassroom2BlackboardText:
	text "There's a timeline of recent"
	line "history."

	para "400 years ago: Toxic move"
	line "invented."

	para "71 years ago: modern #"
	line "Ball developed."

	para "27 years ago: first Moon"
	line "landing."

	para "Three years ago: first virtual"
	line "#mon created."

	para "“Hypothesis: technology"
	line "grows exponentially.”"
	done

CeladonUniversityClassroom2Bookshelf1Text:
	text "It's a book about"
if DEF(FAITHFUL)
	line "how the Brass"
	cont "Tower in Ecruteak"

	para "City burned down"
	line "150 years ago."
else
	line "how the Gong Tower"
	cont "in Ecruteak City"

	para "burned down 150 years ago."
endc
	done

CeladonUniversityClassroom2Bookshelf2Text:
	text "It's a book of slang terms from"
	line "the 1980s."
	cont "Heavy!"
	done
