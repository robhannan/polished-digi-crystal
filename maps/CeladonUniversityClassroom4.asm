CeladonUniversityClassroom4_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2, 11, CELADON_UNIVERSITY_1F, 9
	warp_event  3, 11, CELADON_UNIVERSITY_1F, 9

	def_coord_events

	def_bg_events
	bg_event  2,  0, BGEVENT_JUMPTEXT, CeladonUniversityClassroom4BlackboardText
	bg_event  3,  0, BGEVENT_JUMPTEXT, CeladonUniversityClassroom4BlackboardText
	bg_event  4,  0, BGEVENT_JUMPTEXT, CeladonUniversityClassroom4BlackboardText
	bg_event  6,  1, BGEVENT_READ, CeladonUniversityClassroom4Bookshelf1
	bg_event  7,  1, BGEVENT_JUMPTEXT, CeladonUniversityClassroom4Bookshelf2Text

	def_object_events
	object_event  5,  2, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CeladonUniversityClassroom4RaymondScript, -1
	object_event  2,  1, SPRITE_CANDELA, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, (1 << MORN) | (1 << DAY), 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityClassroom4CandelaText, -1
	object_event  2,  1, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, (1 << EVE) | (1 << NITE), PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityClassroom4TeacherText, -1
	object_event  2,  5, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityClassroom4Bug_catcherText, -1
	object_event  3,  7, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityClassroom4FisherText, -1
	object_event  5,  7, SPRITE_AROMA_LADY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonUniversityClassroom4LadyText, -1
	object_event  4,  9, SPRITE_RICH_BOY, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, CeladonUniversityClassroom4Rich_boyScript, -1

	object_const_def
	const CELADONUNIVERSITYCLASSROOM4_RAYMOND

CeladonUniversityClassroom4RaymondScript:
	faceplayer
	checkevent EVENT_BEAT_COOLTRAINERM_RAYMOND
	iftruefwd .Beaten
	opentext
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
	setlasttalked CELADONUNIVERSITYCLASSROOM4_RAYMOND
	loadtrainer COOLTRAINERM, COOLTRAINERM_RAYMOND
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_COOLTRAINERM_RAYMOND
.Beaten
	opentext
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
	text "Hey! I'm Raymond! Just call"
	line "me Ray."

	para "I'm one of top four trainers at"
	line "Celadon University."

	para "We're known as the Celadon"
	line "Four!"

	para "Want to see our skill yourself?"

	para "Let's have a match! Unless"
	line "you're afraid to lose."
	done

.IntroText2:
	text "Hey! I'm Raymond! Just call"
	line "me Ray."

	para "I'm one of the Celadon Four!"

	para "You're looking to fight us all?"

	para "Let's have a match! Unless"
	line "you're afraid to lose."
	done

.NoBattleText:
	text "I knew you were scared."
	done

.SeenText:
	text "Let's do this!"
	done

.BeatenText:
	text "Ohhhh nooooo!"
	done

.AfterText1:
	text "How could this be? I'm one of"
	line "the Celadon Four!"

	para "I may have lost, but my three"
	line "pals will avenge me."

	para "Go find them yourself!"
	done

.AfterText2:
	text "You've beaten all of the"
	line "Celadon Four?"

	para "No way!"

	para "…Fine. I guess you've earned"
	line "this."
	done

.FinalText:
	text "If you've conquered the Celadon"
	line "Four, you can bear any burden."
	done

CeladonUniversityClassroom4CandelaText:
	text "Hi! I'm Candela."
	line "I teach #mon Battling!"

	para "I'm researching ways to enhance"
	line "#mon's natural power"

	para "in the pursuit of strength."
	done

CeladonUniversityClassroom4TeacherText:
	text "Candela? She only teaches"
	line "during the day."
	done

CeladonUniversityClassroom4Bug_catcherText:
	text "My lecturer said my #mon"
	line "could really battle"

	para "with the best of them."

	para "Its potential was the best she'd"
	line "ever seen!"
	done

CeladonUniversityClassroom4FisherText:
	text "The prof said my #mon was"
	line "a wonder!"

	para "It's a breathtaking #mon."
	done

CeladonUniversityClassroom4LadyText:
	text "The professor said my #mon"
	line "simply amazed her."

	para "I guess it really can accomplish"
	line "anything!"
	done

CeladonUniversityClassroom4Rich_boyScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_ABILITY_CAP_IN_UNIVERSITY
	iftruefwd .GotItem
	writetext .Text1
	promptbutton
	verbosegiveitem ABILITY_CAP, iffalse_endtext
	setevent EVENT_GOT_ABILITY_CAP_IN_UNIVERSITY
.GotItem:
	writetext .Text2
	waitendtext

.Text1:
	text "We're learning about #mon"
	line "abilities."

	para "Some species can have more"
	line "than one ability."

	para "Use this to switch between"
	line "them!"
	done

.Text2:
	text "There are some rare “hidden"
	line "abilities”"

	para "that an Ability Cap can't change."

	para "But! If a #mon holding an"
	line "Ability Cap has a Digi-egg,"

	para "its baby might have a"
	line "hidden ability!"
	done

CeladonUniversityClassroom4BlackboardText:
	text "Be aware of these factors"
	line "in battle:"
	cont "- Type chart"
	cont "- Move effects"
	cont "- Move categories"
	cont "- Conditions"
	cont "- Held items"
	cont "- Base stats"
	cont "- Effort values"
	cont "- Natures"
	cont "- Abilities"
	cont "- Weather"
	cont "- Others?"
	done

CeladonUniversityClassroom4Bookshelf1:
	checkevent EVENT_GOT_X_SP_ATK_IN_UNIVERSITY
	iftrue_jumptext .Text2
	opentext
	writetext .Text1
	promptbutton
	verbosegiveitem X_SP_ATK, iffalse_endtext
	setevent EVENT_GOT_X_SP_ATK_IN_UNIVERSITY
	endtext

.Text1:
	text "This bookcase is a mess!"

	para "<PLAYER> straightened up"
	line "the books."

	para "…Oh?"
	done

.Text2:
	text "This bookcase is all neat"
	line "and tidy."
	done

CeladonUniversityClassroom4Bookshelf2Text:
	text "It's a #mon coloring book."

	para "What's this doing here?"
	done
