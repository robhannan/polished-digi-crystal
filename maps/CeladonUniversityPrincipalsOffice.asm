CeladonUniversityPrincipalsOffice_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, CELADON_UNIVERSITY_1F, 5
	warp_event  3,  7, CELADON_UNIVERSITY_1F, 5

	def_coord_events

	def_bg_events
	bg_event  2,  0, BGEVENT_JUMPTEXT, CeladonUniversityPrincipalsOfficeSignpost1Text
	bg_event  3,  0, BGEVENT_JUMPTEXT, CeladonUniversityPrincipalsOfficeSignpost2Text
	bg_event  5,  4, BGEVENT_RIGHT, CeladonUniversityPrincipalsOfficeComputer
	bg_event  1,  1, BGEVENT_JUMPTEXT, CeladonUniversityPrincipalsOfficeBookshelfText

	def_object_events
	object_event  2,  2, SPRITE_MATSUMOTO, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CeladonUniversityPrincipalsOfficeMatsumotoScript, -1

CeladonUniversityPrincipalsOfficeMatsumotoScript:
	checkevent EVENT_GOT_RARE_CANDY_IN_UNIVERSITY
	iftrue_jumptextfaceplayer .Text2
	faceplayer
	opentext
	writetext .Text1
	promptbutton
	verbosegiveitem RARE_CANDY, iffalse_endtext
	setevent EVENT_GOT_RARE_CANDY_IN_UNIVERSITY
	jumpthisopenedtext

.Text2:
	text "I work hard to keep this place"
	line "running smoothly,"

	para "so I unwind with candy every"
	line "now and then."
	done

.Text1:
	text "Hello there, young trainer!"

	para "I am Professor Matsumoto."

	para "I'm the principal of Celadon"
	line "University."

	para "But you can call me your pal!"

	para "Here, have some candy from my"
	line "desk stash."
	done

CeladonUniversityPrincipalsOfficeSignpost1Text:
	text "It's Prof.Matsumoto's degree"
	line "in Education."
	done

CeladonUniversityPrincipalsOfficeSignpost2Text:
	text "It's a picture of Prof.Matsumoto"
	line "in front of a graduating class."
	done

CeladonUniversityPrincipalsOfficeComputer:
	jumpthistext

	text "There's a draft email asking"
	line "alumni for donations."
	done

CeladonUniversityPrincipalsOfficeBookshelfText:
	text "It's a complete set of books of"
	line "the Encyclopedia #monica."
	done
