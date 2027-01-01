CeladonUniversityClassroom3_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2, 11, CELADON_UNIVERSITY_1F, 8
	warp_event  3, 11, CELADON_UNIVERSITY_1F, 8

	def_coord_events

	def_bg_events
	bg_event  2,  0, BGEVENT_JUMPTEXT, CeladonUniversityClassroom3BlackboardText
	bg_event  3,  0, BGEVENT_JUMPTEXT, CeladonUniversityClassroom3BlackboardText
	bg_event  4,  0, BGEVENT_JUMPTEXT, CeladonUniversityClassroom3BlackboardText
	bg_event  6,  1, BGEVENT_JUMPTEXT, CeladonUniversityClassroom3Bookshelf1Text
	bg_event  7,  1, BGEVENT_JUMPTEXT, CeladonUniversityClassroom3Bookshelf2Text

	def_object_events
	object_event  2,  1, SPRITE_SPARK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, (1 << MORN) | (1 << DAY), 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityClassroom3SparkText, -1
	object_event  2,  1, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, (1 << EVE) | (1 << NITE), PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityClassroom3TeacherText, -1
	object_event  4,  5, SPRITE_CHILD, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityClassroom3ChildText, -1
	object_event  3,  7, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityClassroom3LassText, -1
	object_event  4,  7, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityClassroom3Super_nerdText, -1

CeladonUniversityClassroom3SparkText:
	text "Hey! I'm Spark."

	para "I teach Science--right now,"
	line "it's #biology."

	para "We're studying how #mon"
	line "reproduce."

	para "Prof.Elm has pioneered the field."

	para "Oh, you know him! Is it true"
	line "that he actually lives in"
	cont "his lab?"
	done

CeladonUniversityClassroom3TeacherText:
	text "Are you looking for Spark?"

	para "He will be back tomorrow"
	line "morning."
	done

CeladonUniversityClassroom3ChildText:
	text "#mon inside # Balls are"
	line "converted to light energy,"

	para "then changed back to matter"
	line "when they're sent out."

	para "Don't worry, it doesn't hurt them"
	line "one bit!"
	done

CeladonUniversityClassroom3LassText:
	text "My instructor said that"
	line "Guardromon is a union of three"

	para "Hagurumon,"

	para "but Guardromon is 10 times"
	line "heavier than Hagurumon."

	para "How does that work?!"
	done

CeladonUniversityClassroom3Super_nerdText:
	text "Have you heard of the"
	line "Electric-type Flamedrmon?"

	para "Its name derives from the unit"
	line "of electric current,"

	para "the “ampere.”"

	para "Rearrange the letters, and"
	line "you'll see!"
	done

CeladonUniversityClassroom3BlackboardText:
	text "'Phylogenetics' is on the board."

	para "“…#mon can be divided into 14"
	line "“Egg groups”, plus Ditto."

	para "Baby #mon cannot breed."

	para "Legendary #mon have not"
	line "been studied.”"
	done

CeladonUniversityClassroom3Bookshelf1Text:
	text "It's a book of prototype designs"
	line "for technological devices."

	para "Hey! An early D-Terminal"
	line "diagram is in here!"
	done

CeladonUniversityClassroom3Bookshelf2Text:
	text "It's a paper written by"
	line "Prof. Silktree."

	para "“Ruins of Alph Investigation"
	line "Report”…"
	done
