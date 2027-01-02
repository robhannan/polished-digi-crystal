SECTION "_FruitBearingTreeText", ROMX
_FruitBearingTreeText::
	text "It's a fruit-bearing tree."
	done

SECTION "_HeyItsFruitText", ROMX
_HeyItsFruitText::
	text "Hey! It's"
	line ""
	text_ram wStringBuffer3
	text "!"
	done

SECTION "_ObtainedOneFruitText", ROMX
_ObtainedOneFruitText::
	text "Obtained a"
	line ""
	text_ram wStringBuffer3
	text "!"
	done

SECTION "_ObtainedTwoFruitText", ROMX
_ObtainedTwoFruitText::
	text "Obtained two"
	line ""
	text_ram wStringBuffer3
	text "!"
	done

SECTION "_ObtainedThreeFruitText", ROMX
_ObtainedThreeFruitText::
	text "Obtained three"
	line ""
	text_ram wStringBuffer3
	text "!"
	done

SECTION "_FruitPackIsFullText", ROMX
_FruitPackIsFullText::
	text "But the Bag is full…"
	done

SECTION "_NoApricornBoxText", ROMX
_NoApricornBoxText::
	text "But there's nothing to put it in…"
	done

SECTION "_ApricornBoxIsFullText", ROMX
_ApricornBoxIsFullText::
	text "But the Apricorn Box is full…"
	done

SECTION "_PutAwayTheApricornText", ROMX
_PutAwayTheApricornText::
	text "<PLAYER> put the"
	wrap ""
	text_ram wStringBuffer3
	text " in"
	wrap "the Apricorn Box."
	done

SECTION "_NothingHereText", ROMX
_NothingHereText::
	text "There's nothing here…"
	done

SECTION "_WantToUseMulchText", ROMX
_WantToUseMulchText::
	text "Want to use Mulch?"
	done

SECTION "_UsedMulchText", ROMX
_UsedMulchText::
	text "<PLAYER> used"
	wrap "Mulch!"

	para "The tree was fertilized!"
	done

SECTION "_WhichApricornText", ROMX
_WhichApricornText::
	text "Which Apricorn should I use?"
	done

SECTION "_HowManyShouldIMakeText", ROMX
_HowManyShouldIMakeText::
	text "How many should I make?"
	done

SECTION "_HowManyDoYouWantToSellText", ROMX
_HowManyDoYouWantToSellText::
	text "How many do you want to sell?"
	done

SECTION "_RecoveredSomeHPText", ROMX
_RecoveredSomeHPText::
	text_ram wStringBuffer1
	wrap "recovered "
	text_decimal wCurHPAnimDeltaHP, 2, 3
	text "HP!"
	done

SECTION "_CuredOfPoisonText", ROMX
_CuredOfPoisonText::
	text_ram wStringBuffer1
	text "'s"
	wrap "cured of poison."
	done

SECTION "_RidOfParalysisText", ROMX
_RidOfParalysisText::
	text_ram wStringBuffer1
	text "'s"
	wrap "rid of paralysis."
	done

SECTION "_BurnWasHealedText", ROMX
_BurnWasHealedText::
	text_ram wStringBuffer1
	text "'s"
	wrap "burn was healed."
	done

SECTION "_WasDefrostedText", ROMX
_WasDefrostedText::
	text_ram wStringBuffer1
	wrap "was defrosted."
	done

SECTION "_WokeUpText", ROMX
_WokeUpText::
	text_ram wStringBuffer1
	wrap "woke up."
	done

SECTION "_HealthReturnedText", ROMX
_HealthReturnedText::
	text_ram wStringBuffer1
	text "'s"
	wrap "health returned."
	done

SECTION "_RevitalizedText", ROMX
_RevitalizedText::
	text_ram wStringBuffer1
	wrap "is revitalized."
	done

SECTION "_GrewToLevelText", ROMX
_GrewToLevelText::
	text_ram wStringBuffer1
	text " grew to"
	wrap "level "
	text_decimal wCurPartyLevel, 1, 3
	text "!"
	text_sound SFX_DEX_FANFARE_50_79
	text_promptbutton
	text_end

SECTION "_CameToItsSensesText", ROMX
_CameToItsSensesText::
	text_ram wStringBuffer1
	text " came"
	wrap "to its senses."
	done

SECTION "_OakTimeWokeUpText", ROMX
_OakTimeWokeUpText::
	text "………………………………"
	line "………………………………"

	para "Zzz… Hm? Wha…?"
	line "You woke me up!"

	para "Will you check the clock for me?"
	prompt

SECTION "_OakTimeWhatTimeIsItText", ROMX
_OakTimeWhatTimeIsItText::
	text "What time is it?"
	done

SECTION "_OakTimeHowManyMinutesText", ROMX
_OakTimeHowManyMinutesText::
	text "How many minutes?"
	done

SECTION "_OakTimeWhoaText", ROMX
_OakTimeWhoaText::
	text "Whoa!"
	done

SECTION "_OakTimeQuestionMarkText", ROMX
_OakTimeQuestionMarkText::
	text "?"
	done

SECTION "_OakTimeOversleptText", ROMX
_OakTimeOversleptText::
	text "!"
	line "I overslept!"
	done

SECTION "_OakTimeYikesText", ROMX
_OakTimeYikesText::
	text "!"
	line "Yikes! I over-"
	cont "slept!"
	done

SECTION "ProfElmNappedText", ROMX
ProfElmNappedText::
	text "!"
	line "I napped for"
	cont "too long!"
	done

SECTION "_OakTimeSoDarkText", ROMX
_OakTimeSoDarkText::
	text "!"
	line "No wonder it's so"
	cont "dark!"
	done

SECTION "_OakTimeWhatDayIsItText", ROMX
_OakTimeWhatDayIsItText::
	text "What day is it?"
	done

SECTION "_OakTimeIsItText", ROMX
_OakTimeIsItText::
	text ", is it?"
	done

SECTION "_NothingToChooseText", ROMX
_NothingToChooseText::
	text "There's nothing to choose."
	prompt

SECTION "_WhichSidePutOnText", ROMX
_WhichSidePutOnText::
	text "Which side do you want to put"
	line "it on?"
	done

SECTION "_WhichSidePutAwayText", ROMX
_WhichSidePutAwayText::
	text "Which side do you want to"
	line "put away?"
	done

SECTION "_PutAwayTheDecoText", ROMX
_PutAwayTheDecoText::
	text "Put away the"
	wrap ""
	text_ram wStringBuffer3
	text "."
	prompt

SECTION "_NothingToPutAwayText", ROMX
_NothingToPutAwayText::
	text "There's nothing to put away."
	prompt

SECTION "_SetUpTheDecoText", ROMX
_SetUpTheDecoText::
	text "Set up the"
	wrap ""
	text_ram wStringBuffer3
	text "."
	prompt

SECTION "_PutAwayAndSetUpText", ROMX
_PutAwayAndSetUpText::
	text "Put away the"
	wrap ""
	text_ram wStringBuffer3
	wrap "and set up the"
	wrap ""
	text_ram wStringBuffer4
	text "."
	prompt

SECTION "_AlreadySetUpText", ROMX
_AlreadySetUpText::
	text "That's already set up."
	prompt

SECTION "_LookTownMapText", ROMX
_LookTownMapText::
	text "It's the Town Map."
	done

SECTION "_LookPikachuPosterText", ROMX
_LookPikachuPosterText::
	text "It's a poster of a cute Gatomon."
	done

SECTION "_LookClefairyPosterText", ROMX
_LookClefairyPosterText::
	text "It's a poster of a cute Veemon."
	done

SECTION "_LookJigglypuffPosterText", ROMX
_LookJigglypuffPosterText::
	text "It's a poster of a cute Veemon."
	done

SECTION "_LookAdorableDecoText", ROMX
_LookAdorableDecoText::
	text "It's an adorable"
	wrap ""
	text_ram wStringBuffer3
	text "."
	done

SECTION "DecoConsoleText", ROMX
DecoConsoleText::
	text "It's a shiny"
	wrap ""
	text_ram wStringBuffer3
	text "."
	done

SECTION "_LookGiantDecoText", ROMX
_LookGiantDecoText::
	text "A giant doll! It's fluffy"
	line "and cuddly."
	done

SECTION "_MomHiHowAreYouText", ROMX
_MomHiHowAreYouText::
	text "Hi, <PLAYER>!"
	wrap "How are you?"
	prompt

SECTION "_MomFoundAnItemText", ROMX
_MomFoundAnItemText::
	text "I found a useful item shopping,"
	line "so"
	prompt

SECTION "_MomBoughtWithYourMoneyText", ROMX
_MomBoughtWithYourMoneyText::
	text "I bought it with your money."
	line "Sorry!"
	prompt

SECTION "_MomItsInPCText", ROMX
_MomItsInPCText::
	text "It's in your PC. You'll like it!"
	done

SECTION "_MomFoundADollText", ROMX
_MomFoundADollText::
	text "While shopping today, I saw this"
	line "adorable doll, so"
	prompt

SECTION "_MomItsInYourRoomText", ROMX
_MomItsInYourRoomText::
	text "It's in your room. You'll love it!"
	done

SECTION "_MonWasSentToText", ROMX
_MonWasSentToText::
	text_ram wPlayerTrademonSpeciesName
	text " was"
	wrap "sent to "
	text_ram wOTTrademonSenderName
	text "."
	done

SECTION "_BidsFarewellToMonText", ROMX
_BidsFarewellToMonText::
	text_ram wOTTrademonSenderName
	text " bids"
	wrap "farewell to"
	done

SECTION "_MonNameBidsFarewellText", ROMX
_MonNameBidsFarewellText::
	text_ram wOTTrademonSpeciesName
	text "."
	done

SECTION "_TakeGoodCareOfMonText", ROMX
_TakeGoodCareOfMonText::
	text "Take good care of"
	wrap ""
	text_ram wOTTrademonSpeciesName
	text "."
	done

SECTION "_ForYourMonSendsText", ROMX
_ForYourMonSendsText::
	text "For "
	text_ram wPlayerTrademonSenderName
	text "'s"
	wrap ""
	text_ram wPlayerTrademonSpeciesName
	text ","
	done

SECTION "_OTSendsText", ROMX
_OTSendsText::
	text_ram wOTTrademonSenderName
	text " sends"
	wrap ""
	text_ram wOTTrademonSpeciesName
	text "."
	done

SECTION "_WillTradeText", ROMX
_WillTradeText::
	text_ram wOTTrademonSenderName
	text " will"
	wrap "trade "
	text_ram wOTTrademonSpeciesName
	text_end

SECTION "_ForYourMonWillTradeText", ROMX
_ForYourMonWillTradeText::
	text "for "
	text_ram wPlayerTrademonSenderName
	text "'s"
	wrap ""
	text_ram wPlayerTrademonSpeciesName
	text "."
	done

; Oak's Pokémon Talk

SECTION "_OPT_IntroText1", ROMX
_OPT_IntroText1::
	line "Mary: Prof.Oak's"
	done

SECTION "_OPT_IntroText2", ROMX
_OPT_IntroText2::
	line "#mon Talk!"
	done

SECTION "_OPT_IntroText3", ROMX
_OPT_IntroText3::
	line "With me, Mary!"
	done

SECTION "_OPT_OakText1", ROMX
_OPT_OakText1::
	line "Oak: "
	text_ram wMonOrItemNameBuffer
	done

SECTION "_OPT_OakText2", ROMX
_OPT_OakText2::
	line "may be seen around"
	done

SECTION "_OPT_OakText3", ROMX
_OPT_OakText3::
	line ""
	text_ram wStringBuffer1
	text "."
	done

SECTION "_OPT_MaryText1", ROMX
_OPT_MaryText1::
	line "Mary: "
	text_ram wStringBuffer1
	text "'s"
	done

SECTION "OPT_SweetAdorably", ROMX
OPT_SweetAdorably::
	line "sweet and adorably"
	done

SECTION "OPT_WigglySlickly", ROMX
OPT_WigglySlickly::
	line "wiggly and slickly"
	done

SECTION "OPT_AptlyNamed", ROMX
OPT_AptlyNamed::
	line "aptly named and"
	done

SECTION "OPT_UndeniablyKindOf", ROMX
OPT_UndeniablyKindOf::
	line "undeniably kind of"
	done

SECTION "OPT_Unbearably", ROMX
OPT_Unbearably::
	line "so, so unbearably"
	done

SECTION "OPT_WowImpressively", ROMX
OPT_WowImpressively::
	line "wow, impressively"
	done

SECTION "OPT_AlmostPoisonously", ROMX
OPT_AlmostPoisonously::
	line "almost poisonously"
	done

SECTION "OPT_Sensually", ROMX
OPT_Sensually::
	line "ooh, so sensually"
	done

SECTION "OPT_Mischievously", ROMX
OPT_Mischievously::
	line "so mischievously"
	done

SECTION "OPT_Topically", ROMX
OPT_Topically::
	line "so very topically"
	done

SECTION "OPT_Addictively", ROMX
OPT_Addictively::
	line "sure addictively"
	done

SECTION "OPT_LooksInWater", ROMX
OPT_LooksInWater::
	line "looks in water is"
	done

SECTION "OPT_EvolutionMustBe", ROMX
OPT_EvolutionMustBe::
	line "Digivolution must be"
	done

SECTION "OPT_Provocatively", ROMX
OPT_Provocatively::
	line "provocatively"
	done

SECTION "OPT_FlippedOut", ROMX
OPT_FlippedOut::
	line "so flipped out and"
	done

SECTION "OPT_HeartMeltingly", ROMX
OPT_HeartMeltingly::
	line "heart-meltingly"
	done

SECTION "OPT_Cute", ROMX
OPT_Cute::
	line "cute."
	done

SECTION "OPT_Weird", ROMX
OPT_Weird::
	line "weird."
	done

SECTION "OPT_Pleasant", ROMX
OPT_Pleasant::
	line "pleasant."
	done

SECTION "OPT_BoldSortOf", ROMX
OPT_BoldSortOf::
	line "bold, sort of."
	done

SECTION "OPT_Frightening", ROMX
OPT_Frightening::
	line "frightening."
	done

SECTION "OPT_SuaveDebonair", ROMX
OPT_SuaveDebonair::
	line "suave & debonair!"
	done

SECTION "OPT_Powerful", ROMX
OPT_Powerful::
	line "powerful."
	done

SECTION "OPT_Exciting", ROMX
OPT_Exciting::
	line "exciting."
	done

SECTION "OPT_Groovy", ROMX
OPT_Groovy::
	line "groovy!"
	done

SECTION "OPT_Inspiring", ROMX
OPT_Inspiring::
	line "inspiring."
	done

SECTION "OPT_Friendly", ROMX
OPT_Friendly::
	line "friendly."
	done

SECTION "OPT_HotHotHot", ROMX
OPT_HotHotHot::
	line "hot, hot, hot!"
	done

SECTION "OPT_Stimulating", ROMX
OPT_Stimulating::
	line "stimulating."
	done

SECTION "OPT_Guarded", ROMX
OPT_Guarded::
	line "guarded."
	done

SECTION "OPT_Lovely", ROMX
OPT_Lovely::
	line "lovely."
	done

SECTION "OPT_Speedy", ROMX
OPT_Speedy::
	line "speedy."
	done

SECTION "_OPT_PokemonChannelText", ROMX
_OPT_PokemonChannelText::
	text "#mon"
	done

; Pokémon Music Channel / Pokémusic

SECTION "_BenIntroText1", ROMX
_BenIntroText1::
	line "Ben: #mon Music"
	done

SECTION "_BenIntroText2", ROMX
_BenIntroText2::
	line "Channel! ♪"
	done

SECTION "_BenIntroText3", ROMX
_BenIntroText3::
	line "It's me, DJ Ben! ♪"
	done

SECTION "_FernIntroText1", ROMX
_FernIntroText1::
	line "Fern: #music! ♪"
	done

SECTION "_FernIntroText2", ROMX
_FernIntroText2::
	line "With DJ Fern! ♪"
	done

SECTION "_BenFernText1", ROMX
_BenFernText1::
	line "Today's "
	text_today
	text ","
	done

SECTION "_BenFernText2A", ROMX
_BenFernText2A::
	line "so let's jam to"
	done

SECTION "_BenFernText2B", ROMX
_BenFernText2B::
	line "so chill out to"
	done

SECTION "_BenFernText3A", ROMX
_BenFernText3A::
	line "#mon March!"
	done

SECTION "_BenFernText3B", ROMX
_BenFernText3B::
	line "#mon Lullaby!"
	done

; Lucky Channel

SECTION "_LC_Text1", ROMX
_LC_Text1::
	line "Reed: Yeehaw! How"
	done

SECTION "_LC_Text2", ROMX
_LC_Text2::
	line "y'all doin' now?"
	done

SECTION "_LC_Text3", ROMX
_LC_Text3::
	line "Whether you're up"
	done

SECTION "_LC_Text4", ROMX
_LC_Text4::
	line "or way down low,"
	done

SECTION "_LC_Text5", ROMX
_LC_Text5::
	line "don't you miss the"
	done

SECTION "_LC_Text6", ROMX
_LC_Text6::
	line "Lucky Number Show!"
	done

SECTION "_LC_Text7", ROMX
_LC_Text7::
	line "Today's Lucky"
	done

SECTION "_LC_Text8", ROMX
_LC_Text8::
	line "Number is "
	text_pause
	text_ram wStringBuffer1
	text "!"
	done

SECTION "_LC_Text9", ROMX
_LC_Text9::
	line "I'll repeat that!"
	done

SECTION "_LC_Text10", ROMX
_LC_Text10::
	line "Match it and go to"
	done

SECTION "_LC_Text11", ROMX
_LC_Text11::
	line "the Radio Tower!"
	done

SECTION "_LC_DragText1", ROMX
_LC_DragText1::
	line "…Repeating myself"
	done

SECTION "_LC_DragText2", ROMX
_LC_DragText2::
	line "gets to be a drag…"
	done

; Places and People

SECTION "_PnP_Text1", ROMX
_PnP_Text1::
	line "Places and People!"
	done

SECTION "_PnP_Text2", ROMX
_PnP_Text2::
	line "Brought to you by"
	done

SECTION "_PnP_Text3", ROMX
_PnP_Text3::
	line "me, DJ Lily!"
	done

SECTION "_PnP_Text4", ROMX
_PnP_Text4::
	line ""
	text_ram wStringBuffer2
	text " "
	text_ram wStringBuffer1
	done

SECTION "_PnP_cute", ROMX
_PnP_cute::
	line "is cute."
	done

SECTION "_PnP_lazy", ROMX
_PnP_lazy::
	line "is sort of lazy."
	done

SECTION "_PnP_happy", ROMX
_PnP_happy::
	line "is always happy."
	done

SECTION "_PnP_noisy", ROMX
_PnP_noisy::
	line "is quite noisy."
	done

SECTION "_PnP_precocious", ROMX
_PnP_precocious::
	line "is precocious."
	done

SECTION "_PnP_bold", ROMX
_PnP_bold::
	line "is somewhat bold."
	done

SECTION "_PnP_picky", ROMX
_PnP_picky::
	line "is too picky!"
	done

SECTION "_PnP_sortofok", ROMX
_PnP_sortofok::
	line "is sort of OK."
	done

SECTION "_PnP_soso", ROMX
_PnP_soso::
	line "is just so-so."
	done

SECTION "_PnP_great", ROMX
_PnP_great::
	line "is actually great."
	done

SECTION "_PnP_mytype", ROMX
_PnP_mytype::
	line "is just my type."
	done

SECTION "_PnP_cool", ROMX
_PnP_cool::
	line "is so cool, no?"
	done

SECTION "_PnP_inspiring", ROMX
_PnP_inspiring::
	line "is inspiring!"
	done

SECTION "_PnP_weird", ROMX
_PnP_weird::
	line "is kind of weird."
	done

SECTION "_PnP_rightforme", ROMX
_PnP_rightforme::
	line "is right for me?"
	done

SECTION "_PnP_odd", ROMX
_PnP_odd::
	line "is definitely odd!"
	done

SECTION "_PnP_Text5", ROMX
_PnP_Text5::
	line ""
	text_ram wStringBuffer1
	done

SECTION "_RocketRadioText1", ROMX
_RocketRadioText1::
	line "… …Ahem, we are"
	done

SECTION "_RocketRadioText2", ROMX
_RocketRadioText2::
	line "Team Rocket!"
	done

SECTION "_RocketRadioText3", ROMX
_RocketRadioText3::
	line "After three years"
	done

SECTION "_RocketRadioText4", ROMX
_RocketRadioText4::
	line "of preparation, we"
	done

SECTION "_RocketRadioText5", ROMX
_RocketRadioText5::
	line "have risen again"
	done

SECTION "_RocketRadioText6", ROMX
_RocketRadioText6::
	line "from the ashes!"
	done

SECTION "_RocketRadioText7", ROMX
_RocketRadioText7::
	line "Giovanni! "
	text_pause
	text "Can you"
	done

SECTION "_RocketRadioText8", ROMX
_RocketRadioText8::
	line "hear?"
	text_pause
	text " We did it!"
	done

SECTION "_RocketRadioText9", ROMX
_RocketRadioText9::
	line ""
	text_pause
	text "Where is our boss?"
	done

SECTION "_RocketRadioText10", ROMX
_RocketRadioText10::
	line ""
	text_pause
	text "Is he listening?"
	done

SECTION "_BuenaRadioText1", ROMX
_BuenaRadioText1::
	line "Buena: Buena here!"
	done

SECTION "_BuenaRadioText2", ROMX
_BuenaRadioText2::
	line "Today's password!"
	done

SECTION "_BuenaRadioText3", ROMX
_BuenaRadioText3::
	line "Let me think… It's"
	done

SECTION "_BuenaRadioText4", ROMX
_BuenaRadioText4::
	line ""
	text_ram wStringBuffer1
	text "!"
	done

SECTION "_BuenaRadioText5", ROMX
_BuenaRadioText5::
	line "Don't forget it!"
	done

SECTION "_BuenaRadioText6", ROMX
_BuenaRadioText6::
	line "I'm in Goldenrod's"
	done

SECTION "_BuenaRadioText7", ROMX
_BuenaRadioText7::
	line "Radio Tower!"
	done

SECTION "_BuenaRadioMidnightText1", ROMX
_BuenaRadioMidnightText1::
	line "Buena: Oh my…"
	done

SECTION "_BuenaRadioMidnightText2", ROMX
_BuenaRadioMidnightText2::
	line "It's midnight! I"
	done

SECTION "_BuenaRadioMidnightText3", ROMX
_BuenaRadioMidnightText3::
	line "have to shut down!"
	done

SECTION "_BuenaRadioMidnightText4", ROMX
_BuenaRadioMidnightText4::
	line "Thanks for tuning"
	done

SECTION "_BuenaRadioMidnightText5", ROMX
_BuenaRadioMidnightText5::
	line "in to the end! But"
	done

SECTION "_BuenaRadioMidnightText6", ROMX
_BuenaRadioMidnightText6::
	line "don't stay up too"
	done

SECTION "_BuenaRadioMidnightText7", ROMX
_BuenaRadioMidnightText7::
	line "late! Presented to"
	done

SECTION "_BuenaRadioMidnightText8", ROMX
_BuenaRadioMidnightText8::
	line "you by DJ Buena!"
	done

SECTION "_BuenaRadioMidnightText9", ROMX
_BuenaRadioMidnightText9::
	line "I'm outta here!"
	done

SECTION "_BuenaRadioMidnightText10", ROMX
_BuenaRadioMidnightText10::
	line "…"
	done

SECTION "_BuenaOffTheAirText", ROMX
_BuenaOffTheAirText::
	line ""
	done

SECTION "Text_EnemyUsed", ROMX
Text_EnemyUsed::
	text "<ENEMY>"
	wrap "used "
	text_ram wMonOrItemNameBuffer
	text "!"
	prompt

SECTION "Text_EnemyUsedOn", ROMX
Text_EnemyUsedOn::
	text "<ENEMY>"
	wrap "used "
	text_ram wMonOrItemNameBuffer
	wrap "on "
	text_ram wEnemyMonNickname
	text "!"
	prompt

SECTION "_AskFloorElevatorText", ROMX
_AskFloorElevatorText::
	text "Which floor?"
	done

SECTION "_BugCatchingContestTimeUpText", ROMX
_BugCatchingContestTimeUpText::
	text "Announcer: BEEEP!"

	para "Time's up!"
	done

SECTION "_BugCatchingContestIsOverText", ROMX
_BugCatchingContestIsOverText::
	text "Announcer: The Contest is over!"
	done

SECTION "_RepelWoreOffText", ROMX
_RepelWoreOffText::
	text "Repel's effect wore off."
	done

SECTION "UseAnotherRepelText", ROMX
UseAnotherRepelText::
	text "Repel's effect wore off."

	para "Use another?"
	done

SECTION "_JustSawSomeRareMonText", ROMX
_JustSawSomeRareMonText::
	text "I just saw some"
	wrap "rare "
	text_ram wStringBuffer1
	text " in"
	wrap ""
	text_ram wStringBuffer2
	text "."

	para "I'll write you if I see another"
	line "rare #mon, OK?"
	prompt

SECTION "_SavingRecordText", ROMX
_SavingRecordText::
	text "Saving record… Don't turn off!"
	done

SECTION "_NoCoinsText", ROMX
_NoCoinsText::
	text "You have no coins."
	prompt

SECTION "_NoCoinCaseText", ROMX
_NoCoinCaseText::
	text "You don't have a Coin Case."
	prompt

SECTION "_NPCTradeCableText", ROMX
_NPCTradeCableText::
	text "OK, connect the Game Link"
	line "Cable."
	prompt

SECTION "Text_NPCTraded", ROMX
Text_NPCTraded::
	text "<PLAYER> traded"
	wrap ""
	text_ram wMonOrItemNameBuffer
	text " for"
	wrap ""
	text_ram wStringBuffer2
	text "."
	done

SECTION "_NPCTradeFanfareText", ROMX
_NPCTradeFanfareText::
	text_sound SFX_DEX_FANFARE_80_109
	text_pause
	text_end

SECTION "_NPCTradeIntroText1", ROMX
_NPCTradeIntroText1::
	text "I collect #mon."
	wrap "Do you have"
	wrap ""
	text_ram wStringBuffer1
	text "?"

	para "Want to trade it"
	wrap "for my "
	text_ram wStringBuffer2
	text "?"
	done

SECTION "_NPCTradeCancelText1", ROMX
_NPCTradeCancelText1::
	text "You don't want to trade? Aww…"
	done

SECTION "_NPCTradeWrongText1", ROMX
_NPCTradeWrongText1::
	text "Huh? That's not"
	wrap ""
	text_ram wStringBuffer1
	text "."
	wrap "What a letdown…"
	done

SECTION "_NPCTradeCompleteText1", ROMX
_NPCTradeCompleteText1::
	text "Yay! I got myself"
	wrap ""
	text_ram wStringBuffer1
	text "!"
	wrap "Thanks!"
	done

SECTION "_NPCTradeAfterText1", ROMX
_NPCTradeAfterText1::
	text "Hi, how's my old"
	wrap ""
	text_ram wStringBuffer2
	text " doing?"
	done

SECTION "_NPCTradeIntroText2", ROMX
_NPCTradeIntroText2::
	text "Hi, I'm looking for this #mon."

	para "If you have"
	wrap ""
	text_ram wStringBuffer1
	text ", would"
	wrap "you trade it for"
	wrap "my "
	text_ram wStringBuffer2
	text "?"
	done

SECTION "_NPCTradeCancelText2", ROMX
_NPCTradeCancelText2::
	text "You don't have one either?"

	para "Gee, that's really disappointing…"
	done

SECTION "_NPCTradeWrongText2", ROMX
_NPCTradeWrongText2::
	text "You don't have"
	wrap ""
	text_ram wStringBuffer1
	text "? That's"
	wrap "too bad, then."
	done

SECTION "_NPCTradeCompleteText2", ROMX
_NPCTradeCompleteText2::
	text "Great! Thank you!"

	para "I finally got"
	wrap ""
	text_ram wStringBuffer1
	text "."
	done

SECTION "_NPCTradeAfterText2", ROMX
_NPCTradeAfterText2::
	text "Hi! The "
	text_ram wMonOrItemNameBuffer
	wrap "you traded me is"
	wrap "doing great!"
	done

SECTION "_NPCTradeIntroText3", ROMX
_NPCTradeIntroText3::
	text_ram wMonOrItemNameBuffer
	text "'s cute,"
	wrap "but I don't have"
	wrap "it. Do you have"
	wrap ""
	text_ram wStringBuffer1
	text "?"

	para "Want to trade it"
	wrap "for my "
	text_ram wStringBuffer2
	text "?"
	done

SECTION "_NPCTradeCancelText3", ROMX
_NPCTradeCancelText3::
	text "You don't want to trade?"
	line "Oh, darn…"
	done

SECTION "_NPCTradeWrongText3", ROMX
_NPCTradeWrongText3::
	text "That's not"
	wrap ""
	text_ram wStringBuffer1
	text "."

	para "Please trade with me if you"
	line "get one."
	done

SECTION "_NPCTradeCompleteText3", ROMX
_NPCTradeCompleteText3::
	text "Wow! Thank you!"
	wrap "I always wanted"
	wrap ""
	text_ram wMonOrItemNameBuffer
	text "!"
	done

SECTION "_NPCTradeAfterText3", ROMX
_NPCTradeAfterText3::
	text "How is that"
	wrap ""
	text_ram wStringBuffer2
	text " I"
	wrap "traded you doing?"

	para "Your "
	text_ram wMonOrItemNameBuffer
	text "'s"
	wrap "so cute!"
	done

SECTION "_NPCTradeCompleteText4", ROMX
_NPCTradeCompleteText4::
	text "Uh? What happened?"
	done

SECTION "_NPCTradeAfterText4", ROMX
_NPCTradeAfterText4::
	text "Trading is so odd…"

	para "I still have a lot to learn"
	line "about it."
	done

SECTION "_MomLeavingText1", ROMX
_MomLeavingText1::
	text "Wow, that's a cute #mon."

	para "Where did you get it?"

	para "…"

	para "So, you're leaving on an"
	line "adventure…"

	para "OK!"
	line "I'll help too."

	para "But what can I do for you?"

	para "I know! I'll save money for you."

	para "On a long journey, money's"
	line "important."

	para "Do you want me to save"
	line "your money?"
	done

SECTION "_MomLeavingText2", ROMX
_MomLeavingText2::
	text "OK, I'll take care of your money."

	para "………………"
	prompt

SECTION "_MomLeavingText3", ROMX
_MomLeavingText3::
	text "Be careful."

	para "#mon are your friends. You"
	line "need to work as a team."

	para "Now, go on!"
	done

SECTION "_MomIsThisAboutYourMoneyText", ROMX
_MomIsThisAboutYourMoneyText::
	text "Hi! Welcome home! You're trying"
	line "very hard, I see."

	para "I've kept your room tidy."

	para "Or is this about your money?"
	done

SECTION "_MomBankWhatDoYouWantToDoText", ROMX
_MomBankWhatDoYouWantToDoText::
	text "What do you want to do?"
	done

SECTION "_MomStoreMoneyText", ROMX
_MomStoreMoneyText::
	text "How much do you want to save?"
	done

SECTION "_MomTakeMoneyText", ROMX
_MomTakeMoneyText::
	text "How much do you want to take?"
	done

SECTION "_MomSaveMoneyText", ROMX
_MomSaveMoneyText::
	text "Do you want to save some"
	line "money?"
	done

SECTION "_MomHaventSavedThatMuchText", ROMX
_MomHaventSavedThatMuchText::
	text "You haven't saved that much."
	prompt

SECTION "_MomNotEnoughRoomInWalletText", ROMX
_MomNotEnoughRoomInWalletText::
	text "You can't take that much."
	prompt

SECTION "_MomInsufficientFundsInWalletText", ROMX
_MomInsufficientFundsInWalletText::
	text "You don't have that much."
	prompt

SECTION "_MomNotEnoughRoomInBankText", ROMX
_MomNotEnoughRoomInBankText::
	text "You can't save that much."
	prompt

SECTION "_MomStartSavingMoneyText", ROMX
_MomStartSavingMoneyText::
	text "OK, I'll save your money."
	line "Trust me!"

	para "<PLAYER>, stick"
	wrap "with it!"
	done

SECTION "_MomStoredMoneyText", ROMX
_MomStoredMoneyText::
	text "Your money's safe here!"
	line "Get going!"
	done

SECTION "_MomTakenMoneyText", ROMX
_MomTakenMoneyText::
	text "<PLAYER>, don't"
	wrap "give up!"
	done

SECTION "_MomJustDoWhatYouCanText", ROMX
_MomJustDoWhatYouCanText::
	text "Just do what you can."
	done

SECTION "_DayCareManIntroText", ROMX
_DayCareManIntroText::
	text "I'm the Day-Care Man. Want me"
	line "to raise a #mon?"
	done

SECTION "_DayCareManIntroEggText", ROMX
_DayCareManIntroEggText::
	text "I'm the Day-Care Man. Do you"
	line "know about Digi-eggs?"

	para "I was raising #mon with my"
	line "wife, you see."

	para "We were shocked to find a"
	line "Digi-egg!"

	para "How incredible is that?"

	para "So, want me to raise a #mon?"
	done

SECTION "_DayCareLadyIntroText", ROMX
_DayCareLadyIntroText::
	text "I'm the Day-Care Lady."

	para "Should I raise a #mon"
	line "for you?"
	done

SECTION "_DayCareLadyIntroEggText", ROMX
_DayCareLadyIntroEggText::
	text "I'm the Day-Care Lady. Do you"
	line "know about Digi-eggs?"

	para "My husband and I were raising"
	line "some #mon, you see."

	para "We were shocked to find a"
	line "Digi-egg!"

	para "How incredible could that be?"

	para "Should I raise a #mon"
	line "for you?"
	done

SECTION "_WhatShouldIRaiseText", ROMX
_WhatShouldIRaiseText::
	text "What should I raise for you?"
	prompt

SECTION "_OnlyOneMonText", ROMX
_OnlyOneMonText::
	text "Oh? But you have just"
	line "one #mon."
	prompt

SECTION "_CantAcceptEggText", ROMX
_CantAcceptEggText::
	text "Sorry, but I can't accept a"
	line "Digi-egg."
	prompt

SECTION "_RemoveMailText", ROMX
_RemoveMailText::
	text "Remove Mail before you come"
	line "see me."
	prompt

SECTION "_LastHealthyMonText", ROMX
_LastHealthyMonText::
	text "If you give me that, what will"
	line "you battle with?"
	prompt

SECTION "_IllRaiseYourMonText", ROMX
_IllRaiseYourMonText::
	text "OK. I'll raise"
	wrap "your "
	text_ram wStringBuffer1
	text "."
	prompt

SECTION "_ComeBackLaterText", ROMX
_ComeBackLaterText::
	text "Come back for it later."
	done

SECTION "_AreWeGeniusesText", ROMX
_AreWeGeniusesText::
	text "Are we geniuses or"
	wrap "what? Want to see"
	wrap "your "
	text_ram wStringBuffer1
	text "?"
	done

SECTION "_YourMonHasGrownText", ROMX
_YourMonHasGrownText::
	text "Your "
	text_ram wStringBuffer1
	wrap "has grown a lot."

	para "Its level grew"
	wrap "by "
	text_decimal wStringBuffer2 + 1, 1, 3
	text "."

	para "If you want your"
	wrap "#mon back, it"
	wrap "will cost ¥"
	text_decimal wStringBuffer2 + 2, 3, 5
	text "."
	done

SECTION "_PerfectHeresYourMonText", ROMX
_PerfectHeresYourMonText::
	text "Perfect! Here's your #mon."
	prompt

SECTION "_GotBackMonText", ROMX
_GotBackMonText::
	text "<PLAYER> got back"
	wrap ""
	text_ram wStringBuffer1
	text "."
	prompt

SECTION "_BackAlreadyText", ROMX
_BackAlreadyText::
	text "Huh? Back already?"
	wrap "Your "
	text_ram wStringBuffer1
	wrap "needs a little"
	wrap "more time with us."

	para "If you want your #mon back,"
	line "it will cost ¥100."
	done

SECTION "_HaveNoRoomText", ROMX
_HaveNoRoomText::
	text "You have no room for it."
	prompt

SECTION "_NotEnoughMoneyText", ROMX
_NotEnoughMoneyText::
	text "You don't have enough money."
	prompt

SECTION "_OhFineThenText", ROMX
_OhFineThenText::
	text "Oh, fine then."
	prompt

SECTION "_ComeAgainText", ROMX
_ComeAgainText::
	text "Come again."
	done

SECTION "_NotYetText", ROMX
_NotYetText::
	text "Not yet…"
	done

SECTION "_FoundAnEggAgainText", ROMX
_FoundAnEggAgainText::
	text "Ah, it's you!"

	para "Your #mon had another"
	line "Digi-egg!"

	para "You want it?"
	done

SECTION "_FoundAnEggText", ROMX
_FoundAnEggText::
	text "Ah, it's you!"

	para "We were raising your #mon,"

	para "and my goodness, were"
	line "we surprised!"

	para "Your #mon had a Digi-egg!"

	para "We don't know how it got there,"

	para "but your #mon had it. You"
	line "want it?"
	done

SECTION "_ReceivedEggText", ROMX
_ReceivedEggText::
	text "<PLAYER> received"
	wrap "the Digi-egg!"
	done

SECTION "_TakeGoodCareOfEggText", ROMX
_TakeGoodCareOfEggText::
	text "Take good care of it."
	done

SECTION "_IllKeepItThanksText", ROMX
_IllKeepItThanksText::
	text "Well then, I'll keep it. Thanks!"
	done

SECTION "_NoRoomForEggText", ROMX
_NoRoomForEggText::
	text "You have no room in your party"
	line "or your Box."
	cont "Come back later."
	done

SECTION "_NameRaterHelloText", ROMX
_NameRaterHelloText::
	text "Hello, hello! I'm the Name Rater."

	para "I rate the names of #mon."

	para "Would you like me to rate"
	line "names?"
	done

SECTION "_NameRaterWhichMonText", ROMX
_NameRaterWhichMonText::
	text "Which #mon's nickname should"
	line "I rate for you?"
	prompt

SECTION "_NameRaterBetterNameText", ROMX
_NameRaterBetterNameText::
	text "Hm… "
	text_ram wStringBuffer1
	text "…"
	wrap "That's a fairly"
	wrap "decent name."

	para "But, how about a slightly"
	line "better nickname?"

	para "Want me to give it a better"
	line "name?"
	done

SECTION "_NameRaterWhatNameText", ROMX
_NameRaterWhatNameText::
	text "All right. What name should we"
	line "give it, then?"
	prompt

SECTION "_NameRaterFinishedText", ROMX
_NameRaterFinishedText::
	text "That's a better name than"
	line "before!"

	para "Well done!"
	done

SECTION "_NameRaterComeAgainText", ROMX
_NameRaterComeAgainText::
	text "OK, then. Come again sometime."
	done

SECTION "_NameRaterPerfectNameText", ROMX
_NameRaterPerfectNameText::
	text "Hm… "
	text_ram wStringBuffer1
	text "?"
	wrap "What a great name!"
	wrap "It's perfect."

	para "Treat "
	text_ram wStringBuffer1
	wrap "with loving care."
	done

SECTION "_NameRaterEggText", ROMX
_NameRaterEggText::
	text "Whoa… That's just a Digi-egg."
	done

SECTION "_NameRaterSameNameText", ROMX
_NameRaterSameNameText::
	text "It might look the same"
	line "as before,"

	para "but this new name is much"
	line "better!"

	para "Well done!"
	done

SECTION "_NameRaterNamedText", ROMX
_NameRaterNamedText::
	text "All right. This"
	wrap "#mon is now"
	wrap "named "
	text_ram wStringBuffer1
	text "."
	prompt

SECTION "Text_Gained", ROMX
Text_Gained::
	text_ram wStringBuffer1
	text " gained@"
	text_end

SECTION "Text_ABoostedStringBuffer2ExpPoints", ROMX
Text_ABoostedStringBuffer2ExpPoints::
	wrap "a boosted"
	wrap ""
	text_decimal wStringBuffer2, 3, 6
	text " Exp.Points!"
	prompt

SECTION "Text_StringBuffer2ExpPoints", ROMX
Text_StringBuffer2ExpPoints::
	wrap ""
	text_decimal wStringBuffer2, 3, 6
	text " Exp.Points!"
	prompt

SECTION "Text_GoPkmn", ROMX
Text_GoPkmn::
	text "Go! @"
	text_end

SECTION "Text_DoItPkmn", ROMX
Text_DoItPkmn::
	text "Do it! @"
	text_end

SECTION "Text_GoForItPkmn", ROMX
Text_GoForItPkmn::
	text "Go for it, @"
	text_end

SECTION "Text_YourFoesWeakGetmPkmn", ROMX
Text_YourFoesWeakGetmPkmn::
	text "Your foe's weak!"
	line "Get'm, @"
	text_end

SECTION "Text_BattleMonNick01", ROMX
Text_BattleMonNick01::
	text_ram wBattleMonNickname
	text "!"
	done

SECTION "Text_BattleMonNickComma", ROMX
Text_BattleMonNickComma::
	text_ram wBattleMonNickname
	text ",@"
	text_end

SECTION "Text_ThatsEnoughComeBack", ROMX
Text_ThatsEnoughComeBack::
	text " that's"
	wrap "enough!"
	wrap "Come back!@"
	text_end

SECTION "Text_OKComeBack", ROMX
Text_OKComeBack::
	text " OK!"
	wrap "Come back!@"
	text_end

SECTION "Text_GoodComeBack", ROMX
Text_GoodComeBack::
	text " good!"
	wrap "Come back!@"
	text_end

SECTION "Text_ComeBack", ROMX
Text_ComeBack::
	text " come"
	wrap "back!"
	done

SECTION "_BootedTMText", ROMX
_BootedTMText::
	text "Booted up a TM."
	done

SECTION "_BootedHMText", ROMX
_BootedHMText::
	text "Booted up an HM."
	done

SECTION "_ContainedMoveText", ROMX
_ContainedMoveText::
	text "It contained"
	wrap ""
	text_ram wStringBuffer2
	text "."

	para "Teach "
	text_ram wStringBuffer2
	wrap "to a #mon?"
	done

SECTION "_TMHMNotCompatibleText", ROMX
_TMHMNotCompatibleText::
	text_ram wStringBuffer2
	text " is"
	wrap "not compatible"
	wrap "with "
	text_ram wStringBuffer1
	text "."

	para "It can't learn"
	wrap ""
	text_ram wStringBuffer2
	text "."
	prompt

SECTION "_BadgeRequiredText", ROMX
_BadgeRequiredText::
	text "Sorry! A new Badge is required."
	prompt

SECTION "_CantUseItemText", ROMX
_CantUseItemText::
	text "Can't use that here."
	prompt

SECTION "_UseCutText", ROMX
_UseCutText::
	text_ram wStringBuffer2
	text " used"
	wrap "Cut!"
	prompt

SECTION "_CutNothingText", ROMX
_CutNothingText::
	text "There's nothing to Cut here."
	prompt

SECTION "_AskFlashText", ROMX
_AskFlashText::
	text "It's pitch black. Want to"
	line "use Flash?"
	done

SECTION "_BlindingFlashText", ROMX
_BlindingFlashText::
	text "A blinding Flash"
	line "lights the area!"
	text_promptbutton
	text_end

SECTION "_UsedSurfText", ROMX
_UsedSurfText::
	text_ram wStringBuffer2
	text " used"
	wrap "Surf!"
	done

SECTION "_CantSurfText", ROMX
_CantSurfText::
	text "You can't Surf here."
	prompt

SECTION "_AlreadySurfingText", ROMX
_AlreadySurfingText::
	text "You're already Surfing."
	prompt

SECTION "_AskSurfText", ROMX
_AskSurfText::
	text "The water is calm. Want"
	line "to Surf?"
	done

SECTION "_UseWaterfallText", ROMX
_UseWaterfallText::
	text_ram wStringBuffer2
	text " used"
	wrap "Waterfall!"
	done

SECTION "_HugeWaterfallText", ROMX
_HugeWaterfallText::
	text "Wow, it's a huge waterfall."
	done

SECTION "_AskWaterfallText", ROMX
_AskWaterfallText::
	text "Do you want to use Waterfall?"
	done

SECTION "_UseDigText", ROMX
_UseDigText::
	text_ram wStringBuffer2
	text " used"
	wrap "Dig!"
	done

SECTION "_UseEscapeRopeText", ROMX
_UseEscapeRopeText::
	text "<PLAYER> used an"
	wrap "Escape Rope."
	done

SECTION "_CantUseDigText", ROMX
_CantUseDigText::
	text "Can't use that here."
	done

SECTION "_CantUseTeleportText", ROMX
_CantUseTeleportText::
	text "Can't use that here."

	para ""
	done

SECTION "_UseStrengthText", ROMX
_UseStrengthText::
	text_ram wStringBuffer2
	text " used"
	wrap "Strength!"
	done

SECTION "_MoveBoulderText", ROMX
_MoveBoulderText::
	text_ram wStringBuffer1
	text " can"
	wrap "move boulders."
	prompt

SECTION "_AskStrengthText", ROMX
_AskStrengthText::
	text "A #mon may be able to"
	line "move this."

	para "Want to use Strength?"
	done

SECTION "_BouldersMoveText", ROMX
_BouldersMoveText::
	text "Boulders may now be moved!"
	done

SECTION "_BouldersMayMoveText", ROMX
_BouldersMayMoveText::
	text "A #mon may be able to"
	line "move this."
	done

SECTION "_UseWhirlpoolText", ROMX
_UseWhirlpoolText::
	text_ram wStringBuffer2
	text " used"
	wrap "Whirlpool!"
	prompt

SECTION "_MayPassWhirlpoolText", ROMX
_MayPassWhirlpoolText::
	text "It's a vicious whirlpool!"

	para "A #mon may be able to"
	line "pass it."
	done

SECTION "_AskWhirlpoolText", ROMX
_AskWhirlpoolText::
	text "A whirlpool is in the way."

	para "Want to use Whirlpool?"
	done

SECTION "_UseHeadbuttText", ROMX
_UseHeadbuttText::
	text_ram wStringBuffer2
	text " did a"
	wrap "Headbutt!"
	prompt

SECTION "_HeadbuttNothingText", ROMX
_HeadbuttNothingText::
	text "Nope. Nothing…"
	done

SECTION "_AskHeadbuttText", ROMX
_AskHeadbuttText::
	text "A #mon could be in this tree."

	para "Want to Headbutt it?"
	done

SECTION "_UseRockSmashText", ROMX
_UseRockSmashText::
	text_ram wStringBuffer2
	text " used"
if DEF(FAITHFUL)
	wrap "Rock Smash!"
else
	wrap "Brick Break!"
endc
	prompt

SECTION "_MaySmashText", ROMX
_MaySmashText::
	text "Maybe a #mon can break this."
	done

SECTION "_AskRockSmashText", ROMX
_AskRockSmashText::
	text "This rock looks breakable."

if DEF(FAITHFUL)
	para "Want to use Rock Smash?"
else
	para "Want to use Brick Break?"
endc
	done

SECTION "_RodBiteText", ROMX
_RodBiteText::
	text "Oh!"
	line "A bite!"
	prompt

SECTION "_RodNothingText", ROMX
_RodNothingText::
	text "Not even a nibble!"

	para "Keep fishing?"
	done

SECTION "_CantGetOffBikeText", ROMX
_CantGetOffBikeText::
	text "You can't get off here!"
	done

SECTION "_GotOnBikeText", ROMX
_GotOnBikeText::
	text "<PLAYER> got on the"
	wrap ""
	text_ram wStringBuffer2
	text "."
	done

SECTION "_GotOffBikeText", ROMX
_GotOffBikeText::
	text "<PLAYER> got off"
	wrap "the "
	text_ram wStringBuffer2
	text "."
	done

SECTION "_AskCutText", ROMX
_AskCutText::
	text "This tree can be Cut!"

	para "Want to use Cut?"
	done

SECTION "_CanCutText", ROMX
_CanCutText::
	text "This tree can be Cut!"
	done

SECTION "_FoundItemText", ROMX
_FoundItemText::
	text "<PLAYER> found"
	line ""
	text_ram wStringBuffer3
	text "!"
	done

SECTION "_GotTheItemText", ROMX
_GotTheItemText:
	text "<PLAYER> got"
	line "the "
	text_ram wStringBuffer4
	text "."
	done

SECTION "_ReceivedTheBadgeText", ROMX
_ReceivedTheBadgeText:
	text "<PLAYER> received"
	line "the "
	text_ram wStringBuffer4
	text " Badge."
	done

SECTION "WhiteoutText", ROMX
WhiteoutText::
	text "<PLAYER> is out of"
	wrap "useable #mon!"

	para "<PLAYER> blacked"
	wrap "out!"
	done

SECTION "WhiteoutToWildText", ROMX
WhiteoutToWildText::
	text "<PLAYER> is out of"
	wrap "useable #mon!"

	para "<PLAYER> panicked"
	wrap "and dropped"
	wrap "¥"
	text_decimal hMoneyTemp, 3, 7
	text "…"

	para "………………"
	line "………………"

	para "<PLAYER> blacked"
	wrap "out!"
	done

SECTION "WhiteoutToTrainerText", ROMX
WhiteoutToTrainerText::
	text "<PLAYER> is out of"
	wrap "useable #mon!"

	para "<PLAYER> paid"
	wrap "¥"
	text_decimal hMoneyTemp, 3, 7
	text " to the"
	wrap "winner…"

	para "………………"
	line "………………"

	para "<PLAYER> blacked"
	wrap "out!"
	done

SECTION "ForfeitToTrainerText", ROMX
ForfeitToTrainerText::
	text "<PLAYER> forfeited"
	wrap "the battle…"

	para "<PLAYER> paid"
	wrap "¥"
	text_decimal hMoneyTemp, 3, 7
	text " to the"
	wrap "winner…"

	para "………………"
	line "………………"

	para "<PLAYER> blacked"
	wrap "out!"
	done

SECTION "_PoisonFaintText", ROMX
_PoisonFaintText::
	text_ram wStringBuffer3
	wrap "recovered from"
	wrap "its poisoning!"
	prompt

SECTION "_UseSweetHoneyText", ROMX
_UseSweetHoneyText::
	text "<PLAYER> spread"
if DEF(FAITHFUL)
	wrap "the Honey!"
else
	wrap "the Sweet Honey!"
endc
	done

SECTION "_SweetHoneyNothingText", ROMX
_SweetHoneyNothingText::
	text "Looks like there's nothing here…"
	done

SECTION "_SquirtbottleNothingText", ROMX
_SquirtbottleNothingText::
	text "<PLAYER> sprinkled"
	wrap "water."

	para "But nothing happened…"
	done

SECTION "_UseSacredAshText", ROMX
_UseSacredAshText::
	text "<PLAYER>'s #mon"
	wrap "were all healed!"
	done

SECTION "Text_AnEGGCantHoldAnItem", ROMX
Text_AnEGGCantHoldAnItem::
	text "A Digi-egg can't hold an item."
	prompt

SECTION "_AskThrowAwayText", ROMX
_AskThrowAwayText::
	text "Throw away how many?"
	done

SECTION "_AskQuantityThrowAwayText", ROMX
_AskQuantityThrowAwayText::
	text "Throw away "
	text_decimal wItemQuantityChangeBuffer, 1, 2
	wrap ""
	text_ram wStringBuffer2
	text_plural
	text "?"
	done

SECTION "_ThrewAwayText", ROMX
_ThrewAwayText::
	text "Threw away"
	wrap ""
	text_ram wStringBuffer2
	text_plural
	text "."
	prompt

SECTION "_OakThisIsntTheTimeText", ROMX
_OakThisIsntTheTimeText::
	text "Oak: <PLAYER>!"
	wrap "This isn't the"
	wrap "time to use that!"
	prompt

SECTION "Text_YouDontHaveAPkmn", ROMX
Text_YouDontHaveAPkmn::
	text "You don't have a #mon!"
	prompt

SECTION "_RegisteredItemText", ROMX
_RegisteredItemText::
	text "Registered the"
	wrap ""
	text_ram wStringBuffer2
	text "."
	prompt

SECTION "UnregisteredItemText", ROMX
UnregisteredItemText::
	text "Unregistered the"
	wrap ""
	text_ram wStringBuffer2
	text "."
	prompt

SECTION "_CantRegisterText", ROMX
_CantRegisterText::
	text "You can't register that item."
	prompt

SECTION "_AskItemMoveText", ROMX
_AskItemMoveText::
	text "Where should this be moved to?"
	done

SECTION "Text_AreYouABoyOrAreYouAGirl", ROMX
Text_AreYouABoyOrAreYouAGirl::
	text "Which photo is on your"
	line "Trainer Card?"
	done

SECTION "Text_SoThisIsYou", ROMX
Text_SoThisIsYou::
	text "So this is you?"
	done

SECTION "Text_BattleUser", ROMX
Text_BattleUser::
	text "<USER>@"
	text_end

SECTION "_BattleTookSunlightText", ROMX
_BattleTookSunlightText::
	wrap "took in sunlight!"
	prompt

SECTION "_BattleFlewText", ROMX
_BattleFlewText::
	wrap "flew up high!"
	prompt

SECTION "_BattleDugText", ROMX
_BattleDugText::
	wrap "dug a hole!"
	prompt

SECTION "Text_BreedHuh", ROMX
Text_BreedHuh::
	text "Huh?"
	para "@"
	text_end

SECTION "_BreedEggHatchText", ROMX
_BreedEggHatchText::
	text_ram wStringBuffer1
	text " came"
	wrap "out of its"
	wrap "Digi-egg!"
	text_sound SFX_CAUGHT_MON
	text_promptbutton
	text_end

SECTION "_BreedAskNicknameText", ROMX
_BreedAskNicknameText::
	text "Give a nickname to"
	wrap ""
	text_ram wStringBuffer1
	text "?"
	done

SECTION "_LeftWithDayCareLadyText", ROMX
_LeftWithDayCareLadyText::
	text "It's "
	text_ram wBreedMon2Nickname
	wrap "that was left with"
	wrap "the Day-Care Lady."
	done

SECTION "_LeftWithDayCareManText", ROMX
_LeftWithDayCareManText::
	text "It's "
	text_ram wBreedMon1Nickname
	wrap "that was left with"
	wrap "the Day-Care Man."
	done

SECTION "_BreedNoInterestText", ROMX
_BreedNoInterestText::
	text "It has no interest"
	wrap "in "
	text_ram wStringBuffer1
	text "."
	prompt

SECTION "_BreedAppearsToCareForText", ROMX
_BreedAppearsToCareForText::
	text "It appears to care"
	wrap "for "
	text_ram wStringBuffer1
	text "."
	prompt

SECTION "_BreedFriendlyText", ROMX
_BreedFriendlyText::
	text "It's friendly with"
	wrap ""
	text_ram wStringBuffer1
	text "."
	prompt

SECTION "_BreedShowsInterestText", ROMX
_BreedShowsInterestText::
	text "It shows interest"
	wrap "in "
	text_ram wStringBuffer1
	text "."
	prompt

SECTION "_EmptyMailboxText", ROMX
_EmptyMailboxText::
	text "There's no Mail here."
	prompt

SECTION "ClearedMailPutAwayText", ROMX
ClearedMailPutAwayText::
	text "The cleared Mail was put away."
	prompt

SECTION "MailPackFullText", ROMX
MailPackFullText::
	text "The Bag is full."
	prompt

SECTION "MailMessageLostText", ROMX
MailMessageLostText::
	text "The Mail's message will be"
	line "lost. OK?"
	done

SECTION "MailAlreadyHoldingItemText", ROMX
MailAlreadyHoldingItemText::
	text "It's already holding an item."
	prompt

SECTION "MailEggText", ROMX
MailEggText::
	text "A Digi-egg can't hold any Mail."
	prompt

SECTION "MailMovedFromBoxText", ROMX
MailMovedFromBoxText::
	text "The Mail was moved from"
	line "the Mailbox."
	prompt

SECTION "_ReceivedGiftMonText", ROMX
_ReceivedGiftMonText::
	text "<PLAYER> received"
	wrap ""
	text_ram wMonOrItemNameBuffer
	text "!"
	done

SECTION "_EggSentToPCText", ROMX
_EggSentToPCText::
	text "The Digi-egg was sent"
	wrap "to "
	text_ram wStringBuffer1
	text "."
	prompt

SECTION "_PCGottaHavePokemonText", ROMX
_PCGottaHavePokemonText::
	text "You gotta have #mon to call!"
	prompt

SECTION "_ContestCaughtMonText", ROMX
_ContestCaughtMonText::
	text "Caught "
	text_ram wStringBuffer1
	text "!"
	prompt

SECTION "_ContestAskSwitchText", ROMX
_ContestAskSwitchText::
	text "Switch #mon?"
	done

SECTION "_ContestAlreadyCaughtText", ROMX
_ContestAlreadyCaughtText::
	text "You already caught"
	wrap "a "
	text_ram wStringBuffer1
	text "."
	prompt

SECTION "ContestJudging_FirstPlaceText", ROMX
ContestJudging_FirstPlaceText::
	text "This Bug-Catching Contest"
	line "winner is"
	text_pause
	text "…"

	para ""
	text_ram wBugContestWinnerName
	text ","
	wrap "who caught a"
	wrap ""
	text_ram wStringBuffer1
	text "!@"
	text_end

SECTION "ContestJudging_FirstPlaceScoreText", ROMX
ContestJudging_FirstPlaceScoreText::
	para "The winning score"
	wrap "was "
	text_decimal wBugContestFirstPlaceScore, 2, 3
	text " points!"
	prompt

SECTION "ContestJudging_SecondPlaceText", ROMX
ContestJudging_SecondPlaceText::
	text "Placing second was"
	wrap ""
	text_ram wBugContestWinnerName
	text ","
	wrap "who caught a"
	wrap ""
	text_ram wStringBuffer1
	text "!@"
	text_end

SECTION "ContestJudging_SecondPlaceScoreText", ROMX
ContestJudging_SecondPlaceScoreText::
	para "The score was"
	wrap ""
	text_decimal wBugContestSecondPlaceScore, 2, 3
	text " points!"
	prompt

SECTION "ContestJudging_ThirdPlaceText", ROMX
ContestJudging_ThirdPlaceText::
	text "Placing third was"
	wrap ""
	text_ram wBugContestWinnerName
	text ","
	wrap "who caught a"
	wrap ""
	text_ram wStringBuffer1
	text "!@"
	text_end

SECTION "ContestJudging_ThirdPlaceScoreText", ROMX
ContestJudging_ThirdPlaceScoreText::
	para "The score was"
	wrap ""
	text_decimal wBugContestThirdPlaceScore, 2, 3
	text " points!"
	prompt

SECTION "_MagikarpGuruMeasureText", ROMX
_MagikarpGuruMeasureText::
	text "Let me measure that Swimmon."

	para "…Hm, it measures"
	wrap ""
	text_ram wStringBuffer1
	text "."
	prompt

SECTION "_KarpGuruRecordText", ROMX
_KarpGuruRecordText::
	text "Current Record"
	para ""
	text_ram wStringBuffer1
	text " caught by"
	wrap ""
	text_ram wMagikarpRecordHoldersName
	text_promptbutton
	text_end

SECTION "_LuckyNumberMatchPartyText", ROMX
_LuckyNumberMatchPartyText::
	text "Congratulations!"

	para "We have a match"
	wrap "with the ID number"
	wrap "of "
	text_ram wStringBuffer2
	text " in"
	wrap "your party."
	prompt

SECTION "_LuckyNumberMatchPCText", ROMX
_LuckyNumberMatchPCText::
	text "Congratulations!"

	para "We have a match"
	wrap "with the ID number"
	wrap "of "
	text_ram wStringBuffer2
	text " in Box"
	wrap "“"
	text_ram wStringBuffer1
	text "”."
	prompt

SECTION "_CaughtAskNicknameText", ROMX
_CaughtAskNicknameText::
	text "Give a nickname to"
	wrap "the "
	text_ram wStringBuffer1
	text " you"
	wrap "received?"
	done

SECTION "_PokecenterPCCantUseText", ROMX
_PokecenterPCCantUseText::
	text "Bzzzzt! You must have a"
	line "#mon to use this!"
	prompt

SECTION "_PlayersPCTurnOnText", ROMX
_PlayersPCTurnOnText::
	text "<PLAYER> turned on"
	wrap "the PC."
	prompt

SECTION "_PlayersPCAskWhatDoText", ROMX
_PlayersPCAskWhatDoText::
	text "What do you want to do?"
	done

SECTION "_PlayersPCHowManyWithdrawText", ROMX
_PlayersPCHowManyWithdrawText::
	text "How many do you want"
	line "to withdraw?"
	done

SECTION "_PlayersPCWithdrewItemsText", ROMX
_PlayersPCWithdrewItemsText::
	text "Withdrew "
	text_decimal wItemQuantityChangeBuffer, 1, 2
	wrap ""
	text_ram wStringBuffer2
	text_plural
	text "."
	prompt

SECTION "_PlayersPCNoRoomWithdrawText", ROMX
_PlayersPCNoRoomWithdrawText::
	text "There's no room for more items."
	prompt

SECTION "_PlayersPCNoItemsText", ROMX
_PlayersPCNoItemsText::
	text "No items here!"
	prompt

SECTION "_PlayersPCCantDepositItemText", ROMX
_PlayersPCCantDepositItemText::
	text "That item can't be deposited."
	prompt

SECTION "_PlayersPCHowManyDepositText", ROMX
_PlayersPCHowManyDepositText::
	text "How many do you want"
	line "to deposit?"
	done

SECTION "_PlayersPCDepositItemsText", ROMX
_PlayersPCDepositItemsText::
	text "Deposited "
	text_decimal wItemQuantityChangeBuffer, 1, 2
	wrap ""
	text_ram wStringBuffer2
	text_plural
	text "."
	prompt

SECTION "_PlayersPCNoRoomDepositText", ROMX
_PlayersPCNoRoomDepositText::
	text "There's no room to store items."
	prompt

SECTION "_PokecenterPCTurnOnText", ROMX
_PokecenterPCTurnOnText::
	text "<PLAYER> turned on"
	wrap "the PC."
	prompt

SECTION "_PokecenterPCWhoseText", ROMX
_PokecenterPCWhoseText::
	text "Access whose PC?"
	done

SECTION "_PokecenterBillsPCText", ROMX
_PokecenterBillsPCText::
	text "Bill's PC accessed."

	para "#mon Storage System opened."
	prompt

SECTION "_PokecenterPlayersPCText", ROMX
_PokecenterPlayersPCText::
	text "Accessed own PC."

	para "Item Storage System opened."
	prompt

SECTION "_PokecenterOaksPCText", ROMX
_PokecenterOaksPCText::
	text "Prof.Oak's PC accessed."

	para "Digivice Rating System opened."
	prompt

SECTION "_PokecenterPCOaksClosedText", ROMX
_PokecenterPCOaksClosedText::
	text "…"
	line "Link closed…"
	done

SECTION "_OakPCText1", ROMX
_OakPCText1::
	text "Want to get your Digivice rated?"
	done

SECTION "_OakPCText2", ROMX
_OakPCText2::
	text "Current Digivice completion"
	line "level:"
	prompt

SECTION "_OakPCText3", ROMX
_OakPCText3::
	text_decimal wTempDexSeen, 2, 3
	text " #mon seen"
	line ""
	text_decimal wTempDexOwn, 2, 3
	text " #mon owned"
	wrap "Prof.Oak's"
	wrap "Rating:"
	done

SECTION "_OakRating01", ROMX
_OakRating01::
	text "Look for #mon in grassy"
	line "areas!"
	done

SECTION "_OakRating02", ROMX
_OakRating02::
	text "Good. I see you understand how"
	line "to use # Balls."
	done

SECTION "_OakRating03", ROMX
_OakRating03::
	text "You're getting good at this."

	para "But you have a long way to go."
	done

SECTION "_OakRating04", ROMX
_OakRating04::
	text "You need to fill up the Digivice."

	para "Catch different kinds of"
	line "#mon!"
	done

SECTION "_OakRating05", ROMX
_OakRating05::
	text "You're trying--I can see that."

	para "Your Digivice is coming together."
	done

SECTION "_OakRating06", ROMX
_OakRating06::
	text "To Digivolve, some #mon"
	line "grow. Others use Digimentals."
	done

SECTION "_OakRating07", ROMX
_OakRating07::
	text "Have you gotten a fishing Rod?"

	para "You can catch #mon"
	line "by fishing."
	done

SECTION "_OakRating08", ROMX
_OakRating08::
	text "Excellent! You seem to like"
	line "collecting things!"
	done

SECTION "_OakRating09", ROMX
_OakRating09::
	text "Some #mon only appear during"
	line "certain times of the day."
	done

SECTION "_OakRating10", ROMX
_OakRating10::
	text "Your Digivice is filling up. Keep"
	line "up the good work!"
	done

SECTION "_OakRating11", ROMX
_OakRating11::
	text "I'm impressed. You're Digivolving"
	line "#mon, not just catching them."
	done

SECTION "_OakRating12", ROMX
_OakRating12::
	text "Have you met Kurt? His custom"
	line "Balls should help."
	done

SECTION "_OakRating13", ROMX
_OakRating13::
	text "Wow. You've found more #mon"

	para "than the last Digivice research"
	line "project."
	done

SECTION "_OakRating14", ROMX
_OakRating14::
	text "Are you trading your #mon?"

	para "It's tough to do this alone!"
	done

SECTION "_OakRating15", ROMX
_OakRating15::
	text "Wow! You've hit 200! Your"
	line "Digivice is looking great!"
	done

SECTION "_OakRating16", ROMX
_OakRating16::
	text "You've found so many #mon!"

	para "You've really helped my studies!"
	done

SECTION "_OakRating17", ROMX
_OakRating17::
	text "Magnificent! You could become a"
	line "#mon professor right now!"
	done

SECTION "_OakRating18", ROMX
_OakRating18::
	text "Your Digivice is amazing! You're"
	line "ready to turn professional!"
	done

SECTION "_OakRating19", ROMX
_OakRating19::
	text "Whoa! A perfect Digivice!"

	para "I've dreamt about this!"
	line "Congratulations!"
	done

SECTION "_OakPCText4", ROMX
_OakPCText4::
	text "The link to Prof. Oak's"
	line "PC closed."
	done

SECTION "_StartMenuContestEndText", ROMX
_StartMenuContestEndText::
	text "Would you like to end the"
	line "Contest?"
	done

SECTION "_ItemsTossOutHowManyText", ROMX
_ItemsTossOutHowManyText::
	text "Toss out how many"
	wrap ""
	text_ram wStringBuffer2
	text_plural
	text "?"
	done

SECTION "_ItemsDiscardedText", ROMX
_ItemsDiscardedText::
	text "Discarded"
	wrap ""
	text_ram wStringBuffer1
	text_plural
	text "."
	prompt

SECTION "_ItemsOakWarningText", ROMX
_ItemsOakWarningText::
	text "Oak: <PLAYER>!"
	wrap "This isn't the"
	wrap "time to use that!"
	done

SECTION "_PokemonSwapItemText", ROMX
_PokemonSwapItemText::
	text "Took "
	text_ram wMonOrItemNameBuffer
	text "'s"
	wrap ""
	text_ram wStringBuffer1
	text " and"
	wrap "made it hold"
	wrap ""
	text_ram wStringBuffer2
	text "."
	prompt

SECTION "_PokemonHoldItemText", ROMX
_PokemonHoldItemText::
	text "Made "
	text_ram wMonOrItemNameBuffer
	wrap "hold "
	text_ram wStringBuffer2
	text "."
	prompt

SECTION "_PokemonRemoveMailText", ROMX
_PokemonRemoveMailText::
	text "Please remove the Mail first."
	prompt

SECTION "_PokemonNotHoldingText", ROMX
_PokemonNotHoldingText::
	text_ram wMonOrItemNameBuffer
	text " isn't"
	wrap "holding anything."
	prompt

SECTION "_ItemStorageFullText", ROMX
_ItemStorageFullText::
	text "Item storage space full."
	prompt

SECTION "_PokemonTookItemText", ROMX
_PokemonTookItemText::
	text "Took "
	text_ram wStringBuffer1
	wrap "from "
	text_ram wMonOrItemNameBuffer
	text "."
	prompt

SECTION "_PokemonAskSwapItemText", ROMX
_PokemonAskSwapItemText::
	text_ram wMonOrItemNameBuffer
	text " is"
	wrap "already holding"
	wrap ""
	text_ram wStringBuffer1
	text "."
	wrap "Switch items?"
	done

SECTION "_ItemCantHeldText", ROMX
_ItemCantHeldText::
	text "That item can't be held."
	prompt

SECTION "_MailLoseMessageText", ROMX
_MailLoseMessageText::
	text "The Mail will lose its message."
	line "OK?"
	done

SECTION "_MailDetachedText", ROMX
_MailDetachedText::
	text "Mail detached from"
	wrap ""
	text_ram wStringBuffer1
	text "."
	prompt

SECTION "_MailNoSpaceText", ROMX
_MailNoSpaceText::
	text "There's no space for removing"
	line "Mail."
	prompt

SECTION "_MailAskSendToPCText", ROMX
_MailAskSendToPCText::
	text "Send the removed Mail to"
	line "your PC?"
	done

SECTION "_MailboxFullText", ROMX
_MailboxFullText::
	text "Your PC's Mailbox is full."
	prompt

SECTION "_MailSentToPCText", ROMX
_MailSentToPCText::
	text "The Mail was sent to your PC."
	prompt

SECTION "_PokemonNotEnoughHPText", ROMX
_PokemonNotEnoughHPText::
	text "Not enough HP!"
	prompt

SECTION "_MayRegisterItemText", ROMX
_MayRegisterItemText::
	text "An item in your Bag may"
	line "be registered"

	para "for use on Select Button."
	done

SECTION "_InitialOptionsText", ROMX
_InitialOptionsText::
	text "Please choose how you want to"
	line "play Polished Crystal."
	prompt

SECTION "_ElmText1", ROMX
_ElmText1::
	text "Hello! Sorry to keep you"
	line "waiting!"

if !DEF(DEBUG)
	para "Welcome to the world of #mon!"

	para "My name is Gennai."

	para "People call me the #mon Prof."
endc
	prompt

SECTION "_ElmText2", ROMX
_ElmText2::
	text "This world is in-"
	line "habited by crea-"
	cont "tures that we call"
	cont "#mon.@"
	text_end

SECTION "_ElmText4", ROMX
_ElmText4::
	text "People and #mon live together"
	line "by supporting each other."

	para "Some people play with #mon,"
	line "some battle with them."
	prompt

SECTION "_ElmText5", ROMX
_ElmText5::
	text "But we don't know everything"
	line "about #mon yet."

	para "There are still many mysteries"
	line "to solve."

	para "That's why I study #mon"
	line "every day."
	prompt

SECTION "_ElmText6", ROMX
_ElmText6::
	text "Please tell me your name."
	prompt

SECTION "_ElmText7", ROMX
_ElmText7::
	text "<PLAYER>, are you"
	wrap "ready?"

if !DEF(DEBUG)
	para "Your very own #mon story is"
	line "about to unfold."

	para "You'll face fun times and"
	line "tough challenges."

	para "A world of dreams and"
	line "adventures with #mon awaits!"

	para "Let's go!"
endc

	para "I'll be seeing you later!"
	done

SECTION "_WarnVBAText", ROMX
_WarnVBAText::
if !DEF(DEBUG)
	text "Warning!"

	para "This Game Boy emulator"
	line "has bugs"

	para "that may crash Polished Crystal."

	para "Please use a more accurate"
	line "emulator,"

	para "such as BGB, mGBA, or Gambatte."
	prompt
else
	text "Emulator test failed."
	prompt
endc

SECTION "_ClockTimeMayBeWrongText", ROMX
_ClockTimeMayBeWrongText::
	text "The clock's time may be wrong."

	para "Please reset the time."
	prompt

SECTION "_ClockSetWithControlPadText", ROMX
_ClockSetWithControlPadText::
	text "Set with the Control Pad."

	para "Confirm: A Button"
	line "Cancel:  B Button"
	done

SECTION "_ClockIsThisOKText", ROMX
_ClockIsThisOKText::
	text "Is this OK?"
	done

SECTION "_ClockHasResetText", ROMX
_ClockHasResetText::
	text "The clock has been reset."
	done

SECTION "_LinkTimeoutText", ROMX
_LinkTimeoutText::
	text "Too much time has elapsed."
	line "Please try again."
	prompt

SECTION "_LinkTradeCantBattleText", ROMX
_LinkTradeCantBattleText::
	text "If you trade that #mon, you"
	line "won't be able to battle."
	prompt

SECTION "_LinkAbnormalMonText", ROMX
_LinkAbnormalMonText::
	text "Your friend's"
	wrap ""
	text_ram wStringBuffer1
	text " appears"
	wrap "to be abnormal!"
	prompt

SECTION "_LinkAskTradeForText", ROMX
_LinkAskTradeForText::
	text "Trade "
	text_ram wBufferTrademonNickname
	wrap "for "
	text_ram wStringBuffer1
	text "?"
	done

SECTION "_WouldYouLikeToSaveTheGameText", ROMX
_WouldYouLikeToSaveTheGameText::
	text "Would you like to save"
	line "the game?"
	done

SECTION "_SavedTheGameText", ROMX
_SavedTheGameText::
	text "<PLAYER> saved"
	wrap "the game."
	done

SECTION "_AnotherSaveFileText", ROMX
_AnotherSaveFileText::
	text "Warning! There is a save file"
	line "from another game."

	para "Is it OK to overwrite the other"
	line "save file?"
	done

SECTION "_SaveFileCorruptedText", ROMX
_SaveFileCorruptedText::
	text "The save file is corrupted!"
	prompt

SECTION "_GainedItemText", ROMX
_GainedItemText::
	text "<PLAYER> gained"
	line ""
	text_ram wStringBuffer4
	text "."
	done

SECTION "_GainedMultipleItemsText", ROMX
_GainedMultipleItemsText::
	text "<PLAYER> gained"
	line ""
	text_decimal wItemQuantityChangeBuffer, 1, 2
	text " "
	text_ram wStringBuffer4
	text "."
	done

SECTION "_PutItemInPocketText", ROMX
_PutItemInPocketText::
	text "<PLAYER> put the"
	wrap ""
	text_ram wStringBuffer1
	text " in"
	wrap "the "
	text_ram wStringBuffer3
	text "."
	prompt

SECTION "_PocketIsFullText", ROMX
_PocketIsFullText::
	text "The "
	text_ram wStringBuffer3
	wrap "is full…"
	prompt

SECTION "_FoundWingsText", ROMX
_FoundWingsText::
	text "<PLAYER> got "
	text_decimal wCurWingQuantity, 1, 2
	line ""
	text_ram wStringBuffer4
	text "."
	done

SECTION "_CongratulationsYourPokemonText", ROMX
_CongratulationsYourPokemonText::
	text "Congratulations!"
	line "Your "
	text_ram wStringBuffer2
	text_end

SECTION "_EvolvedIntoText", ROMX
_EvolvedIntoText::
	para "Digivolved into"
	wrap ""
	text_ram wStringBuffer1
	text "!"
	done

SECTION "_StoppedEvolvingText", ROMX
_StoppedEvolvingText::
	text "Huh? "
	text_ram wStringBuffer2
	wrap "stopped Digivolving!"
	prompt

SECTION "_EvolvingText", ROMX
_EvolvingText::
	text "What? "
	text_ram wStringBuffer2
	wrap "is Digivolving!"
	done

SECTION "_MartHowManyText", ROMX
_MartHowManyText::
	text "How many?"
	done

SECTION "_MartFinalPriceText", ROMX
_MartFinalPriceText::
	text_decimal wItemQuantityChangeBuffer, 1, 2
	text " "
	text_ram wStringBuffer2
	text_plural
	wrap "will be ¥"
	text_decimal hMoneyTemp, 3, 7
	text "."
	done

SECTION "_HerbShopLadyIntroText", ROMX
_HerbShopLadyIntroText::
	text "Hello, dear."

	para "I sell inexpensive herbal"
	line "medicine."

	para "They're good, but a trifle bitter."

	para "Your #mon may not like them."

	para "Hehehehe…"
	done

SECTION "_HerbalLadyFinalPriceText", ROMX
_HerbalLadyFinalPriceText::
	text_decimal wItemQuantityChangeBuffer, 1, 2
	text " "
	text_ram wStringBuffer2
	text_plural
	wrap "will be ¥"
	text_decimal hMoneyTemp, 3, 7
	text "."
	done

SECTION "_HerbalLadyThanksText", ROMX
_HerbalLadyThanksText::
	text "Thank you, dear. Hehehehe…"
	done

SECTION "_HerbalLadyPackFullText", ROMX
_HerbalLadyPackFullText::
	text "Oh? Your Bag is full, dear."
	done

SECTION "_HerbalLadyNoMoneyText", ROMX
_HerbalLadyNoMoneyText::
	text "Hehehe… You don't have"
	line "the money."
	done

SECTION "_HerbalLadyComeAgainText", ROMX
_HerbalLadyComeAgainText::
	text "Come again, dear. Hehehehe…"
	done

SECTION "_BargainShopIntroText", ROMX
_BargainShopIntroText::
	text "Hiya! Care to see some"
	line "bargains?"

	para "I sell rare items that nobody"
	line "else carries--but only"

	para "one of each item."
	done

SECTION "_BargainShopFinalPriceText", ROMX
_BargainShopFinalPriceText::
	text_ram wStringBuffer2
	text " costs"
	wrap "¥"
	text_decimal hMoneyTemp, 3, 7
	text ". Want it?"
	done

SECTION "_BargainShopThanksText", ROMX
_BargainShopThanksText::
	text "Thanks."
	done

SECTION "_BargainShopPackFullText", ROMX
_BargainShopPackFullText::
	text "Uh-oh, your Bag is chock-full."
	done

SECTION "_BargainShopSoldOutText", ROMX
_BargainShopSoldOutText::
	text "You bought that already. I'm all"
	line "sold out of it."
	done

SECTION "_BargainShopNoFundsText", ROMX
_BargainShopNoFundsText::
	text "Uh-oh, you're short on funds."
	done

SECTION "_BargainShopComeAgainText", ROMX
_BargainShopComeAgainText::
	text "Come by again sometime."
	done

SECTION "_PharmacyIntroText", ROMX
_PharmacyIntroText::
	text "What's up? Need some medicine?"
	done

SECTION "_HowManyText", ROMX
_HowManyText::
	text "How many?"
	done

SECTION "_PharmacyFinalPriceText", ROMX
_PharmacyFinalPriceText::
	text_decimal wItemQuantityChangeBuffer, 1, 2
	text " "
	text_ram wStringBuffer2
	text_plural
	wrap "will cost ¥"
	text_decimal hMoneyTemp, 3, 7
	text "."
	done

SECTION "_PharmacyThanksText", ROMX
_PharmacyThanksText::
	text "Thanks much!"
	done

SECTION "_PharmacyPackFullText", ROMX
_PharmacyPackFullText::
	text "You don't have any more space."
	done

SECTION "_PharmacyNoMoneyText", ROMX
_PharmacyNoMoneyText::
	text "Huh? That's not enough money."
	done

SECTION "_PharmacyComeAgainText", ROMX
_PharmacyComeAgainText::
	text "All right."
	line "See you around."
	done

SECTION "_MartSellHowManyText", ROMX
_MartSellHowManyText::
	text "How many?"
	done

SECTION "_MartSellPriceText", ROMX
_MartSellPriceText::
	text "I can pay you"
	wrap "¥"
	text_decimal hMoneyTemp, 3, 7
	text "."

	para "Is that OK?"
	done

SECTION "_MartWelcomeText", ROMX
_MartWelcomeText::
	text "Welcome! How may I help you?"
	done

SECTION "_MartThanksText", ROMX
_MartThanksText::
	text "Here you are. Thank you!"
	done

SECTION "_MartNoMoneyText", ROMX
_MartNoMoneyText::
	text "You don't have enough money."
	done

SECTION "_MartPackFullText", ROMX
_MartPackFullText::
	text "You can't carry any more items."
	done

SECTION "_MartCantBuyText", ROMX
_MartCantBuyText::
	text "Sorry, I can't buy that from you."
	prompt

SECTION "_MartComeAgainText", ROMX
_MartComeAgainText::
	text "Please come again!"
	done

SECTION "_MartAskMoreText", ROMX
_MartAskMoreText::
	text "Can I do anything else for you?"
	done

SECTION "_MartBoughtText", ROMX
_MartBoughtText::
	text "Got ¥"
	text_decimal hMoneyTemp, 3, 7
	text " for"
	wrap ""
	text_ram wStringBuffer2
	text_plural
	text "."
	done

SECTION "_SlotsBetHowManyCoinsText", ROMX
_SlotsBetHowManyCoinsText::
	text "Bet how many coins?"
	done

SECTION "TMMartCostsThisMuchText", ROMX
TMMartCostsThisMuchText::
	text_ram wStringBuffer2
	text " "
	text_ram wStringBuffer1
	wrap "will be ¥"
	text_decimal hMoneyTemp, 3, 7
	text "."
	done

SECTION "BTMartHowMayIHelpYouText", ROMX
BTMartHowMayIHelpYouText::
	text "Welcome to the Exchange"
	line "Service Corner!"

	para "You can trade your BP"
	line "for prizes."
	done

SECTION "BTMartCostsThisMuchText", ROMX
BTMartCostsThisMuchText::
	text_decimal wItemQuantityChangeBuffer, 1, 2
	text " "
	text_ram wStringBuffer1
	text_plural
	wrap "will cost "
	text_decimal hMoneyTemp+1, 2, 4
	text " BP."
	done

SECTION "BTMartInsufficientFundsText", ROMX
BTMartInsufficientFundsText::
	text "I'm sorry, but you don't have"
	line "enough BP."
	done

SECTION "BTMartBagFullText", ROMX
BTMartBagFullText::
	text "I'm sorry, but your Bag is full."
	done

SECTION "BTMartComeAgainText", ROMX
BTMartComeAgainText::
	text "Please come back any time"
	line "you want!"
	done

SECTION "_SlotsStartText", ROMX
_SlotsStartText::
	text "Start!"
	done

SECTION "_SlotsNotEnoughCoinsText", ROMX
_SlotsNotEnoughCoinsText::
	text "Not enough coins."
	prompt

SECTION "_SlotsRanOutOfCoinsText", ROMX
_SlotsRanOutOfCoinsText::
	text "Darn… Ran out of coins…"
	done

SECTION "_SlotsPlayAgainText", ROMX
_SlotsPlayAgainText::
	text "Play again?"
	done

SECTION "_SlotsLinedUpText", ROMX
_SlotsLinedUpText::
	text "lined up!"
	line "Won "
	text_ram wStringBuffer2
	text " coins!"
	done

SECTION "_SlotsDarnText", ROMX
_SlotsDarnText::
	text "Darn!"
	done

SECTION "_PhoneOutOfAreaText", ROMX
_PhoneOutOfAreaText::
	text "The mail wasn't delivered…"
	done

SECTION "_PhoneJustTalkToThemText", ROMX
_PhoneJustTalkToThemText::
	text "No need to write! Just go talk"
	line "to that person!"
	done

SECTION "_PasswordAskResetText", ROMX
_PasswordAskResetText::
	text "Select Continue to set the time."
	prompt

SECTION "_PasswordAskResetClockText", ROMX
_PasswordAskResetClockText::
	text "Reset the clock?"
	done

SECTION "_ClearAllSaveDataText", ROMX
_ClearAllSaveDataText::
	text "Clear all save data?"
	done

SECTION "ResetInitialOptionsText", ROMX
ResetInitialOptionsText::
	text "Reset the initial game options?"
	done

SECTION "_LearnedMoveText", ROMX
_LearnedMoveText::
	text_ram wMonOrItemNameBuffer
	text " learned"
	wrap ""
	text_ram wStringBuffer2
	text "!"
	text_sound SFX_DEX_FANFARE_50_79
	text_promptbutton
	text_end

SECTION "_MoveAskForgetText", ROMX
_MoveAskForgetText::
	text "Which move should"
	next "be forgotten?"

	para ""
	done

SECTION "_StopLearningMoveText", ROMX
_StopLearningMoveText::
	text "Stop learning"
	wrap ""
	text_ram wStringBuffer2
	text "?"
	done

SECTION "_DidNotLearnMoveText", ROMX
_DidNotLearnMoveText::
	text_ram wMonOrItemNameBuffer
	wrap "did not learn"
	wrap ""
	text_ram wStringBuffer2
	text "."
	prompt

SECTION "_AskForgetMoveText", ROMX
_AskForgetMoveText::
	text_ram wMonOrItemNameBuffer
	wrap "wants to learn"
	wrap ""
	text_ram wStringBuffer2
	text "!"

	para "Should it forget"
	wrap "an old move for"
	wrap ""
	text_ram wStringBuffer2
	text "?"
	done

SECTION "Text_MoveForgetCount", ROMX
Text_MoveForgetCount::
	text "1, 2 and…"
	text_pause
	text_end

SECTION "_MoveForgotText", ROMX
_MoveForgotText::
	text " Poof!"
	text_pause

	para ""
	text_ram wMonOrItemNameBuffer
	text " forgot"
	wrap ""
	text_ram wStringBuffer1
	text "."

	para "And…"
	prompt

SECTION "_MoveCantForgetHMText", ROMX
_MoveCantForgetHMText::
	text "HM moves can't be forgotten"
	line "now."
	prompt

SECTION "_CardFlipPlayWithThreeCoinsText", ROMX
_CardFlipPlayWithThreeCoinsText::
	text "Play with three coins?"
	done

SECTION "_CardFlipNotEnoughCoinsText", ROMX
_CardFlipNotEnoughCoinsText::
	text "Not enough coins…"
	prompt

SECTION "_CardFlipChooseACardText", ROMX
_CardFlipChooseACardText::
	text "Choose a card."
	done

SECTION "_CardFlipPlaceYourBetText", ROMX
_CardFlipPlaceYourBetText::
	text "Place your bet."
	done

SECTION "_CardFlipPlayAgainText", ROMX
_CardFlipPlayAgainText::
	text "Want to play again?"
	done

SECTION "_CardFlipShuffledText", ROMX
_CardFlipShuffledText::
	text "The cards have been shuffled."
	prompt

SECTION "_CardFlipYeahText", ROMX
_CardFlipYeahText::
	text "Yeah!"
	done

SECTION "_CardFlipDarnText", ROMX
_CardFlipDarnText::
	text "Darn…"
	done

SECTION "_GearSendingMailText", ROMX
_GearSendingMailText::
	text "Sending the mail……"
	done

SECTION "_GearReplyText", ROMX
_GearReplyText::
	text "You've got a reply!"
	done

SECTION "_GearOutOfServiceText", ROMX
_GearOutOfServiceText::
	text "There's no signal here, so the"
	line "mail can't be sent."
	prompt

SECTION "_PokegearAskWhoWriteText", ROMX
_PokegearAskWhoWriteText::
	text "Read or write to whom?"
	done

SECTION "_PokegearAskDeleteText", ROMX
_PokegearAskDeleteText::
	text "Delete this mail address?"
	done

SECTION "_BuenaAskWhichPrizeText", ROMX
_BuenaAskWhichPrizeText::
	text "You can cash in your saved"
	line "points"

	para "for a lovely prize of your"
	line "choice!"

	para "Which prize would you like?"
	done

SECTION "_BuenaIsThatRightText", ROMX
_BuenaIsThatRightText::
	text_ram wStringBuffer1
	text "?"
	wrap "Is that right?"
	done

SECTION "_BuenaHereYouGoText", ROMX
_BuenaHereYouGoText::
	text "Here you go!"
	done

SECTION "_BuenaNotEnoughPointsText", ROMX
_BuenaNotEnoughPointsText::
	text "You don't have enough points."
	done

SECTION "_BuenaNoRoomText", ROMX
_BuenaNoRoomText::
	text "You have no room for it."
	done

SECTION "_BuenaComeAgainText", ROMX
_BuenaComeAgainText::
	text "Oh. Please come back again!"
	done

SECTION "_BallBrokeFreeText", ROMX
_BallBrokeFreeText::
	text "Oh no! The #mon broke free!"
	prompt

SECTION "_BallAppearedCaughtText", ROMX
_BallAppearedCaughtText::
	text "Aww! It appeared to be caught!"
	prompt

SECTION "_BallAlmostHadItText", ROMX
_BallAlmostHadItText::
	text "Aargh! Almost had it!"
	prompt

SECTION "_BallSoCloseText", ROMX
_BallSoCloseText::
	text "Shoot! It was so close too!"
	prompt

SECTION "Text_BallCaught", ROMX
Text_BallCaught::
	text "Gotcha! "
	text_ram wEnemyMonNickname
	wrap "was caught!"
	text_sound SFX_CAUGHT_MON
	text_end

SECTION "Text_Waitbutton_2", ROMX
Text_Waitbutton_2::
	text_promptbutton
	text_end

SECTION "_CurBoxFullText", ROMX
_CurBoxFullText::
	text_ram wStringBuffer1
	text " is full."
	prompt

SECTION "_MonSentToPCText", ROMX
_MonSentToPCText::
	text_ram wMonOrItemNameBuffer
	text " was"
	wrap "sent to "
	text_ram wStringBuffer1
	text "."
	prompt

SECTION "_NewDexDataText", ROMX
_NewDexDataText::
	text_ram wEnemyMonNickname
	text "'s data"
	wrap "was newly added to"
	wrap "the Digivice."
	text_sound SFX_SLOT_MACHINE_START
	text_promptbutton
	text_end

SECTION "_AskGiveNicknameText", ROMX
_AskGiveNicknameText::
	text "Give a nickname to"
	wrap ""
	text_ram wStringBuffer1
	text "?"
	done

SECTION "_ItemHappinessRoseButStatFellText", ROMX
_ItemHappinessRoseButStatFellText::
	text_ram wStringBuffer1
	text " became"
	wrap "more friendly."
	para ""
	text_ram wStringBuffer1
	text "'s base"
	wrap ""
	text_ram wStringBuffer2
	text " fell!"
	prompt

SECTION "_ItemStatRoseText", ROMX
_ItemStatRoseText::
	text_ram wStringBuffer1
	text "'s"
	wrap ""
	text_ram wStringBuffer2
	text " rose."
	prompt

SECTION "_ItemCantUseOnMonText", ROMX
_ItemCantUseOnMonText::
	text "That can't be used on this"
	line "#mon."
	prompt

SECTION "Text_RepelUsedEarlierIsStillInEffect", ROMX
Text_RepelUsedEarlierIsStillInEffect::
	text "The Repel used earlier is still"
	line "in effect."
	prompt

SECTION "_BlueCardBalanceText", ROMX
_BlueCardBalanceText::
	text "You now have"
	wrap ""
	text_decimal wBlueCardBalance, 1, 2
	text " points."
	done

SECTION "_CoinCaseCountText", ROMX
_CoinCaseCountText::
	text "Coins:"
	wrap ""
	text_decimal wCoins, 2, 5
	text_end

SECTION "Text_RaiseThePPOfWhichMove", ROMX
Text_RaiseThePPOfWhichMove::
	text "Raise the PP of which move?"
	done

SECTION "Text_RestoreThePPOfWhichMove", ROMX
Text_RestoreThePPOfWhichMove::
	text "Restore the PP of which move?"
	done

SECTION "Text_PPIsMaxedOut", ROMX
Text_PPIsMaxedOut::
	text_ram wStringBuffer2
	text "'s PP"
	wrap "is maxed out."
	prompt

SECTION "Text_PPsIncreased", ROMX
Text_PPsIncreased::
	text_ram wStringBuffer2
	text "'s PP"
	wrap "increased."
	prompt

SECTION "Text_PPsMaximized", ROMX
Text_PPsMaximized::
	text_ram wStringBuffer2
	text "'s PP"
	wrap "maximized."
	prompt

SECTION "_PPRestoredText", ROMX
_PPRestoredText::
	text "PP was restored."
	prompt

SECTION "_ItemLooksBitterText", ROMX
_ItemLooksBitterText::
	text "It looks bitter…"
	prompt

SECTION "_ItemCantUseOnEggText", ROMX
_ItemCantUseOnEggText::
	text "That can't be used on a"
	line "Digi-egg."
	prompt

SECTION "_ItemOakWarningText", ROMX
_ItemOakWarningText::
	text "Oak: <PLAYER>!"
	wrap "This isn't the"
	wrap "time to use that!"
	prompt

SECTION "_ItemWontHaveEffectText", ROMX
_ItemWontHaveEffectText::
	text "It won't have any effect."
	prompt

SECTION "_BallBlockedText", ROMX
_BallBlockedText::
	text "The trainer blocked the Ball!"
	prompt

SECTION "_BallDontBeAThiefText", ROMX
_BallDontBeAThiefText::
	text "Don't be a thief!"
	prompt

SECTION "_BallStorageFullText", ROMX
_BallStorageFullText::
	text "The storage system is full."
	line "That can't be used now."
	prompt

SECTION "_BallDatabaseFullText", ROMX
_BallDatabaseFullText::
	text "The PC database is overtaxed."
	line "Please save the game."
	prompt

SECTION "Text_MonIsHiddenFromBall", ROMX
Text_MonIsHiddenFromBall::
	text "The #mon can't be seen!"
	prompt

SECTION "Text_MonCantBeCaught", ROMX
Text_MonCantBeCaught::
	text "The #mon can't be caught!"
	prompt

SECTION "_ItemUsedText", ROMX
_ItemUsedText::
	text "<PLAYER> used the"
	wrap ""
	text_ram wStringBuffer2
	text "."
	done

SECTION "_KnowsMoveText", ROMX
_KnowsMoveText::
	text_ram wStringBuffer1
	text " knows"
	wrap ""
	text_ram wStringBuffer2
	text "."
	prompt

SECTION "_MoveKnowsOneText", ROMX
_MoveKnowsOneText::
	text "That #mon knows only"
	line "one move."
	done

SECTION "_AskDeleteMoveText", ROMX
_AskDeleteMoveText::
	text "Oh, make it forget"
	wrap ""
	text_ram wStringBuffer1
	text "?"
	done

SECTION "_DeleterForgotMoveText", ROMX
_DeleterForgotMoveText::
	text "Done! Your #mon forgot"
	line "the move."
	done

SECTION "_DeleterEggText", ROMX
_DeleterEggText::
	text "A Digi-egg doesn't know any"
	line "moves!"
	done

SECTION "_DeleterNoComeAgainText", ROMX
_DeleterNoComeAgainText::
	text "No? Come visit me again."
	done

SECTION "_DeleterAskWhichMoveText", ROMX
_DeleterAskWhichMoveText::
	text "Which move should it forget,"
	line "then?"
	prompt

SECTION "_DeleterIntroText", ROMX
_DeleterIntroText::
	text "Um… Oh, yes, I'm the Move"
	line "Deleter."

	para "I can make #mon forget"
	line "moves."

	para "Shall I make a #mon forget?"
	done

SECTION "_DeleterAskWhichMonText", ROMX
_DeleterAskWhichMonText::
	text "Which #mon?"
	prompt

SECTION "Text_DSTIsThatOK", ROMX
Text_DSTIsThatOK::
	text " DST,"
	line "is that OK?"
	done

SECTION "_TimeAskOkayText", ROMX
_TimeAskOkayText::
	text ","
	line "is that OK?"
	done

SECTION "_TimesetAskDSTText", ROMX
_TimesetAskDSTText::
	text "Do you want to switch to"
	line "Daylight Saving Time?"
	done

SECTION "_TimesetDSTText", ROMX
_TimesetDSTText::
	text "I set the clock forward by"
	line "one hour."
	prompt

SECTION "_TimesetAskNotDSTText", ROMX
_TimesetAskNotDSTText::
	text "Is Daylight Saving Time over?"
	done

SECTION "_TimesetNotDSTText", ROMX
_TimesetNotDSTText::
	text "I put the clock back one hour."
	prompt

SECTION "_TimesetAskAdjustDSTText", ROMX
_TimesetAskAdjustDSTText::
	text "Do you want to adjust your"
	line "clock for Daylight Saving Time?"
	done

SECTION "_MomLostGearBookletText", ROMX
_MomLostGearBookletText::
	text "I lost the D-Terminal manual."

	para "Come back again in a while."
	prompt

SECTION "WonderTradeQuestionText", ROMX
WonderTradeQuestionText::
	text "Would you like to trade?"
	done

SECTION "WonderTradePromptText", ROMX
WonderTradePromptText::
	text "Which #mon do you want"
	line "to trade?"
	prompt

SECTION "WonderTradeCantTradeSpikyEaredPichuText", ROMX
WonderTradeCantTradeSpikyEaredPichuText::
	text "This Koromon appears to have"
	line "traveled through time."

	para "It would be risky to transfer it,"

	para "so it's best for Koromon to stay"
	line "where it is."
	prompt

;SECTION "WonderTradeCantTradeEggText", ROMX
;WonderTradeCantTradeEggText::
;	text "Sorry. We can't"
;	line "accept an Egg."
;	prompt

;SECTION "WonderTradeCantAcceptAbnormalMonText", ROMX
;WonderTradeCantAcceptAbnormalMonText::
;	text "Sorry, but your"
;	line "#mon appears to"
;
;	para "be abnormal. We"
;	line "can't accept it."
;	prompt

SECTION "WonderTradeConfirmText", ROMX
WonderTradeConfirmText::
	text "Offer to trade"
	wrap ""
	text_ram wStringBuffer1
	text "?"
	done

SECTION "WonderTradeSetupText", ROMX
WonderTradeSetupText::
	text "Searching for a trade partner…"
	prompt

SECTION "WonderTradeReadyText", ROMX
WonderTradeReadyText::
	text "A trade partner has been found."
	prompt

SECTION "SilphMartIntroText", ROMX
SilphMartIntroText::
	text "Employees like me have access"
	line "to company swag!"

	para "Want to buy some?"
	done

SECTION "SilphMartComeAgainText", ROMX
SilphMartComeAgainText::
	text "Come again! I could use the"
	line "side income."
	done

SECTION "AdventurerMartIntroText", ROMX
AdventurerMartIntroText::
	text "I picked up some rare"
	line "items abroad!"
	done

SECTION "AdventurerMartComeAgainText", ROMX
AdventurerMartComeAgainText::
	text "Come by again!"
	done

SECTION "InformalMartIntroText", ROMX
InformalMartIntroText::
	text "What's up? Need some supplies?"
	done

SECTION "BazaarMartIntroText", ROMX
BazaarMartIntroText::
	text "Come take a look at my wares!"
	done

SECTION "AlreadyHaveTMText", ROMX
AlreadyHaveTMText::
	text "You already have that TM."
	done

SECTION "MartPremierBallText", ROMX
MartPremierBallText::
	text "You also get a Premier Ball as"
	line "an added bonus."
	text_sound SFX_TRANSACTION
	done

SECTION "ItemCantBeSelectedText", ROMX
ItemCantBeSelectedText::
	text "That item can't be selected."
	prompt

SECTION "AlreadyInThatBallTextData", ROMX
AlreadyInThatBallTextData::
	text "Your #mon is in that"
	line "Ball already."
	prompt

SECTION "CantChangeTradedMonBallTextData", ROMX
CantChangeTradedMonBallTextData::
	text "You can't change the Ball a"
	line "traded #mon is in."
	prompt

SECTION "_DNADigivolveText", ROMX
_DNADigivolveText::
	text_ram wStringBuffer2
	text " will be"
	wrap "used up for good."

	para "DNA Digivolve into"
	wrap ""
	text_ram wStringBuffer1
	text "?"
	done

SECTION "_DNADigivolveSeveralText", ROMX
_DNADigivolveSeveralText::
	text "The other three will be used up"
	line "for good."

	para "DNA Digivolve into"
	wrap ""
	text_ram wStringBuffer1
	text "?"
	done

SECTION "_DNADigivolvingText", ROMX
_DNADigivolvingText::
	text "What? "
	text_ram wStringBuffer2
	text " and"
	wrap ""
	text_ram wStringBuffer1
	text " are"
	wrap "DNA Digivolving!"
	done

SECTION "_DNADigivolvingSeveralText", ROMX
_DNADigivolvingSeveralText::
	text "What? "
	text_ram wStringBuffer2
	text " and"
	wrap "the others are"
	wrap "DNA Digivolving!"
	done

SECTION "_CongratulationsDNAPartnerText", ROMX
_CongratulationsDNAPartnerText::
	text "Congratulations!"
	line "Your "
	text_ram wStringBuffer2
	text " and"
	wrap ""
	text_ram wStringBuffer1
	text_end

SECTION "_CongratulationsDNASeveralText", ROMX
_CongratulationsDNASeveralText::
	text "Congratulations!"
	line "Your "
	text_ram wStringBuffer2
	text " and"
	wrap "the others"
	text_end

SECTION "_DNADigivolvedIntoText", ROMX
_DNADigivolvedIntoText::
	para "DNA Digivolved into"
	wrap ""
	text_ram wStringBuffer1
	text "!"
	done

SECTION "_StoppedDNADigivolvingText", ROMX
_StoppedDNADigivolvingText::
	text "Huh? "
	text_ram wStringBuffer2
	text " and"
	wrap ""
	text_ram wStringBuffer1
	wrap "stopped"
	wrap "DNA Digivolving!"
	prompt

SECTION "_StoppedDNADigivolvingSeveralText", ROMX
_StoppedDNADigivolvingSeveralText::
	text "Huh? "
	text_ram wStringBuffer2
	text " and"
	wrap "the others stopped"
	wrap "DNA Digivolving!"
	prompt

SECTION "_DNARemoveMailText", ROMX
_DNARemoveMailText::
	text "Take the Mail from"
	wrap ""
	text_ram wStringBuffer2
	text " first."
	prompt
