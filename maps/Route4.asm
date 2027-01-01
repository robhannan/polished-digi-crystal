Route4_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  7, MOUNT_MOON_B1F, 8

	def_coord_events

	def_bg_events
	bg_event  7,  9, BGEVENT_JUMPTEXT, MtMoonSignText
	bg_event 20,  5, BGEVENT_ITEM + ULTRA_BALL, EVENT_ROUTE_4_HIDDEN_ULTRA_BALL

	def_object_events
	object_event 51,  5, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 5, GenericTrainerYoungsterOliver, -1
	object_event 38, 13, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 5, GenericTrainerLassJennifer, -1
	object_event 28,  6, SPRITE_BIRD_KEEPER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerBird_keeperHank, -1
	object_event 12, 10, SPRITE_PICNICKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 5, GenericTrainerPicnickerHope, -1
	object_event 35,  8, SPRITE_PICNICKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerPicnickerSharon, -1
	object_event 26, 13, SPRITE_POKEMANIAC, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, Route4SuperNerd1Script, -1
	object_event 29, 13, SPRITE_POKEMANIAC, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, Route4SuperNerd2Script, -1
	itemball_event 42,  5, HP_UP, 1, EVENT_ROUTE_4_HP_UP
	object_event 68,  6, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_BEAT_BLUE

GenericTrainerYoungsterOliver:
	generictrainer YOUNGSTER, OLIVER, EVENT_BEAT_YOUNGSTER_OLIVER, YoungsterOliverSeenText, YoungsterOliverBeatenText

	text "People say that I ask too"
	line "many questions,"

	para "but that's what kids do, right?"
	done

GenericTrainerLassJennifer:
	generictrainer LASS, JENNIFER, EVENT_BEAT_LASS_JENNIFER, LassJenniferSeenText, LassJenniferBeatenText

	text "#mon are so much fun."
	line "Don't you agree?"
	done

GenericTrainerBird_keeperHank:
	generictrainer BIRD_KEEPER, HANK, EVENT_BEAT_BIRD_KEEPER_HANK, Bird_keeperHankSeenText, Bird_keeperHankBeatenText

	text "If you have a specific #mon"
	line "that you want to raise,"

	para "put it out first, then switch it"
	line "right away."

	para "That's how to do it."
	done

GenericTrainerPicnickerHope:
	generictrainer PICNICKER, HOPE, EVENT_BEAT_PICNICKER_HOPE, PicnickerHopeSeenText, PicnickerHopeBeatenText

	text "I heard Veemon appear"
	line "at Mt.Moon."

	para "But where could they be?"
	done

GenericTrainerPicnickerSharon:
	generictrainer PICNICKER, SHARON, EVENT_BEAT_PICNICKER_SHARON, PicnickerSharonSeenText, PicnickerSharonBeatenText

	text "……I'll go train some more…"
	done

Route4SuperNerd1Script:
	faceplayer
	opentext
	checkevent EVENT_LISTENED_TO_IRON_HEAD_INTRO
	iftruefwd Route4TutorIronHeadScript
	writetext Route4SuperNerd1Text
	waitbutton
	setevent EVENT_LISTENED_TO_IRON_HEAD_INTRO
Route4TutorIronHeadScript:
	writetext Text_Route4TutorIronHead
	waitbutton
	checkitem SILVER_LEAF
	iffalsefwd .NoSilverLeaf
	writetext Text_Route4Tutor1Question
	yesorno
	iffalsefwd .TutorRefused
	setval IRON_HEAD
	writetext ClearText
	special Special_MoveTutor
	ifequalfwd $0, .TeachMove
.TutorRefused
	jumpthisopenedtext

	text "But it's better than Aqua Tail!"
	done

.NoSilverLeaf
	jumpopenedtext Text_Route4TutorsNoSilverLeaf

.TeachMove
	takeitem SILVER_LEAF
	jumpthisopenedtext

	text "Now your #mon knows how to"
	line "use Iron Head!"
	done

Route4SuperNerd2Script:
	faceplayer
	opentext
	checkevent EVENT_LISTENED_TO_AQUA_TAIL_INTRO
	iftruefwd Route4TutorAquaTailScript
	writetext Route4SuperNerd2Text
	waitbutton
	setevent EVENT_LISTENED_TO_AQUA_TAIL_INTRO
Route4TutorAquaTailScript:
	writetext Text_Route4TutorAquaTail
	waitbutton
	checkitem SILVER_LEAF
	iffalsefwd .NoSilverLeaf
	writetext Text_Route4Tutor2Question
	yesorno
	iffalsefwd .TutorRefused
	setval AQUA_TAIL
	writetext ClearText
	special Special_MoveTutor
	ifequalfwd $0, .TeachMove
.TutorRefused
	jumpthisopenedtext

	text "But it's better than Iron Head!"
	done

.NoSilverLeaf
	jumpopenedtext Text_Route4TutorsNoSilverLeaf

.TeachMove
	takeitem SILVER_LEAF
	jumpthisopenedtext

	text "Now your #mon knows how to"
	line "use Aqua Tail!"
	done

YoungsterOliverSeenText:
	text "Hi! What's your name? Where are"
	line "you going?"
	done

YoungsterOliverBeatenText:
	text "I was just asking…"
	done

LassJenniferSeenText:
	text "I battle every chance I get, just"
	line "to spend time with my #mon."
	done

LassJenniferBeatenText:
	text "Wheeee!"
	done

Bird_keeperHankSeenText:
	text "I'm raising my #mon. Want to"
	line "battle with me?"
	done

Bird_keeperHankBeatenText:
	text "Ack! I lost that one…"
	done

PicnickerHopeSeenText:
	text "I have a feeling that I can win."

	para "Let's see if I'm right!"
	done

PicnickerHopeBeatenText:
	text "Aww, you are too strong."
	done

PicnickerSharonSeenText: ; text > text
	text "Um…"
	line "I…"
	done

PicnickerSharonBeatenText: ; text > text
	text "…"
	done

Route4SuperNerd1Text:
	text "#mon with tough heads"
	line "are best!"

	para "Kyubimon, Golemon, Snorlax!"

	para "Don't you agree?"
	done

Route4SuperNerd2Text:
	text "#mon with long tails are best!"

	para "Gekomon, Holydramon,"
	line "Ikkakumon!"

	para "Don't you agree?"
	done

Text_Route4TutorIronHead:
	text "If you give me a Silver Leaf,"

	para "I'll teach your #mon to use"
	line "Iron Head!"
	done

Text_Route4TutorAquaTail:
	text "If you give me a Silver Leaf,"

	para "I'll teach your #mon to use"
	line "Aqua Tail!"
	done

Text_Route4TutorsNoSilverLeaf:
	text "But you don't have a Silver Leaf."
	done

Text_Route4Tutor1Question:
	text "Should I teach your #mon"
	line "Iron Head?"
	done

Text_Route4Tutor2Question:
	text "Should I teach your #mon"
	line "Aqua Tail?"
	done

MtMoonSignText:
	text "Mt.Moon Tunnel"
	done
