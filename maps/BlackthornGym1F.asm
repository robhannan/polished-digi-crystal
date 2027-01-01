BlackthornGym1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, BlackthornGym1FBoulderCallback

	def_warp_events
	warp_event  4, 17, BLACKTHORN_CITY, 1
	warp_event  5, 17, BLACKTHORN_CITY, 1
	warp_event  1,  7, BLACKTHORN_GYM_2F, 1
	warp_event  7,  9, BLACKTHORN_GYM_2F, 2
	warp_event  2,  6, BLACKTHORN_GYM_2F, 3
	warp_event  7,  7, BLACKTHORN_GYM_2F, 4
	warp_event  7,  6, BLACKTHORN_GYM_2F, 5

	def_coord_events

	def_bg_events
	bg_event  3, 15, BGEVENT_READ, BlackthornGymStatue
	bg_event  6, 15, BGEVENT_READ, BlackthornGymStatue

	def_object_events
	object_event  5,  3, SPRITE_CLAIR, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, BlackthornGymClairScript, -1
	object_event  7, 15, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, BlackthornGymGuyScript, -1
	object_event  1, 14, SPRITE_DRAGON_TAMER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerDragonTamerPaul, -1
	object_event  6,  6, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerCooltrainermMike, -1
	object_event  9,  2, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerCooltrainerfLola, -1

BlackthornGym1FBoulderCallback:
	checkevent EVENT_BOULDER_IN_BLACKTHORN_GYM_1
	iffalsefwd .skip1
	changeblock 8, 2, $3b
.skip1
	checkevent EVENT_BOULDER_IN_BLACKTHORN_GYM_2
	iffalsefwd .skip2
	changeblock 2, 4, $3a
.skip2
	checkevent EVENT_BOULDER_IN_BLACKTHORN_GYM_3
	iffalsefwd .skip3
	changeblock 8, 6, $3b
.skip3
	endcallback

BlackthornGymStatue:
	gettrainername CLAIR, 1, STRING_BUFFER_4
	checkflag ENGINE_RISINGBADGE
	iftruefwd .Beaten
	jumpstd gymstatue1
.Beaten:
	readvar VAR_BADGES
	ifgreater 15, .LyraToo
	jumpstd gymstatue2
.LyraToo
	jumpstd gymstatue3

BlackthornGymClairScript:
	checkflag ENGINE_RISINGBADGE
	iftrue_jumptextfaceplayer ClairPokemonLeagueDirectionsText
	checkevent EVENT_BEAT_CLAIR
	iftrue_jumptextfaceplayer .TooMuchToExpectText
	showtextfaceplayer .IntroText
	winlosstext .WinText, 0
	loadtrainer CLAIR, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_CLAIR
	showtext .GoToDragonsDenText
	setevent EVENT_BEAT_DRAGON_TAMER_PAUL
	setevent EVENT_BEAT_COOLTRAINERM_CODY
	setevent EVENT_BEAT_COOLTRAINERM_MIKE
	setevent EVENT_BEAT_COOLTRAINERF_FRAN
	setevent EVENT_BEAT_COOLTRAINERF_LOLA
	clearevent EVENT_MAHOGANY_MART_OWNERS
	setevent EVENT_BLACKTHORN_CITY_GRAMPS_BLOCKS_DRAGONS_DEN
	clearevent EVENT_BLACKTHORN_CITY_GRAMPS_NOT_BLOCKING_DRAGONS_DEN
	end

.IntroText:
	text "I am Clair."

	para "The world's best dragon master."

	para "I can hold my own against even"
	line "the #mon League's Elite Four."

	para "Do you still want to take"
	line "me on?"

	para "…Fine."
	line "Let's do it!"

	para "As a Gym Leader,"

	para "I will use my full power against"
	line "any opponent!"
	done

.WinText:
	text "I lost?"

	para "I don't believe it. There must be"
	line "some mistake…"
	done

.GoToDragonsDenText:
	text "I won't admit this."

	para "I may have lost,"

	para "but you're still not ready for"
	line "the #mon League."

	para "I know. You should take the"
	line "Dragon-master challenge."

	para "Behind this Gym is a place"
	line "called Dragon's Den."

	para "There is a small shrine at"
	line "its center."
	cont "Go there."

	para "If you can prove that you've"
	line "lost your lazy ideals,"

	para "I will recognize you as a trainer"
	line "worthy of a Gym Badge!"
	done

.TooMuchToExpectText:
	text "What's the matter?"

	para "Is it too much to expect"
	line "of you?"
	done

ClairPokemonLeagueDirectionsText:
	text "What's the matter?"

	para "Aren't you headed to the"
	line "#mon League?"

	para "Do you know how to get there?"

	para "From here, go to New Bark Town."
	line "Then Surf east."

	para "The route there is very tough."

	para "Don't you dare lose at the"
	line "#mon League!"

	para "If you do, I'll feel even worse"
	line "about having lost to you!"

	para "Give it everything you've got."
	done

BlackthornGymGuyScript:
	checkevent EVENT_BEAT_CLAIR
	iftrue_jumptextfaceplayer .WinText
	jumpthistextfaceplayer

	text "Yo! Champ in making!"

	para "It's been a long journey, but we"
	line "are almost done! Count on me!"

	para "Clair uses the mythical and"
	line "sacred Dragon-type #mon."

	para "You can't damage them"
	line "very easily."

	para "But you know,"

	para "they're supposed to be weak"
	line "against Ice-type moves."
	done

.WinText:
	text "You were great to beat Clair!"

	para "All that's left is the #mon"
	line "League challenge."

	para "You're on the way to becoming"
	line "the #mon Champion!"
	done

GenericTrainerDragonTamerPaul:
	generictrainer DRAGON_TAMER, PAUL, EVENT_BEAT_DRAGON_TAMER_PAUL, .SeenText, .BeatenText

	text "Lance told you that he'd like to"
	line "see you again?"

	para "Not a chance!"
	done

.SeenText:
	text "Your first battle against"
	line "dragons?"

	para "I'll show you how tough"
	line "they are!"
	done

.BeatenText:
	text "My dragon #mon lost?"
	done

GenericTrainerCooltrainermMike:
	generictrainer COOLTRAINERM, MIKE, EVENT_BEAT_COOLTRAINERM_MIKE, .SeenText, .BeatenText

	text "I know my shortcomings now."

	para "Thanks for showing me!"
	done

.SeenText:
	text "My chance of losing? Not even"
	line "one percent!"
	done

.BeatenText:
	text "That's odd."
	done

GenericTrainerCooltrainerfLola:
	generictrainer COOLTRAINERF, LOLA, EVENT_BEAT_COOLTRAINERF_LOLA, .SeenText, .BeatenText

	text "Dragons are weak against"
	line "Dragon-type moves."
	done

.SeenText:
	text "Dragons are sacred #mon."

	para "They are full of life energy."

	para "If you're not serious, you won't"
	line "be able to beat them."
	done

.BeatenText:
	text "Way to go!"
	done
