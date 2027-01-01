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
	iftruefwd .HasBadge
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

.HasBadge:
	; Davis gives the Digimental in Dragon's Den, unless the Bag was full.
	checkevent EVENT_GOT_TM59_DRAGON_PULSE
	iffalse_jumptextfaceplayer ClairPokemonLeagueDirectionsText
	checkevent EVENT_GOT_DIGIMENTAL_OF_MIRACLES
	iftrue_jumptextfaceplayer ClairPokemonLeagueDirectionsText
	faceplayer
	opentext
	writetext ClairMiraclesText ; in DragonsDenB1F.asm
	promptbutton
	verbosegiveitem DIGIMENTAL_MIRACLES, iffalse_endtext
	setevent EVENT_GOT_DIGIMENTAL_OF_MIRACLES
	jumpopenedtext ClairPokemonLeagueDirectionsText

.IntroText:
	text "Yo! I'm Davis, the best Gym"
	line "Leader in Johto!"

	para "OK, so maybe I'm the only one"
	line "who says that."

	para "But Veemon believes in me, and"
	line "that's all I need!"

	para "I never give up, no matter who"
	line "I'm up against."

	para "Ready? Let's kick it up a notch!"
	done

.WinText:
	text "Aw, man! We lost?"

	para "And I was so sure we had you!"
	done

.GoToDragonsDenText:
	text "That was some battle! But I"
	line "can't just hand over the last"

	para "Badge."

	para "The Master says everyone has"
	line "to take the Dragon-master"

	para "challenge first. I had to do it"
	line "too!"

	para "Behind this Gym is a place"
	line "called Dragon's Den."

	para "There's a small shrine at its"
	line "center. Go there."

	para "If you prove what's in your"
	line "heart, I'll give you the Badge"

	para "myself!"
	done

.TooMuchToExpectText:
	text "What's the matter?"

	para "You're not giving up, are you?"
	line "No way!"
	done

ClairPokemonLeagueDirectionsText:
	text "Aren't you headed to the #mon"
	line "League?"

	para "Do you know how to get there?"

	para "From here, go to New Bark Town."
	line "Then Surf east."

	para "It's a really tough route."

	para "Don't you dare lose at the"
	line "#mon League!"

	para "You beat me, so you're carrying"
	line "my pride too. Give it everything"

	para "you've got!"
	done

BlackthornGymGuyScript:
	checkevent EVENT_BEAT_CLAIR
	iftrue_jumptextfaceplayer .WinText
	jumpthistextfaceplayer

	text "Yo! Champ in making!"

	para "It's been a long journey, but we"
	line "are almost done! Count on me!"

	para "Davis is a hothead, and his"
	line "Dragon-type #mon hit just as"

	para "hard!"

	para "You can't damage them very"
	line "easily."

	para "But you know, they're supposed"
	line "to be weak against Ice-type"

	para "moves."
	done

.WinText:
	text "You were great to beat Davis!"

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
