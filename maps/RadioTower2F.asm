DEF BLUE_CARD_POINT_CAP EQU 30

RadioTower2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  0,  0, RADIO_TOWER_3F, 1
	warp_event 15,  0, RADIO_TOWER_1F, 3

	def_coord_events

	def_bg_events
	bg_event  3,  0, BGEVENT_JUMPTEXT, RadioTower2FSalesSignText
	bg_event  5,  0, BGEVENT_JUMPTEXT, RadioTower2FOaksPKMNTalkSignText
	bg_event 13,  0, BGEVENT_JUMPTEXT, RadioTower2FPokemonRadioSignText

	def_object_events
	object_event 14,  5, SPRITE_BUENA, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Buena, -1
	object_event  6,  6, SPRITE_POKEMANIAC, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, RadioTower2FSuperNerdText, EVENT_GOLDENROD_CITY_CIVILIANS
	object_event 17,  2, SPRITE_POKEFAN_F, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, RadioTower2FTeacherScript, -1
	object_event  1,  4, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerGruntM4, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event  7,  4, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerGruntM5, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event  4,  1, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerGruntM6, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event 10,  5, SPRITE_ROCKET_GIRL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerGruntF2, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event  0,  1, SPRITE_BLACK_BELT, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, RadioTower2FBlackBelt1Text, EVENT_RADIO_TOWER_BLACKBELT_BLOCKS_STAIRS
	object_event  1,  1, SPRITE_BLACK_BELT, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, RadioTower2FBlackBelt2Text, EVENT_RADIO_TOWER_CIVILIANS_AFTER
	pokemon_event 12,  1, CANDLEMON, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK_AZURE, RadioTowerJigglypuffText, -1
	object_event 12,  7, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, RadioTowerBuenaPrizeReceptionist, EVENT_GOLDENROD_CITY_CIVILIANS
	object_event  3,  6, SPRITE_ROCKER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, RadioTower2FRockerText, EVENT_GOLDENROD_CITY_CIVILIANS

	object_const_def
	const RADIOTOWER2F_BUENA

RadioTower2FTeacherScript:
	checkflag ENGINE_ROCKETS_IN_RADIO_TOWER
	iftrue_jumptextfaceplayer RadioTower2FTeacherText_Rockets
	jumpthistextfaceplayer

	text "Lullabies on the radio may make"
	line "#mon sleep."
	done

GenericTrainerGruntM4:
	generictrainer GRUNTM, 4, EVENT_BEAT_ROCKET_GRUNTM_4, GruntM4SeenText, GruntM4BeatenText

	text "We won't let you ruin our plans"
	line "for our comeback!"
	done

GenericTrainerGruntM5:
	generictrainer GRUNTM, 5, EVENT_BEAT_ROCKET_GRUNTM_5, GruntM5SeenText, GruntM5BeatenText

	text "We're not always evil. We just do"
	line "whatever we like."
	done

GenericTrainerGruntM6:
	generictrainer GRUNTM, 6, EVENT_BEAT_ROCKET_GRUNTM_6, GruntM6SeenText, GruntM6BeatenText

	text "Our Executives are trying to"
	line "take this place over."

	para "They have some big plan. I"
	line "wonder what that is?"
	done

GenericTrainerGruntF2:
	generictrainer GRUNTF, 2, EVENT_BEAT_ROCKET_GRUNTF_2, GruntF2SeenText, GruntF2BeatenText

	text "You beat me, and I won't"
	line "forget it!"
	done

Buena:
	checkflag ENGINE_ROCKETS_IN_RADIO_TOWER
	iftrue_jumptextfaceplayer RadioTower2FBuenaPasswordIsHelpText
	faceplayer
	opentext
	checkevent EVENT_MET_BUENA
	iffalsefwd .Introduction
	checkflag ENGINE_BUENAS_PASSWORD_2
	iftruefwd .PlayedAlready
	readvar VAR_HOUR
	ifless EVE_HOUR, .TooEarly
	checkflag ENGINE_BUENAS_PASSWORD
	iffalsefwd .TuneIn
	checkkeyitem BLUE_CARD
	iffalsefwd .NoBlueCard
	readvar VAR_BLUECARDBALANCE
	ifequalfwd BLUE_CARD_POINT_CAP, .BlueCardCapped0
	playmusic MUSIC_BUENAS_PASSWORD
	writetext RadioTower2FBuenaDoYouKnowPasswordText
	special AskRememberPassword
	iffalsefwd .ForgotPassword
	writetext RadioTower2FBuenaJoinTheShowText
	waitbutton
	closetext
	turnobject RADIOTOWER2F_BUENA, RIGHT
	readvar VAR_FACING
	ifnotequal RIGHT, .DontNeedToMove
	applymovement PLAYER, RadioTower2FPlayerWalksToMicrophoneMovement
.DontNeedToMove:
	turnobject PLAYER, RIGHT
	showtext RadioTower2FBuenaEveryoneSayPasswordText
	turnobject RADIOTOWER2F_BUENA, DOWN
	reanchormap
	special SpecialBuenasPassword
	closetext
	iffalsefwd .WrongAnswer
	showtext RadioTower2FBuenaCorrectAnswerText
	readvar VAR_BLUECARDBALANCE
	addval $1
	writevar VAR_BLUECARDBALANCE
	waitsfx
	playsound SFX_TRANSACTION
	setflag ENGINE_BUENAS_PASSWORD_2
	pause 20
	turnobject RADIOTOWER2F_BUENA, RIGHT
	showtext RadioTower2FBuenaThanksForComingText
	special Special_FadeOutMusic
	pause 20
	special RestartMapMusic
	readvar VAR_BLUECARDBALANCE
	ifequalfwd BLUE_CARD_POINT_CAP, .BlueCardCapped1
	end

.Introduction:
	writetext RadioTower2FBuenaShowIntroductionText
	promptbutton
	setevent EVENT_MET_BUENA
	verbosegivekeyitem BLUE_CARD
.TuneIn:
	writetext RadioTower2FBuenaTuneInToMyShowText
	waitbutton
	closetext
	checkcellnum PHONE_BUENA
	iftruefwd .Registered0
	checkevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER
	iftruefwd .OfferedNumberBefore
.Registered0:
	turnobject RADIOTOWER2F_BUENA, RIGHT
	end

.ForgotPassword:
	writetext RadioTower2FBuenaComeBackAfterListeningText
	waitbutton
	closetext
	turnobject RADIOTOWER2F_BUENA, RIGHT
	special Special_FadeOutMusic
	pause 20
	special RestartMapMusic
	end

.PlayedAlready:
	writetext RadioTower2FBuenaAlreadyPlayedText
	waitbutton
	closetext
	checkcellnum PHONE_BUENA
	iftruefwd .Registered1
	checkevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER
	iftruefwd .OfferedNumberBefore
.Registered1:
	turnobject RADIOTOWER2F_BUENA, RIGHT
	pause 10
	end

.WrongAnswer:
	setflag ENGINE_BUENAS_PASSWORD_2
	showtext RadioTower2FBuenaDidYouForgetText
	turnobject RADIOTOWER2F_BUENA, RIGHT
	pause 20
	showtext RadioTower2FBuenaThanksForComingText
	turnobject RADIOTOWER2F_BUENA, RIGHT
	special Special_FadeOutMusic
	pause 20
	special RestartMapMusic
	end

.NoBlueCard:
	writetext RadioTower2FBuenaNoBlueCardText
	waitbutton
	closetext
	checkcellnum PHONE_BUENA
	iftruefwd .Registered2
	checkevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER_NO_BLUE_CARD
	iftruefwd .OfferedNumberBefore
.Registered2:
	turnobject RADIOTOWER2F_BUENA, RIGHT
	end

.BlueCardCapped0:
	writetext RadioTower2FBuenaCardIsFullText
	waitbutton
	closetext
	checkcellnum PHONE_BUENA
	iftruefwd .Registered3
	checkevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER_NO_BLUE_CARD
	iftruefwd .OfferedNumberBefore
.Registered3:
	turnobject RADIOTOWER2F_BUENA, RIGHT
	end

.TooEarly:
	writetext RadioTower2FBuenaTuneInAfterSixText
	waitbutton
	closetext
	checkcellnum PHONE_BUENA
	iftruefwd .Registered4
	checkevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER
	iftruefwd .OfferedNumberBefore
.Registered4:
	end

.BlueCardCapped1:
	checkcellnum PHONE_BUENA
	iftruefwd .HasNumber
	pause 20
	turnobject RADIOTOWER2F_BUENA, DOWN
	pause 15
	turnobject PLAYER, UP
	pause 15
	checkevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER_NO_BLUE_CARD
	iftruefwd .OfferedNumberBefore
	showemote EMOTE_SHOCK, RADIOTOWER2F_BUENA, 15
	setevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER_NO_BLUE_CARD
	setevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER
	opentext
	writetext RadioTower2FBuenaOfferPhoneNumberText
	sjumpfwd .AskForNumber

.OfferedNumberBefore:
	opentext
	writetext RadioTower2FBuenaOfferNumberAgainText
.AskForNumber:
	askforphonenumber PHONE_BUENA
	ifequalfwd $1, .PhoneFull
	ifequalfwd $2, .NumberDeclined
	writetext RadioTower2FRegisteredBuenasNumberText
	playsound SFX_REGISTER_PHONE_NUMBER
	waitsfx
	promptbutton
	writetext RadioTower2FBuenaCallMeText
	waitbutton
	closetext
	turnobject RADIOTOWER2F_BUENA, RIGHT
	addcellnum PHONE_BUENA
	end

.NumberDeclined:
	writetext RadioTower2FBuenaSadRejectedText
	waitbutton
	closetext
	turnobject RADIOTOWER2F_BUENA, RIGHT
	end

.PhoneFull:
	writetext RadioTower2FBuenaYourPhoneIsFullText
	waitbutton
	closetext
	turnobject RADIOTOWER2F_BUENA, RIGHT
.HasNumber:
	end

RadioTowerBuenaPrizeReceptionist:
	checkkeyitem BLUE_CARD
	iffalse_jumptextfaceplayer RadioTower2FBuenaReceptionistNoCardText
	pokemart MARTTYPE_BLUECARD, 0

RadioTower2FPlayerWalksToMicrophoneMovement:
	slow_step_down
	slow_step_right
	step_end

RadioTower2FSuperNerdText:
	text "You can listen to the radio"
	line "anywhere. Tune in!"
	done

RadioTower2FRockerText:
	text "I have a radio interview to"
	line "promote my latest song."

	para "I've performed in front of big"
	line "crowds before,"

	para "but boy am I nervous."
	done

RadioTower2FTeacherText_Rockets:
	text "Why would they want to take"
	line "over the Radio Tower?"
	done

RadioTowerJigglypuffText:
	text "Candlemon:"
	line "Jiggly…"
	done

RadioTower2FBlackBelt1Text:
	text "Sorry. Authorized personnel only"
	line "beyond this point."

	para "It wasn't that way before."

	para "There's something wrong with"
	line "the Director…"
	done

RadioTower2FBlackBelt2Text:
	text "Feel free to look around"
	line "anywhere."

	para "The Director is nice again, just"
	line "as he was before."
	done

GruntM4SeenText:
	text "Three years ago, Team Rocket"
	line "was forced to disband."

	para "But we're making a comeback"
	line "here!"
	done

GruntM4BeatenText:
	text "Gwah! Don't get cute!"
	done

GruntM5SeenText:
	text "We're Team Rocket, the"
	line "exploiters of #mon!"

	para "We love being evil! Scared?"
	done

GruntM5BeatenText:
	text "You think you're a hero?"
	done

GruntM6SeenText:
	text "Hey, hey! Keep out of our way!"
	done

GruntM6BeatenText:
	text "Arggh. I give up."
	done

GruntF2SeenText:
	text "Hahaha!"

	para "How boring."

	para "It was far too easy to take"
	line "over this place!"

	para "Come on, keep me amused!"
	done

GruntF2BeatenText:
	text "Wh-who are you?"
	done

RadioTower2FBuenaShowIntroductionText:
	text "Buena: Hi! I'm Buena!"

	para "Do you know about a radio"
	line "program called Password?"

	para "If you can tell me the password"
	line "from the program,"

	para "you will earn points."

	para "Save up those points and"
	line "trade them"

	para "to that sweet young lady over"
	line "there for some choice prizes!"

	para "Here you go!"

	para "It's your very own point card!"
	done

RadioTower2FBuenaTuneInToMyShowText:
	text "Buena: Tune in to my Password"
	line "Show!"
	done

RadioTower2FBuenaDoYouKnowPasswordText:
	text "Buena: Hi!"
	line "Did you tune in to my radio"
	cont "show?"

	para "Do you remember today's"
	line "password?"
	done

RadioTower2FBuenaJoinTheShowText:
	text "Buena: Oh, wow! Thank you!"

	para "What was your name again?"

	para "…<PLAYER>, OK!"

	para "Come on, <PLAYER>. Join"
	line "the show."
	done

RadioTower2FBuenaEveryoneSayPasswordText:
	text "Buena: Everyone ready?"

	para "I want to hear you shout out"
	line "today's password for <PLAYER>!"
	done

RadioTower2FBuenaComeBackAfterListeningText:
	text "Buena: Come back after you"
	line "listen to my show,"

	para "OK? Catch ya later!"
	done

RadioTower2FBuenaAlreadyPlayedText:
	text "Buena: Sorry…"

	para "You get just one chance"
	line "each day."

	para "Come back tomorrow for"
	line "another try!"
	done

RadioTower2FBuenaCorrectAnswerText:
	text "Buena: YIPPEE! That's right!"

	para "You did tune in! I'm so happy!"

	para "You earned one point! Congrats!"
	done

RadioTower2FBuenaDidYouForgetText:
	text "Buena: Aww…"
	line "That's not it…"

	para "Did you forget the password?"
	done

RadioTower2FBuenaThanksForComingText:
	text "Buena: Yup!"

	para "Our contestant was <PLAYER>."
	line "Thanks for coming!"

	para "I hope all you listeners will"
	line "come too!"

	para "I'll be waiting!"
	done

RadioTower2FBuenaPasswordIsHelpText:
	text "Buena: Huh?"
	line "Today's password?"

	para "HELP, of course!"
	done

RadioTower2FBuenaCardIsFullText:
	text "Buena: Your Blue Card's full."

	para "Trade it in for a fabulous prize!"
	done

RadioTower2FBuenaTuneInAfterSixText:
	text "Buena: Tune in to"
	line "Password every"

	assert EVE_HOUR == 12 + 5
	para "night from five to midnight!"

	para "Tune in, then drop in for"
	line "a visit!"
	done

RadioTower2FBuenaNoBlueCardText:
	text "Buena: Oh? You forgot to bring"
	line "your Blue Card?"

	para "I can't give you points if you"
	line "don't have it."
	done

RadioTower2FBuenaOfferPhoneNumberText:
	text "Buena: Oh!"

	para "Your Blue Card reached {d:BLUE_CARD_POINT_CAP}"
	line "points today! That's so wild!"

	para "Hmm… There isn't a prize for"
	line "hitting {d:BLUE_CARD_POINT_CAP} points, but…"

	para "You came by so often,"
	line "<PLAYER>."

	para "I'll make you a special deal!"

	para "How would you like my"
	line "mail address?"
	done

RadioTower2FBuenaOfferNumberAgainText:
	text "Buena: <PLAYER>, do you want"
	line "to register my mail address?"
	done

RadioTower2FRegisteredBuenasNumberText:
	text "<PLAYER> registered Buena's"
	line "address."
	done

RadioTower2FBuenaCallMeText:
	text "Buena: I look forward to hearing"
	line "from you!"
	done

RadioTower2FBuenaSadRejectedText:
	text "Buena: Aww… It's a special"
	line "prize…"
	done

RadioTower2FBuenaYourPhoneIsFullText:
	text "Buena: <PLAYER>, your address"
	line "book has no room left for me…"
	done

RadioTower2FBuenaReceptionistNoCardText:
	text "You can't trade in points"
	line "without your Blue Card."

	para "Don't forget your Blue Card!"
	done

RadioTower2FSalesSignText:
	text "2F Sales"
	done

RadioTower2FOaksPKMNTalkSignText:
	text "Prof.Oak's #mon Talk"

	para "The Hottest Show on the Air!"
	done

RadioTower2FPokemonRadioSignText:
	text "Anywhere, Anytime #mon Radio"
	done
