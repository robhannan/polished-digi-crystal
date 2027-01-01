RadioTower1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, GOLDENROD_CITY, 11
	warp_event  3,  7, GOLDENROD_CITY, 11
	warp_event 15,  0, RADIO_TOWER_2F, 2

	def_coord_events

	def_bg_events
	bg_event  3,  0, BGEVENT_JUMPTEXT, RadioTower1FDirectoryText
	bg_event 13,  0, BGEVENT_JUMPTEXT, RadioTower1FLuckyChannelSignText

	def_object_events
	object_event  8,  6, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, RadioTower1FLuckyNumberManScript, EVENT_GOLDENROD_CITY_CIVILIANS
	object_event 14,  6, SPRITE_WHITNEY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, RadioTower1FWhitneyScript, EVENT_GOLDENROD_GYM_WHITNEY
	object_event  5,  6, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, RadioTower1FReceptionistScript, -1
	object_event 17,  5, SPRITE_CUTE_GIRL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, RadioTower1FLassText, EVENT_GOLDENROD_CITY_CIVILIANS
	object_event 17,  3, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, RadioTower1FYoungsterText, EVENT_GOLDENROD_CITY_CIVILIANS
	object_event 14,  1, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerGruntM3, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event 12,  6, SPRITE_BATTLE_GIRL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, RadioTower1FRadioCardWomanScript, EVENT_GOLDENROD_CITY_CIVILIANS

	object_const_def
	const RADIOTOWER1F_FELICITY
	const RADIOTOWER1F_WHITNEY

RadioTower1FReceptionistScript:
	checkflag ENGINE_ROCKETS_IN_RADIO_TOWER
	iftrue_jumptextfaceplayer RadioTower1FReceptionistNoToursText
	jumpthistextfaceplayer

	text "Welcome!"
	done

RadioTower1FLuckyNumberManScript:
	faceplayer
	opentext
	writetext RadioTower1FLuckyNumberManAskToPlayText
	waitbutton
	checkevent EVENT_INTRODUCED_FELICITY
	iftruefwd .introduced
	writetext IntroduceFelicityText
	waitbutton
	setevent EVENT_INTRODUCED_FELICITY
.introduced
	writetext ExplainLuckyNumberShowText
	promptbutton
	checkflag ENGINE_LUCKY_NUMBER_SHOW
	iftruefwd .skip
	special Special_ResetLuckyNumberShowFlag
.skip
	special Special_PrintTodaysLuckyNumber
	checkflag ENGINE_LUCKY_NUMBER_SHOW
	iftrue_jumpopenedtext RadioTower1FLuckyNumberManComeAgainText
	writetext RadioTower1FLuckyNumberManTodayIdIsText
	promptbutton
	closetext
	applymovement RADIOTOWER1F_FELICITY, RadioTower1FLuckyNumberManGoToPCMovement
	opentext
	writetext RadioTower1FLuckyNumberManCheckIfMatchText
	promptbutton
	waitsfx
	writetext RadioTower1FLuckyNumberManDotDotDotText
	playsound SFX_DEX_FANFARE_20_49
	special Special_CheckForLuckyNumberWinners
	closetext
	applymovement RADIOTOWER1F_FELICITY, RadioTower1FLuckyNumberManReturnToPlayerMovement
	opentext
	ifequalfwd 5, .FirstPlace
	ifequalfwd 4, .SecondPlace
	ifequalfwd 3, .ThirdPlace
	ifequalfwd 2, .FourthPlace
	ifequalfwd 1, .FifthPlace
	jumpthisopenedtext

	text "Nope, none of your ID"
	line "numbers match."
	done

.FirstPlace:
	; The shared .Finish script checks for room after the prize fanfare.
	giveitem_unsafe MASTER_BALL
	writetext WonFirstPlaceText
	special ShowItemIcon
	playsound SFX_1ST_PLACE
	sjumpfwd .Finish

.SecondPlace:
	; The shared .Finish script checks for room after the prize fanfare.
	giveitem_unsafe BOTTLE_CAP
	writetext WonSecondPlaceText
	special ShowItemIcon
	playsound SFX_2ND_PLACE
	sjumpfwd .Finish

.ThirdPlace:
	; The shared .Finish script checks for room after the prize fanfare.
	giveitem_unsafe PP_MAX
	writetext WonThirdPlaceText
	special ShowItemIcon
	playsound SFX_2ND_PLACE
	sjumpfwd .Finish

.FourthPlace:
	; The shared .Finish script checks for room after the prize fanfare.
	giveitem_unsafe PP_UP
	writetext WonFourthPlaceText
	special ShowItemIcon
	playsound SFX_3RD_PLACE
	sjumpfwd .Finish

.FifthPlace:
	; The shared .Finish script checks for room after the prize fanfare.
	giveitem_unsafe RARE_CANDY
	writetext WonFifthPlaceText
	special ShowItemIcon
	playsound SFX_3RD_PLACE
.Finish:
	waitsfx
	promptbutton
	iffalse_jumpopenedtext RadioTower1FLuckyNumberManNoRoomForYourPrizeText
	itemnotify
	setflag ENGINE_LUCKY_NUMBER_SHOW
	jumpthisopenedtext

RadioTower1FLuckyNumberManComeAgainText:
	text "Please come back tomorrow for"
	line "the next Lucky Number."
	done

RadioTower1FRadioCardWomanScript:
	checkevent EVENT_GOLDENROD_GYM_WHITNEY
	iftrue_jumptextfaceplayer RadioTower1FRadioCardWomanTuneInText
	faceplayer
	opentext
	writetext RadioTower1FRadioCardWomanOfferQuizText
	yesorno
	iffalse_jumpopenedtext RadioTower1FRadioCardWomanNotTakingQuizText
	writetext RadioTower1FRadioCardWomanQuestion1Text
	yesorno
	iffalsefwd .WrongAnswer
	playsound SFX_ELEVATOR_END
	waitsfx
	writetext RadioTower1FRadioCardWomanQuestion2Text
	yesorno
	iffalsefwd .WrongAnswer
	playsound SFX_ELEVATOR_END
	waitsfx
	writetext RadioTower1FRadioCardWomanQuestion3Text
	yesorno
	iftruefwd .WrongAnswer
	playsound SFX_ELEVATOR_END
	waitsfx
	writetext RadioTower1FRadioCardWomanQuestion4Text
	yesorno
	iftruefwd .WrongAnswer
	playsound SFX_ELEVATOR_END
	waitsfx
	writetext RadioTower1FRadioCardWomanQuestion5Text
	yesorno
	iftruefwd .WrongAnswer
	playsound SFX_ELEVATOR_END
	waitsfx
	writetext RadioTower1FRadioCardWomanYouWinText
	promptbutton
	givespecialitem RADIO_CARD
	writetext RadioTower1FPokegearIsARadioText
	promptbutton
	setflag ENGINE_RADIO_CARD
	writetext RadioTower1FRadioCardWomanTuneInText
	waitbutton
	closetext
	showemote EMOTE_SHOCK, RADIOTOWER1F_WHITNEY, 15
	applymovement RADIOTOWER1F_WHITNEY, RadioTower1FWhitneyApproachesMovementData
	turnobject PLAYER, RIGHT
	showtext RadioTower1FWhitney2Text
	applymovement RADIOTOWER1F_WHITNEY, RadioTower1FWhitneyLeaves1MovementData
	turnobject PLAYER, LEFT
	applymovement RADIOTOWER1F_WHITNEY, RadioTower1FWhitneyLeaves2MovementData
	disappear RADIOTOWER1F_WHITNEY
	end

.WrongAnswer:
	playsound SFX_WRONG
	jumpthisopenedtext

	text "Oh, dear."

	para "Sorry, but you got it wrong."
	line "Please try again!"
	done

GenericTrainerGruntM3:
	generictrainer GRUNTM, 3, EVENT_BEAT_ROCKET_GRUNTM_3, GruntM3SeenText, GruntM3BeatenText

	text "You're too strong."

	para "Our plan could be ruined. I must"
	line "warn the others…"
	done

RadioTower1FWhitneyScript:
	showtextfaceplayer RadioTower1FWhitney1Text
	turnobject RADIOTOWER1F_WHITNEY, LEFT
	end

RadioTower1FLuckyNumberManGoToPCMovement:
	step_right
	turn_head_up
	step_end

RadioTower1FLuckyNumberManReturnToPlayerMovement:
	step_left
	turn_head_up
	step_end

RadioTower1FWhitneyApproachesMovementData:
	step_up
	step_up
	step_left
	step_end

RadioTower1FWhitneyLeaves1MovementData:
	step_up
	step_left
	step_left
	step_end

RadioTower1FWhitneyLeaves2MovementData:
	step_left
	step_left
	step_left
	step_left
	step_end


RadioTower1FReceptionistNoToursText:
	text "Hello. I'm sorry, but we're not"
	line "offering any tours today."
	done

RadioTower1FLuckyNumberManAskToPlayText:
	text "Hi, are you here for the Lucky"
	line "Number Show?"
	done

IntroduceFelicityText:
	text "I'm Felicity, your attendant"
	line "today."
	done

ExplainLuckyNumberShowText:
	text "Want me to check the ID"
	line "numbers of your #mon?"

	para "If you get lucky, you win"
	line "a prize."
	done

RadioTower1FLuckyNumberManTodayIdIsText:
	text "Today's lucky ID number"
	line "is "
	text_ram wStringBuffer3
	text "."
	done

RadioTower1FLuckyNumberManCheckIfMatchText:
	text "Let's see if you have a match."
	done

RadioTower1FLuckyNumberManDotDotDotText: ; text > text
	text "……"
	line "……"
	done

WonFirstPlaceText:
	text "Wow! You have a perfect match"
	line "of all five numbers!"

	para "We have a grand prize winner!"

	para "You have won a Master Ball!"
	done

WonSecondPlaceText:
	text "Hey! You've matched the last"
	line "four numbers!"

	para "You've won second prize, a rare"
	line "Bottle Cap!"
	done

WonThirdPlaceText:
	text "Hey! You've matched the last"
	line "three numbers!"

	para "You've won third prize, a"
	line "PP Max!"
	done

WonFourthPlaceText:
	text "Ooh, you've matched the last"
	line "two numbers."

	para "You've won fourth prize, a"
	line "PP Up."
	done

WonFifthPlaceText:
	text "Ooh, you've matched the"
	line "last number."

	para "You've won fifth prize, a"
	line "Rare Candy."
	done


RadioTower1FLuckyNumberManNoRoomForYourPrizeText:
	text "You've got no room for"
	line "your prize."

	para "Make room and come back"
	line "right away."
	done

RadioTower1FRadioCardWomanOfferQuizText:
	text "We have a special quiz campaign"
	line "on right now."

	para "Answer five questions correctly"
	line "to win a Radio Card."

	para "Slide it into your D-Terminal"

	para "to play the radio anytime,"
	line "anywhere."

	para "Would you like to take"
	line "the quiz?"
	done

RadioTower1FRadioCardWomanQuestion1Text:
	text "Question 1:"

	para "Is there a #mon that appears"
	line "only in the morning?"
	done

RadioTower1FRadioCardWomanQuestion2Text:
	text "Correct!"
	line "Question 2:"

	para "Terriermon can only be"
	line "female. True?"
	done

RadioTower1FRadioCardWomanQuestion3Text:
	text "Bull's-eye! Question 3:"

	para "Can Swimmon learn any moves"
	line "via TM?"
	done

RadioTower1FRadioCardWomanQuestion4Text:
	text "So far so good! Question 4:"

	para "Does Kurt, the # Ball creator,"
	line "use apricots as ingredients?"
	done

RadioTower1FRadioCardWomanQuestion5Text:
	text "Wow! Right again! Here's the"
	line "final question:"

	para "Do Goldenrod Game Corner's"
	line "slots"

	para "have Guilmon on their reels?"
	done

RadioTower1FRadioCardWomanYouWinText:
	text "Bingo! You got it!"
	line "Congratulations!"

	para "Here's your prize, a Radio Card!"
	done

RadioTower1FPokegearIsARadioText:
	text "<PLAYER>'s D-Terminal can now"
	line "double as a radio!"
	done

RadioTower1FRadioCardWomanTuneInText:
	text "Please tune in to our radio"
	line "shows."
	done

RadioTower1FRadioCardWomanNotTakingQuizText:
	text "Oh. I see. Please see me if you"
	line "change your mind."
	done

RadioTower1FLassText:
	text "Ben is a fabulous DJ."

	para "His sweet voice makes me melt!"
	done

RadioTower1FYoungsterText:
	text "I love Mary, from #mon Talk."

	para "I only know what she sounds"
	line "like, though."
	done

GruntM3SeenText:
	text "We've finally taken over the"
	line "Radio Tower!"

	para "Now everyone will get"

	para "to experience the true terror of"
	line "Team Rocket!"

	para "We'll show you how scary"
	line "we are!"
	done

GruntM3BeatenText:
	text "Too strong! We must watch you…"
	done

RadioTower1FWhitney1Text:
	text "Bonjour! I'm Catherine!"

	para "I heard about the quiz to win a"
	line "Radio Card, so I came here to"

	para "get one…"

	para "But this quiz is so hard!"
	done

RadioTower1FWhitney2Text:
	text "Catherine: Wow, you did it!"

	para "I thought the fourth answer"
	line "was apricots…"

	para "Oops! I should get back to"
	line "the Gym!"
	done

RadioTower1FDirectoryText:
	text "1F Reception"
	line "2F Sales"

	para "3F Personnel"
	line "4F Production"

	para "5F Director's Office"
	done

RadioTower1FLuckyChannelSignText:
	text "Lucky Channel!"

	para "Win with #mon ID numbers!"

	para "Trade your #mon to collect"
	line "different ID numbers!"
	done
