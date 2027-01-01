DragonsDenB1F_MapScriptHeader:
	def_scene_scripts
	scene_const SCENE_DRAGONSDENB1F_NOOP
	scene_const SCENE_DRAGONSDENB1F_CLAIR_GIVES_TM

	def_callbacks
	callback MAPCALLBACK_NEWMAP, DragonsDenB1FRivalCallback

	def_warp_events
	warp_event 20,  3, DRAGONS_DEN_1F, 3
	warp_event 19, 29, DRAGON_SHRINE, 1
	warp_event 19, 26, DRAGON_SHRINE, 3
	warp_event 20, 26, DRAGON_SHRINE, 4

	def_coord_events
	coord_event 19, 30, SCENE_DRAGONSDENB1F_CLAIR_GIVES_TM, DragonsDenB1FClairTrigger

	def_bg_events
	bg_event 18, 24, BGEVENT_JUMPTEXT, DragonsDenShrineSignText
	bg_event 33, 29, BGEVENT_ITEM + REVIVE, EVENT_DRAGONS_DEN_B1F_HIDDEN_REVIVE
	bg_event 21, 17, BGEVENT_ITEM + MAX_POTION, EVENT_DRAGONS_DEN_B1F_HIDDEN_MAX_POTION
	bg_event 31, 15, BGEVENT_ITEM + MAX_ELIXIR, EVENT_DRAGONS_DEN_B1F_HIDDEN_MAX_ELIXIR

	def_object_events
	object_event 14, 30, SPRITE_CLAIR, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_DRAGONS_DEN_CLAIR
	object_event 20, 23, SPRITE_RIVAL, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_SCRIPT, 0, DragonsDenB1FRivalScript, EVENT_RIVAL_DRAGONS_DEN
	object_event 20,  8, SPRITE_DRAGON_TAMER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerDragonTamerDarin, -1
	object_event  8,  8, SPRITE_DRAGON_TAMER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerDragonTamerAdam, -1
	object_event  4, 17, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerAceDuoDanandcara1, -1
	object_event  4, 18, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerAceDuoDanandcara2, -1
	object_event 30, 29, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerTwinsLeaandpia1, -1
	object_event 31, 29, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerTwinsLeaandpia2, -1
	itemball_event 35, 16, DRAGON_FANG, 1, EVENT_DRAGONS_DEN_B1F_DRAGON_FANG
	itemball_event 30,  4, CALCIUM, 1, EVENT_DRAGONS_DEN_B1F_CALCIUM
	itemball_event  5, 20, MAX_ELIXIR, 1, EVENT_DRAGONS_DEN_B1F_MAX_ELIXIR
	object_event 19, 26, SPRITE_PAGODA, SPRITEMOVEDATA_PAGODA_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, end, NULL, -1
	object_event 20, 26, SPRITE_PAGODA, SPRITEMOVEDATA_PAGODA_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, end, NULL, -1

	object_const_def
	const DRAGONSDENB1F_CLAIR
	const DRAGONSDENB1F_RIVAL

DragonsDenB1FRivalCallback:
	checkevent EVENT_BEAT_RIVAL_IN_MT_MOON
	iftruefwd .CheckDay
	disappear DRAGONSDENB1F_RIVAL
	endcallback

.CheckDay:
	checkevent EVENT_GOT_RIVALS_EGG
	iffalsefwd .AppearRival
	readvar VAR_WEEKDAY
	ifequalfwd TUESDAY, .AppearRival
	ifequalfwd THURSDAY, .AppearRival
	ifequalfwd SATURDAY, .AppearRival
	disappear DRAGONSDENB1F_RIVAL
	endcallback

.AppearRival:
	appear DRAGONSDENB1F_RIVAL
	endcallback

DragonsDenB1FClairTrigger:
	appear DRAGONSDENB1F_CLAIR
	opentext
	writetext .WaitText
	pause 30
	closetext
	showemote EMOTE_SHOCK, PLAYER, 15
	turnobject PLAYER, LEFT
	playmusic MUSIC_CLAIR
	applymovement DRAGONSDENB1F_CLAIR, .WalksToYouMovement
	opentext
	writetext .GiveTMText
	promptbutton
	verbosegivetmhm TM_DRAGON_PULSE
	setevent EVENT_GOT_TM59_DRAGON_PULSE
	writetext .DescribeDragonPulseText
	promptbutton
	writetext ClairMiraclesText
	promptbutton
	verbosegiveitem DIGIMENTAL_MIRACLES, iffalsefwd .NoRoom
	setevent EVENT_GOT_DIGIMENTAL_OF_MIRACLES
	sjumpfwd .GaveMiracles
.NoRoom:
	writetext .NoRoomText
	promptbutton
.GaveMiracles:
	writetext ClairPokemonLeagueDirectionsText ; in BlackthornGym1F.asm
	waitbutton
	closetext
	applymovement DRAGONSDENB1F_CLAIR, .WalksAwayMovement
	special Special_FadeOutMusic
	pause 30
	special RestartMapMusic
	disappear DRAGONSDENB1F_CLAIR
	setscene SCENE_DRAGONSDENB1F_NOOP
	setmapscene NEW_BARK_TOWN, SCENE_NEWBARKTOWN_LYRA_FINAL
	clearevent EVENT_LYRA_IN_HER_ROOM
	end

.WaitText:
	text "Wait!"
	done

.GiveTMText:
	text "Davis: Sorry for making you jump"
	line "through all those hoops."

	para "Here, take this! You've earned"
	line "it."
	done

.DescribeDragonPulseText:
	text "That contains Dragon Pulse. It's"
	line "one of Paildramon's favorites!"
	done

.NoRoomText:
	text "Your Bag's full? I'll hold on to"
	line "it. Come see me at the Gym!"
	done

.WalksToYouMovement:
	slow_step_right
	slow_step_right
	slow_step_right
	slow_step_right
	step_end

.WalksAwayMovement:
	slow_step_left
	slow_step_left
	slow_step_left
	slow_step_left
	step_end

ClairMiraclesText:
	text "This is the big one. The"
	line "Digimental of Miracles!"

	para "Use it on a Veemon, and it goes"
	line "straight to Magnamon!"
	done

DragonsDenShrineSignText:
	text "Dragon Shrine"

	para "A shrine honoring the dragon"
	line "#mon said"

	para "to have lived in Dragon's Den."
	done

DragonsDenB1FRivalScript:
	playmusic MUSIC_RIVAL_ENCOUNTER
	faceplayer
	opentext
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	iftruefwd .RivalTalkAgain
	checkevent EVENT_GOT_RIVALS_EGG
	iftruefwd .RivalTalk
	writetext .Training1Text
	waitbutton
	writetext .GiveEggText
	promptbutton
	checkevent EVENT_GOT_BUKAMON_FROM_ELM
	iftruefwd .GiveTanemonEgg
	checkevent EVENT_GOT_TANEMON_FROM_ELM
	iftruefwd .GiveKoromonEgg
	giveegg BUKAMON
	sjumpfwd .GotRivalsEgg

.GiveTanemonEgg:
	giveegg TANEMON
	sjumpfwd .GotRivalsEgg

.GiveKoromonEgg:
	giveegg KOROMON
.GotRivalsEgg
	iffalsefwd .PartyAndBoxFull
	writetext .DescribeEggText
	waitbutton
	closetext
	setevent EVENT_GOT_RIVALS_EGG
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	setmapscene ELMS_LAB, SCENE_ELMSLAB_AIDE_GIVES_POKE_BALLS
	special RestartMapMusic
	end

.PartyAndBoxFull:
	writetext .PartyAndBoxFullText
	waitbutton
	closetext
	special RestartMapMusic
	end

.RivalTalk:
	writetext .Training1Text
	waitbutton
	closetext
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	special RestartMapMusic
	end

.RivalTalkAgain:
	writetext .Training2Text
	waitbutton
	closetext
	special RestartMapMusic
	end

.GiveEggText:
	text "…"
	line "Listen."

	para "The #mon I… took from"
	line "the Lab…"

	para "It had an Egg."
	line "I don't need it. Here. Take it."
	done

.DescribeEggText:
	text "Humph. Are you through here?"

	para "Then stay out of my way."
	done

.PartyAndBoxFullText:
	text "Humph. You don't have any"
	line "room… Even in your Box…"
	done

.Training1Text:
	text "…"
	line "What? <PLAYER>?"

	para "…No, I won't battle you now…"

	para "My #mon aren't ready to"
	line "beat you."

	para "I can't push them too hard now."

	para "I have to be disciplined"

	para "to become the greatest"
	line "#mon trainer…"
	done

.Training2Text:
	text "…"

	para "Whew…"

	para "Learn to stay out of my way…"
	done

GenericTrainerDragonTamerDarin:
	generictrainer DRAGON_TAMER, DARIN, EVENT_BEAT_DRAGON_TAMER_DARIN, .SeenText, .BeatenText

	text "The Shrine ahead is home to the"
	line "Master of our dragon-user clan."

	para "You're not allowed to just go in!"
	done

.SeenText:
	text "You! How dare you enter"
	line "uninvited!"
	done

.BeatenText:
	text "S-strong!"
	done

GenericTrainerDragonTamerAdam:
	generictrainer DRAGON_TAMER, ADAM, EVENT_BEAT_DRAGON_TAMER_ADAM, .SeenText, .BeatenText

	text "Not even the power of dragons"
	line "could stop you."

	para "You may be the kind of trainer"
	line "our Master is looking for."
	done

.SeenText:
	text "You shouldn't be in here!"
	done

.BeatenText:
	text "No! I was defeated!"
	done

GenericTrainerAceDuoDanandcara1:
	generictrainer ACE_DUO, DANANDCARA1, EVENT_BEAT_ACE_DUO_DAN_AND_CARA, .SeenText, .BeatenText

	text "Dan: Soon I'll get permission"
	line "from our Master to use dragons."

	para "When I do, I'm going to become"
	line "an admirable dragon trainer"

	para "and gain our Master's approval."
	done

.SeenText:
	text "Dan: I may not use dragons, but"
	line "I'm still strong!"
	done

.BeatenText:
	text "Dan: You were even stronger!"
	done

GenericTrainerAceDuoDanandcara2:
	generictrainer ACE_DUO, DANANDCARA2, EVENT_BEAT_ACE_DUO_DAN_AND_CARA, .SeenText, .BeatenText

	text "Cara: Dragons are difficult to"
	line "raise, and very powerful."

	para "They're not for everyone."
	done

.SeenText:
	text "Cara: Do you want to train"
	line "dragons too?"
	done

.BeatenText:
	text "Cara: Oh yikes, I lost!"
	done

GenericTrainerTwinsLeaandpia1:
	generictrainer TWINS, LEAANDPIA1, EVENT_BEAT_TWINS_LEA_AND_PIA, .SeenText, .BeatenText

	text "It was like having to battle"
	line "Lance."
	done

.SeenText:
	text "It's a stranger we don't know."
	done

.BeatenText:
	text "Ouchies."
	done

GenericTrainerTwinsLeaandpia2:
	generictrainer TWINS, LEAANDPIA1, EVENT_BEAT_TWINS_LEA_AND_PIA, .SeenText, .BeatenText

	text "We'll tell on you."

	para "Master will be angry with you."
	done

.SeenText:
	text "Who are you?"
	done

.BeatenText:
	text "Meanie."
	done
