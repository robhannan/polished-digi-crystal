ElmsLab_MapScriptHeader:
	def_scene_scripts
	scene_script ElmsLabMeetElmScene, SCENE_ELMSLAB_MEET_ELM
	scene_script DoNothingScript, SCENE_ELMSLAB_CANT_LEAVE
	scene_script DoNothingScript, SCENE_ELMSLAB_NOOP
	scene_script DoNothingScript, SCENE_ELMSLAB_MEET_OFFICER
	scene_script DoNothingScript, SCENE_ELMSLAB_UNUSED
	scene_script DoNothingScript, SCENE_ELMSLAB_AIDE_GIVES_POTION
	scene_script DoNothingScript, SCENE_ELMSLAB_LYRA_BATTLE
	scene_script ElmsLabAideGivesPokeBallsScene, SCENE_ELMSLAB_AIDE_GIVES_POKE_BALLS

	def_callbacks
	callback MAPCALLBACK_OBJECTS, ElmsLabCallback_MoveElm

	def_warp_events
	warp_event  4, 11, NEW_BARK_TOWN, 1
	warp_event  5, 11, NEW_BARK_TOWN, 1

	def_coord_events
	coord_event  4,  6, SCENE_ELMSLAB_CANT_LEAVE, LabTryToLeaveScript
	coord_event  5,  6, SCENE_ELMSLAB_CANT_LEAVE, LabTryToLeaveScript
	coord_event  4,  5, SCENE_ELMSLAB_MEET_OFFICER, MeetCopScript
	coord_event  5,  5, SCENE_ELMSLAB_MEET_OFFICER, MeetCopScript2
	coord_event  4,  8, SCENE_ELMSLAB_AIDE_GIVES_POTION, AideScript_WalkPotions1
	coord_event  5,  8, SCENE_ELMSLAB_AIDE_GIVES_POTION, AideScript_WalkPotions2
	coord_event  4,  6, SCENE_ELMSLAB_LYRA_BATTLE, LyraBattleScript

	def_bg_events
	bg_event  2,  1, BGEVENT_READ, ElmsLabHealingMachine
	bg_event  6,  1, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  7,  1, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  8,  1, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  9,  1, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  0,  7, BGEVENT_JUMPTEXT, ElmsLabTravelTip1Text
	bg_event  1,  7, BGEVENT_JUMPTEXT, ElmsLabTravelTip2Text
	bg_event  2,  7, BGEVENT_JUMPTEXT, ElmsLabTravelTip3Text
	bg_event  3,  7, BGEVENT_JUMPTEXT, ElmsLabTravelTip4Text
	bg_event  6,  7, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  7,  7, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  8,  7, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  9,  7, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  9,  3, BGEVENT_JUMPTEXT, ElmsLabTrashcanText
	bg_event  5,  0, BGEVENT_READ, ElmsLabWindow
	bg_event  3,  5, BGEVENT_DOWN, ElmsLabPC

	def_object_events
	object_event  5,  2, SPRITE_ELM, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ProfElmScript, -1
	object_event  2,  9, SPRITE_SCIENTIST, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, ElmsAideScript, EVENT_ELMS_AIDE_IN_LAB
	object_event  6,  3, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_ENV_RED, OBJECTTYPE_SCRIPT, 0, KoromonPokeBallScript, EVENT_KOROMON_POKEBALL_IN_ELMS_LAB
	object_event  7,  3, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_ENV_BLUE, OBJECTTYPE_SCRIPT, 0, BukamonPokeBallScript, EVENT_BUKAMON_POKEBALL_IN_ELMS_LAB
	object_event  8,  3, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_ENV_GREEN, OBJECTTYPE_SCRIPT, 0, TanemonPokeBallScript, EVENT_TANEMON_POKEBALL_IN_ELMS_LAB
	object_event  5,  3, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CopScript, EVENT_COP_IN_ELMS_LAB
	object_event  5, 11, SPRITE_LYRA, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ElmsLabLyraScript, EVENT_LYRA_IN_ELMS_LAB

	object_const_def
	const ELMSLAB_ELM
	const ELMSLAB_ELMS_AIDE
	const ELMSLAB_POKE_BALL1
	const ELMSLAB_POKE_BALL2
	const ELMSLAB_POKE_BALL3
	const ELMSLAB_OFFICER
	const ELMSLAB_LYRA

ElmsLabCallback_MoveElm:
	checkscene
	iftruefwd .Skip
	moveobject ELMSLAB_ELM, 3, 4
.Skip:
	endcallback

ElmsLabMeetElmScene:
	sdefer .Script
	end

.Script:
	follow PLAYER, ELMSLAB_LYRA
	applymovement PLAYER, ElmsLab_WalkUpToElmMovement
	stopfollow
	showemote EMOTE_SHOCK, ELMSLAB_ELM, 15
	turnobject ELMSLAB_ELM, RIGHT
	opentext
	writetext ElmText_Intro
.Loop:
	yesorno
	iftruefwd ElmsLab_ElmGetsEmail
	writetext ElmText_Refused
	sjump .Loop

ElmsLab_ElmGetsEmail:
if !DEF(DEBUG)
	writetext ElmText_Accepted
	promptbutton
	writetext ElmText_ResearchAmbitions
	waitbutton
	closetext
	playsound SFX_GLASS_TING
	pause 30
	showemote EMOTE_SHOCK, ELMSLAB_ELM, 10
	turnobject ELMSLAB_ELM, DOWN
	showtext ElmText_GotAnEmail
	opentext
	turnobject ELMSLAB_ELM, RIGHT
	writetext ElmText_MissionFromMrPokemon
	waitbutton
endc
	closetext
	applyonemovement ELMSLAB_ELM, step_up
	turnobject PLAYER, UP
	applymovement ELMSLAB_ELM, ElmsLab_ElmToDefaultPositionMovement
	turnobject PLAYER, RIGHT
	showtext ElmText_ChooseAPokemon
	setscene SCENE_ELMSLAB_CANT_LEAVE
	end

ElmsLabAideGivesPokeBallsScene:
	sdefer .Script
	end

.Script:
	turnobject ELMSLAB_ELMS_AIDE, DOWN
	showemote EMOTE_SHOCK, ELMSLAB_ELMS_AIDE, 15
	applymovement ELMSLAB_ELMS_AIDE, AideWalksDownMovement
	showtext AideText_ThiefReturnedMon
	applymovement ELMSLAB_ELMS_AIDE, AideWalksBackMovement
	turnobject ELMSLAB_ELMS_AIDE, DOWN
	setscene SCENE_ELMSLAB_NOOP
	end

ProfElmScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_SS_TICKET_FROM_ELM
	iftruefwd .CheckMasterBall
	checkevent EVENT_BEAT_ELITE_FOUR
	iftrue ElmGiveTicketScript
.CheckMasterBall:
	checkevent EVENT_GOT_MASTER_BALL_FROM_ELM
	iftruefwd .CheckOddSouvenir
	checkflag ENGINE_RISINGBADGE
	iftrue ElmGiveMasterBallScript
.CheckOddSouvenir:
	checkevent EVENT_GOT_ODD_SOUVENIR_FROM_ELM
	iftrue ElmCheckBattleScript
	checkevent EVENT_SHOWED_DEMIVEEMON_TO_ELM
	iftrue ElmGiveOddSouvenirScript
	checkevent EVENT_ELM_WANTS_TO_BATTLE
	iftrue ElmAskBattleScript
	checkevent EVENT_TOLD_ELM_ABOUT_DEMIVEEMON_OVER_THE_PHONE
	iffalsefwd ElmCheckDemiveemonEgg
	; fallthrough

ElmEggHatchedScript:
	setmonval DEMIVEEMON
	special Special_FindThatSpeciesYourTrainerID
	iftrue ShowElmDemiveemonScript
	setmonval VEEMON
	special Special_FindThatSpeciesYourTrainerID
	iftrue ShowElmDemiveemonScript
	setmonval VEEDRAMON
	special Special_FindThatSpeciesYourTrainerID
	iftrue ShowElmDemiveemonScript
	setmonval EXVEEMON
	special Special_FindThatSpeciesYourTrainerID
	iftrue ShowElmDemiveemonScript
	setmonval FLAMEDRMON
	special Special_FindThatSpeciesYourTrainerID
	iftrue ShowElmDemiveemonScript
	setmonval RAIDRAMON
	special Special_FindThatSpeciesYourTrainerID
	iftrue ShowElmDemiveemonScript
	setmonval TOGEKISS
	special Special_FindThatSpeciesYourTrainerID
	iftrue ShowElmDemiveemonScript
	checkevent EVENT_TOLD_ELM_ABOUT_DEMIVEEMON_OVER_THE_PHONE
	iffalsefwd ElmCheckGotEggAgain
	jumpthisopenedtext

	text "<PLAYER>? I thought the"
	line "Digi-egg hatched."

	para "Where is the #mon?"
	done

ElmCheckDemiveemonEgg:
	checkevent EVENT_GOT_DEMIVEEMON_EGG_FROM_ELMS_AIDE
	iffalsefwd ElmCheckGotEggAgain
	checkevent EVENT_DEMIVEEMON_HATCHED
	iftrue ElmEggHatchedScript
ElmCheckGotEggAgain:
	checkevent EVENT_GOT_DEMIVEEMON_EGG_FROM_ELMS_AIDE ; why are we checking it again?
	iftrue_jumpopenedtext ElmWaitingEggHatchText
	checkflag ENGINE_ZEPHYRBADGE
	iftrue_jumpopenedtext ElmAideHasEggText
	checkevent EVENT_GAVE_MYSTERY_EGG_TO_ELM
	iftrue_jumpopenedtext ElmStudyingEggText
	checkevent EVENT_GOT_MYSTERY_EGG_FROM_MR_POKEMON
	iftrue ElmAfterTheftScript
	checkevent EVENT_GOT_A_POKEMON_FROM_ELM
	iftrue_jumpopenedtext ElmDescribesMrPokemonText
	jumpthisopenedtext

	text "If a wild #mon appears, let"
	line "your #mon battle it!"
	done

LabTryToLeaveScript:
	turnobject ELMSLAB_ELM, DOWN
	showtext LabWhereGoingText
	applyonemovement PLAYER, step_up
	end

KoromonPokeBallScript:
	checkevent EVENT_GOT_A_POKEMON_FROM_ELM
	iftrue_jumptext ElmPokeBallText
	turnobject ELMSLAB_ELM, DOWN
	reanchormap
	pokepic KOROMON
	cry KOROMON
	waitbutton
	closepokepic
	opentext
	writetext TakeKoromonText
	yesorno
	iffalse_jumpopenedtext DidntChooseStarterText
	disappear ELMSLAB_POKE_BALL1
	setevent EVENT_GOT_KOROMON_FROM_ELM
	writetext ChoseStarterText
	promptbutton
	waitsfx
	givepoke KOROMON, PLAIN_FORM, 5, ORAN_BERRY
	writetext LyraChoosesStarterText
	waitbutton
	closetext
	applymovement ELMSLAB_LYRA, LyraPicksTanemonMovement
	pause 15
	disappear ELMSLAB_POKE_BALL3
	opentext
	getmonname TANEMON, STRING_BUFFER_3
	writetext LyraReceivedStarterText
	playsound SFX_CAUGHT_MON
	waitsfx
	promptbutton
	writetext LyraNicknamedTanemonText
	waitbutton
	closetext
	applymovement ELMSLAB_LYRA, LyraAfterTanemonMovement
	readvar VAR_FACING
	ifequalfwd RIGHT, ElmDirectionsScript
	applymovement PLAYER, AfterKoromonMovement
	sjumpfwd ElmDirectionsScript

BukamonPokeBallScript:
	checkevent EVENT_GOT_A_POKEMON_FROM_ELM
	iftrue_jumptext ElmPokeBallText
	turnobject ELMSLAB_ELM, DOWN
	reanchormap
	pokepic BUKAMON
	cry BUKAMON
	waitbutton
	closepokepic
	opentext
	writetext TakeBukamonText
	yesorno
	iffalse_jumpopenedtext DidntChooseStarterText
	disappear ELMSLAB_POKE_BALL2
	setevent EVENT_GOT_BUKAMON_FROM_ELM
	writetext ChoseStarterText
	promptbutton
	waitsfx
	givepoke BUKAMON, PLAIN_FORM, 5, ORAN_BERRY
	writetext LyraChoosesStarterText
	waitbutton
	closetext
	applymovement ELMSLAB_LYRA, LyraPicksKoromonMovement
	pause 15
	disappear ELMSLAB_POKE_BALL1
	opentext
	getmonname KOROMON, STRING_BUFFER_3
	writetext LyraReceivedStarterText
	playsound SFX_CAUGHT_MON
	waitsfx
	promptbutton
	writetext LyraNicknamedKoromonText
	waitbutton
	closetext
	applymovement ELMSLAB_LYRA, LyraAfterKoromonMovement
	applymovement PLAYER, AfterBukamonMovement
	sjumpfwd ElmDirectionsScript

TanemonPokeBallScript:
	checkevent EVENT_GOT_A_POKEMON_FROM_ELM
	iftrue_jumptext ElmPokeBallText
	turnobject ELMSLAB_ELM, DOWN
	reanchormap
	pokepic TANEMON
	cry TANEMON
	waitbutton
	closepokepic
	opentext
	writetext TakeTanemonText
	yesorno
	iffalse_jumpopenedtext DidntChooseStarterText
	disappear ELMSLAB_POKE_BALL3
	setevent EVENT_GOT_TANEMON_FROM_ELM
	writetext ChoseStarterText
	promptbutton
	waitsfx
	givepoke TANEMON, PLAIN_FORM, 5, ORAN_BERRY
	writetext LyraChoosesStarterText
	waitbutton
	closetext
	applymovement ELMSLAB_LYRA, LyraPicksBukamonMovement
	pause 15
	disappear ELMSLAB_POKE_BALL2
	opentext
	getmonname BUKAMON, STRING_BUFFER_3
	writetext LyraReceivedStarterText
	playsound SFX_CAUGHT_MON
	waitsfx
	promptbutton
	writetext LyraNicknamedBukamonText
	waitbutton
	closetext
	applymovement ELMSLAB_LYRA, LyraAfterBukamonMovement
	applymovement PLAYER, AfterTanemonMovement
	; fallthrough

ElmDirectionsScript:
	turnobject PLAYER, UP
if !DEF(DEBUG)
	showtext ElmDirectionsText1
endc
	addcellnum PHONE_ELM
	opentext
	writetext GotElmsNumberText
	playsound SFX_REGISTER_PHONE_NUMBER
	waitsfx
	waitbutton
	closetext
	turnobject ELMSLAB_ELM, LEFT
	showtext ElmDirectionsText2
	turnobject ELMSLAB_ELM, DOWN
	showtext ElmDirectionsText3
	setevent EVENT_GOT_A_POKEMON_FROM_ELM
	setevent EVENT_RIVAL_CHERRYGROVE_CITY
	setscene SCENE_ELMSLAB_LYRA_BATTLE
	end

ElmsLabHealingMachine:
	opentext
	checkevent EVENT_GOT_A_POKEMON_FROM_ELM
	iftruefwd .CanHeal
	jumpthisopenedtext

	text "I wonder what this does?"
	done

.CanHeal:
	writetext ElmsLabHealingMachineText2
	yesorno
	iftruefwd ElmsLabHealingMachine_HealParty
	endtext

ElmsLabHealingMachine_HealParty:
	special HealParty
	special SaveMusic
	playmusic MUSIC_NONE
	setval 1 ; Machine is in Elm's Lab
	special HealMachineAnim
	pause 30
	special RestoreMusic
	endtext

ElmAfterTheftDoneScript:
	waitendtext

ElmAfterTheftScript:
	writetext ElmAfterTheftText1
	checkkeyitem MYSTERY_EGG
	iffalse ElmAfterTheftDoneScript
	promptbutton
	writetext ElmAfterTheftText2
	waitbutton
	takekeyitem MYSTERY_EGG
	scall ElmJumpBackScript1
	writetext ElmAfterTheftText3
	waitbutton
	scall ElmJumpBackScript2
	writetext ElmAfterTheftText4
	promptbutton
	writetext ElmAfterTheftText5
	promptbutton
	setevent EVENT_GAVE_MYSTERY_EGG_TO_ELM
	clearevent EVENT_LYRA_ROUTE_29
	setmapscene ROUTE_29, SCENE_ROUTE29_CATCH_TUTORIAL
	clearevent EVENT_ROUTE_30_YOUNGSTER_JOEY
	setevent EVENT_ROUTE_30_BATTLE
	setscene SCENE_ELMSLAB_NOOP
	writetext ElmAfterTheftText6
	promptbutton
	closetext
	showemote EMOTE_SHOCK, ELMSLAB_ELM, 15
	showtext ElmAfterTheftText7
	end

ShowElmDemiveemonScript:
	writetext ShowElmDemiveemonText1
	waitbutton
	closetext
	showemote EMOTE_SHOCK, ELMSLAB_ELM, 15
	setevent EVENT_SHOWED_DEMIVEEMON_TO_ELM
	opentext
	writetext ShowElmDemiveemonText2
	promptbutton
	writetext ShowElmDemiveemonText3
	promptbutton
ElmGiveOddSouvenirScript:
	writetext ElmGiveOddSouvenirText1
	promptbutton
	verbosegiveitem ODD_SOUVENIR, iffalse_endtext
	setevent EVENT_GOT_ODD_SOUVENIR_FROM_ELM
	writetext ElmGiveOddSouvenirText2
	waitbutton
	checkevent EVENT_BATTLED_PROF_ELM
	iffalsefwd ElmAlsoBattleScript
	endtext

ElmGiveMasterBallScript:
	writetext ElmGiveMasterBallText1
	promptbutton
	verbosegiveitem MASTER_BALL, iffalse_endtext
	setevent EVENT_GOT_MASTER_BALL_FROM_ELM
	writetext ElmGiveMasterBallText2
	waitbutton
	checkevent EVENT_BATTLED_PROF_ELM
	iftrue_endtext
ElmAlsoBattleScript:
	writetext ElmByTheWayText
	waitbutton
	sjumpfwd ElmAskBattleScript

ElmCheckBattleScript:
	checkevent EVENT_BATTLED_PROF_ELM
	iftrue_jumpopenedtext ElmText_CallYou
	checkevent EVENT_BEAT_FALKNER
	iffalse_jumpopenedtext ElmText_CallYou
	writetext ElmBeforeBattleText
	waitbutton
ElmAskBattleScript:
	setevent EVENT_ELM_WANTS_TO_BATTLE
	writetext ElmAskBattleText
	yesorno
	iffalse_jumpopenedtext ElmRefusedBattleText
	writetext ElmSeenText
	waitbutton
	closetext
	winlosstext ElmWinText, ElmLoseText
	setlasttalked ELMSLAB_ELM
	readvar VAR_BADGES
	ifless 2, .Team1
	ifless 4, .Team2
	ifless 8, .Team3
	loadtrainer PROF_ELM, 4
	sjumpfwd .GotTeam
.Team1:
	loadtrainer PROF_ELM, 1
	sjumpfwd .GotTeam
.Team2:
	loadtrainer PROF_ELM, 2
	sjumpfwd .GotTeam
.Team3:
	loadtrainer PROF_ELM, 3
.GotTeam:
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	clearevent EVENT_ELM_WANTS_TO_BATTLE
	setevent EVENT_BATTLED_PROF_ELM
	startbattle
	reloadmap
	special HealParty
	jumpthistextfaceplayer

	text "Elm: I'm proud of you, <PLAYER>."

	para "I was right to trust you with"
	line "a #mon!"
	done

ElmGiveTicketScript:
	writetext ElmGiveTicketText1
	promptbutton
	verbosegivekeyitem S_S_TICKET
	writetext ElmGiveTicketText2
	waitbutton
	closetext
	showemote EMOTE_SHOCK, ELMSLAB_ELM, 15
	special Special_FadeOutMusic
	pause 10
	readvar VAR_FACING
	ifequalfwd UP, .Shortest
	ifequalfwd DOWN, .Longest
	disappear ELMSLAB_LYRA
	moveobject ELMSLAB_LYRA, 4, 7
	scall .LyraEntryShort
	scall .LyraAnnouncesGymChallenge
	turnobject PLAYER, RIGHT
	sjumpfwd .Continue

.Longest
	disappear ELMSLAB_LYRA
	moveobject ELMSLAB_LYRA, 4, 6
	appear ELMSLAB_LYRA
	applymovement ELMSLAB_LYRA, LyraRunsInMoreMovement
	turnobject ELMSLAB_ELM, UP
	turnobject ELMSLAB_LYRA, RIGHT
	turnobject PLAYER, LEFT
	scall .LyraAnnouncesGymChallenge
	turnobject PLAYER, DOWN
	sjumpfwd .Continue

.Shortest
	disappear ELMSLAB_LYRA
	moveobject ELMSLAB_LYRA, 5, 8
	scall .LyraEntryShort
	scall .LyraAnnouncesGymChallenge
	turnobject PLAYER, UP

.Continue
	faceplayer
	playmusic MUSIC_PROF_ELM
	showtext ElmAfterTicketText
	setevent EVENT_LYRA_IN_HER_ROOM
	setevent EVENT_GOT_SS_TICKET_FROM_ELM
	end

.LyraAnnouncesGymChallenge
	playmusic MUSIC_LYRA_ENCOUNTER_HGSS
	showtext LyraAnnouncesGymChallengeText
	applymovement ELMSLAB_LYRA, LyraLeavesMovement
	disappear ELMSLAB_LYRA
	pause 10
	end

.LyraEntryShort
	appear ELMSLAB_LYRA
	applymovement ELMSLAB_LYRA, LyraRunsInMovement
	turnobject ELMSLAB_ELM, DOWN
	turnobject ELMSLAB_LYRA, UP
	turnobject PLAYER, DOWN
	end

ElmJumpBackScript1:
	closetext
	readvar VAR_FACING
	scalltable .JumpBackScript1Table
	end
.JumpBackScript1Table
	dw ElmJumpDownScript
	dw ElmJumpUpScript
	dw ElmJumpLeftScript
	dw ElmJumpRightScript

ElmJumpBackScript2:
	closetext
	readvar VAR_FACING
	scalltable .JumpBackScript2Table
	end
.JumpBackScript2Table
	dw ElmJumpUpScript
	dw ElmJumpDownScript
	dw ElmJumpRightScript
	dw ElmJumpLeftScript

ElmJumpUpScript:
	applymovement ELMSLAB_ELM, ElmJumpUpMovement
	opentext
	end

ElmJumpDownScript:
	applymovement ELMSLAB_ELM, ElmJumpDownMovement
	opentext
	end

ElmJumpLeftScript:
	applymovement ELMSLAB_ELM, ElmJumpLeftMovement
	opentext
	end

ElmJumpRightScript:
	applymovement ELMSLAB_ELM, ElmJumpRightMovement
	opentext
	end

LyraBattleScript:
	turnobject ELMSLAB_LYRA, DOWN
	playmusic MUSIC_LYRA_ENCOUNTER_HGSS
	showtext ElmsLabLyraChallengeText
	applymovement ELMSLAB_LYRA, LyraBattleMovement
	turnobject PLAYER, RIGHT
	winlosstext ElmsLabLyraWinText, ElmsLabLyraLossText
	setlasttalked ELMSLAB_LYRA
	checkevent EVENT_GOT_BUKAMON_FROM_ELM
	iftruefwd .Bukamon
	checkevent EVENT_GOT_TANEMON_FROM_ELM
	iftruefwd .Tanemon
	loadtrainer LYRA1, LYRA1_1
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	dontrestartmapmusic
	reloadmap
	special DeleteSavedMusic
	playmusic MUSIC_LYRA_DEPARTURE_HGSS
	iftruefwd .AfterYourDefeat
	sjumpfwd .AfterVictorious

.Bukamon:
	loadtrainer LYRA1, LYRA1_2
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	dontrestartmapmusic
	reloadmap
	special DeleteSavedMusic
	playmusic MUSIC_LYRA_DEPARTURE_HGSS
	iftruefwd .AfterVictorious
	sjumpfwd .AfterYourDefeat

.Tanemon:
	loadtrainer LYRA1, LYRA1_3
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	dontrestartmapmusic
	reloadmap
	special DeleteSavedMusic
	playmusic MUSIC_LYRA_DEPARTURE_HGSS
	iftruefwd .AfterVictorious
	sjumpfwd .AfterYourDefeat

.AfterVictorious:
	showtext ElmsLabLyraText_YouWon
	sjumpfwd .FinishLyra

.AfterYourDefeat:
	showtext ElmsLabLyraText_YouLost
.FinishLyra:
	turnobject ELMSLAB_LYRA, UP
	opentext
	writetext ElmsLabLyraThankYouText
	waitbutton
	turnobject ELMSLAB_LYRA, LEFT
	writetext ElmsLabLyraSeeYouText
	waitbutton
	closetext
	turnobject PLAYER, DOWN
	applymovement ELMSLAB_LYRA, LyraLeavesMovement
	disappear ELMSLAB_LYRA
	special HealParty
	setscene SCENE_ELMSLAB_AIDE_GIVES_POTION
	playmapmusic
	end

AideScript_WalkPotions1:
	applymovement ELMSLAB_ELMS_AIDE, AideWalksRight1
	turnobject PLAYER, DOWN
	scall AideScript_GivePotions
	applymovement ELMSLAB_ELMS_AIDE, AideWalksLeft1
	end

AideScript_WalkPotions2:
	applymovement ELMSLAB_ELMS_AIDE, AideWalksRight2
	turnobject PLAYER, DOWN
	scall AideScript_GivePotions
	applymovement ELMSLAB_ELMS_AIDE, AideWalksLeft2
	end

AideScript_GivePotions:
	opentext
	writetext AideText_GiveYouPotions
	promptbutton
	; Finish the introductory scene even if the Bag cannot fit the Potion.
	verbosegiveitem_unsafe POTION
	setscene SCENE_ELMSLAB_NOOP
	jumpopenedtext AideText_AlwaysBusy

ElmsAideScript:
	checkevent EVENT_GOT_RIVALS_EGG
	iftrue_jumptextfaceplayer AideText_AlwaysBusy
	checkevent EVENT_GOT_DEMIVEEMON_EGG_FROM_ELMS_AIDE
	iftrue_jumptextfaceplayer AideText_AfterTheft
	checkevent EVENT_GAVE_MYSTERY_EGG_TO_ELM
	iftrue_jumptextfaceplayer AideText_AlwaysBusy
	checkevent EVENT_GOT_MYSTERY_EGG_FROM_MR_POKEMON
	iftrue_jumptextfaceplayer AideText_TheftTestimony
	jumptextfaceplayer AideText_AlwaysBusy

MeetCopScript2:
	applyonemovement PLAYER, step_left
MeetCopScript:
	applymovement PLAYER, MeetCopScript_WalkUp
CopScript:
	turnobject ELMSLAB_OFFICER, LEFT
	showtext ElmsLabOfficerText1
	disappear ELMSLAB_LYRA
	moveobject ELMSLAB_LYRA, 5, 8
	appear ELMSLAB_LYRA
	applymovement ELMSLAB_LYRA, LyraRunsInMovement
	turnobject ELMSLAB_OFFICER, DOWN
	showtext ElmsLabLyraTheftInnocentText
	pause 10
	turnobject ELMSLAB_OFFICER, LEFT
	opentext
	writetext ElmsLabOfficerText2
	promptbutton
	special SpecialNameRival
	writetext ElmsLabOfficerText3
	waitbutton
	closetext
	applymovement ELMSLAB_LYRA, LyraStepsAsideMovement
	applymovement ELMSLAB_OFFICER, OfficerLeavesMovement
	disappear ELMSLAB_OFFICER
	pause 10
	turnobject ELMSLAB_LYRA, UP
	turnobject PLAYER, DOWN
	showtext ElmsLabLyraTheftGoodbyeText
	applymovement ELMSLAB_LYRA, LyraLeavesMovement
	disappear ELMSLAB_LYRA
	setscene SCENE_ELMSLAB_NOOP
	pause 10
	applymovement PLAYER, MeetCopScript_GiveEgg
	opentext
	sjump ElmAfterTheftScript

ElmsLabLyraScript:
	checkevent EVENT_GOT_A_POKEMON_FROM_ELM
	iffalse_jumptextfaceplayer ElmsLabLyraWhichPokemonText
	jumpthistextfaceplayer

	text "Your #mon looks cute too!"
	done

ElmsLabWindow:
	checkflag ENGINE_FLYPOINT_VIOLET
	iftrue_jumptext ElmsLabWindowText1
	checkevent EVENT_ELM_CALLED_ABOUT_STOLEN_POKEMON
	iftrue_jumptext ElmsLabWindowText2
	jumptext ElmsLabWindowText1

ElmsLabPC:
	jumpthistext

	text "Observations On"
	line "#mon Digivolution"

	para "…It says on the screen…"
	done

ElmsLab_WalkUpToElmMovement:
	step_up
	step_up
	step_up
	step_up
	step_up
	step_up
	step_up
	turn_head_left
	step_end

LyraPicksTanemonMovement:
	step_right
LyraPicksBukamonMovement:
	step_right
LyraPicksKoromonMovement:
	step_right
	step_right
	step_up
	step_end

LyraAfterTanemonMovement:
	step_down
	step_left
	step_left
	step_left
	turn_head_up
	step_end

LyraAfterBukamonMovement:
	step_down
	step_left
	step_left
	turn_head_up
	step_end

LyraAfterKoromonMovement:
	step_down
	step_left
	turn_head_up
	step_end

LyraBattleMovement:
	step_down
	turn_head_left
	step_end

LyraLeavesMovement:
	step_down
	step_down
	step_down
	step_down
	step_down
	step_end

LyraRunsInMoreMovement:
	step_up
LyraRunsInMovement:
	step_up
	step_up
	step_up
	step_up
	step_end

LyraStepsAsideMovement:
	step_left
	turn_head_right
	step_end

MeetCopScript_WalkUp:
	step_up
	step_up
	turn_head_right
	step_end

MeetCopScript_GiveEgg:
	step_right
	turn_head_up
	step_end

OfficerLeavesMovement:
	step_down
	step_down
	step_down
	step_down
	step_down
	step_end

AideWalksRight1:
	step_right
	step_right
	turn_head_up
	step_end

AideWalksRight2:
	step_right
	step_right
	step_right
	turn_head_up
	step_end

AideWalksLeft1:
	step_left
	step_left
	turn_head_down
	step_end

AideWalksLeft2:
	step_left
	step_left
	step_left
	turn_head_down
	step_end

AideWalksDownMovement:
	step_right
	step_right
	step_down
	step_end

AideWalksBackMovement:
	step_up
	step_left
	step_left
	step_end

ElmJumpUpMovement:
	fix_facing
	run_step_up
	remove_fixed_facing
	step_end

ElmJumpDownMovement:
	fix_facing
	run_step_down
	remove_fixed_facing
	step_end

ElmJumpLeftMovement:
	fix_facing
	run_step_left
	remove_fixed_facing
	step_end

ElmJumpRightMovement:
	fix_facing
	run_step_right
	remove_fixed_facing
	step_end

ElmsLab_ElmToDefaultPositionMovement:
	step_right
	step_right
	step_up
	turn_head_down
	step_end

AfterKoromonMovement:
	step_left
	step_up
	turn_head_up
	step_end

AfterBukamonMovement:
	step_left
	step_left
	step_up
	turn_head_up
	step_end

AfterTanemonMovement:
	step_left
	step_left
	step_left
	step_up
	turn_head_up
	step_end

ElmText_Intro:
	text "Elm: <PLAYER>! There you are!"

if !DEF(DEBUG)
	para "Hello to you too, Lyra."

	para "I needed to ask you both"
	line "a favor."

	para "You see…"

	para "I'm writing a paper that I want"
	line "to present at a conference."

	para "But there are some things I"
	line "don't quite understand yet."

	para "So!"

	para "I'd like you both to raise"
	line "#mon that I recently caught."
endc
	done

ElmText_Accepted:
	text "Thanks, <PLAYER>!"

	para "You're a great help!"
	done

ElmText_Refused:
	text "But… Please, I need your help!"
	done

ElmText_ResearchAmbitions:
	text "When I announce my findings, I'm"
	line "sure we'll delve a bit deeper"

	para "into the many mysteries"
	line "of #mon."

	para "You can count on it!"
	done

ElmText_GotAnEmail:
	text "Oh, hey! I got an e-mail!"

	para "………………"
	line "Hm… Uh-huh…"

	para "OK…"
	done

ElmText_MissionFromMrPokemon:
	text "Hey, listen."

	para "I have an acquaintance called"
	line "Mr. #mon."

	para "He keeps finding weird things"

	para "and raving about his"
	line "discoveries."

	para "Anyway,"

	para "I just got an e-mail from him"
	line "saying that this time it's real."

	para "It is intriguing, but we're busy"
	line "with our #mon research…"

	para "Wait!"

	para "I know!"

	para "<PLAYER>, can you go in"
	line "our place?"
	done

ElmText_ChooseAPokemon:
	text "I want you to raise one of the"
	line "#mon contained in these Balls."

	para "You'll be that #mon's first"
	line "partner, <PLAYER>!"

	para "Go on. Pick one!"
	done


LabWhereGoingText:
	text "Elm: Wait! Where are you going?"
	done

TakeKoromonText:
	text "Elm: You'll take Koromon, the"
	line "fire #mon?"
	done

TakeBukamonText:
	text "Elm: Do you want Bukamon, the"
	line "water #mon?"
	done

TakeTanemonText:
	text "Elm: So, you like Tanemon, the"
	line "grass #mon?"
	done

DidntChooseStarterText:
	text "Elm: Think it over carefully."

	para "Your partner is important."
	done

ChoseStarterText:
	text "Elm: I think that's a great"
	line "#mon too!"
	done

ElmDirectionsText1:
	text "Mr.#mon lives a little bit"
	line "beyond Cherrygrove,"

	para "the next city over."

	para "It's almost a direct route there,"
	line "so you can't miss it."

	para "But just in case, here's my"
	line "mail address."

	para "Write to me if anything"
	line "comes up!"
	done

ElmDirectionsText2:
	text "If your #mon is hurt, you"
	line "should heal it with this machine."

	para "Feel free to use it anytime."
	done

ElmDirectionsText3:
	text "<PLAYER>, I'm counting on you!"
	done

GotElmsNumberText:
	text "<PLAYER> got Elm's mail"
	line "address."
	done

ElmDescribesMrPokemonText:
	text "Mr.#mon goes everywhere and"
	line "finds rarities."

	para "Too bad they're just rare and"
	line "not very useful…"
	done

ElmPokeBallText:
	text "It contains a #mon caught"
	line "by Prof.Elm."
	done


ElmsLabHealingMachineText2:
	text "Would you like to heal"
	line "your #mon?"
	done

ElmAfterTheftText1:
	text "Elm: <PLAYER>, this is terrible…"

	para "Oh, yes, what was Mr.#mon's"
	line "big discovery?"
	done

ElmAfterTheftText2:
	text "<PLAYER> handed the Mystery"
	line "Digi-egg to Prof.Elm."
	done

ElmAfterTheftText3:
	text "Elm: This?"
	done

ElmAfterTheftText4:
	text "But… Is it a Digi-egg?"

	para "If it is, it is a great discovery!"
	done

ElmAfterTheftText5:
	text "Elm: What?!"

if !DEF(DEBUG)
	para "Prof.Oak gave you a Digivice?"

	para "<PLAYER>, is that true?"
	line "Th-that's incredible!"

	para "He is superb at seeing the"
	line "potential of people as trainers."

	para "Wow, <PLAYER>."

	para "You may have what it takes to"
	line "become the Champion."

	para "You seem to be getting on great"
	line "with #mon too."

	para "You should take the #mon"
	line "Gym challenge."

	para "The closest Gym would be the"
	line "one in Violet City."
endc
	done

ElmAfterTheftText6:
	text "…<PLAYER>. The road to the"
	line "championship will be a long one."

	para "Before you leave, make sure"
	line "that you talk to your mom."
	done

ElmAfterTheftText7:
	text "And write to me sometimes too."

	para "If you want to know how your"
	line "#mon might Digivolve,"

	para "then my research will be"
	line "invaluable!"
	done

ElmStudyingEggText:
	text "Elm: Don't give up! I'll write if I"
	line "learn anything about that"
	cont "Digi-egg!"
	done

ElmAideHasEggText:
	text "Elm: <PLAYER>? Didn't you meet"
	line "my assistant?"

	para "He should have met you"

	para "with the Digi-egg at Violet"
	line "City's #mon Center."

	para "You must have just missed him."
	line "Try to catch him there."
	done

ElmWaitingEggHatchText:
	text "Elm: Hey, has that Digi-egg"
	line "changed any?"
	done


ShowElmDemiveemonText1:
	text "Elm: <PLAYER>, you look great!"
	done

ShowElmDemiveemonText2:
	text "What?"
	line "That #mon?!"
	done

ShowElmDemiveemonText3:
	text "The Digi-egg hatched! So,"
	line "#mon are born from"
	cont "Digi-eggs…"

	para "No, perhaps not all #mon are."

	para "Wow, there's still a lot of"
	line "research to be done."
	done

ElmGiveOddSouvenirText1:
	text "Thanks, <PLAYER>!"

	para "You're helping unravel #mon"
	line "mysteries for us!"

	para "I want you to have this as a"
	line "token of our appreciation."
	done

ElmGiveOddSouvenirText2:
	text "That's an oddity I was given by"
	line "Mr. #mon."

	para "He told me it's a souvenir from"
	line "his trip to a tropical island."

	para "Supposedly there are a few"
	line "species of #mon"

	para "that like to hold it."
	done

ElmText_CallYou:
	text "Elm: <PLAYER>, I'll write you if"
	line "anything comes up."
	done

AideText_AfterTheft:
	text "…sigh… That stolen #mon."

	para "I wonder how it's doing."

	para "They say a #mon raised by a"
	line "bad person turns bad itself."
	done

AideText_ThiefReturnedMon:
	text "<PLAYER>!"
	line "Guess what!"

	para "The boy who took the"
	line "Professor's #mon…"

	para "…came back to return it!"

	para "But Prof.Elm said to him…"

	para "“It seems that the #mon likes"
	line "you very much."

	para "#mon do their best with"
	line "someone they love."

	para "I think it should stay with you.”"

	para "…Isn't it moving? It made"
	line "me cry!"

	para "I saw the boy's face as he left."

	para "He looked so happy!"
	done

ElmGiveMasterBallText1:
	text "Elm: Hi, <PLAYER>! Thanks to"
	line "you, my research is going great!"

	para "Take this as a token of"
	line "my appreciation."
	done

ElmGiveMasterBallText2:
	text "The Master Ball is the best!"

	para "It's the ultimate Ball! It'll catch"
	line "any #mon without fail."

	para "It's given only to recognized"
	line "#mon researchers."

	para "I think you can make much"
	line "better use of it"

	para "than I can, <PLAYER>!"
	done

ElmGiveTicketText1:
	text "Elm: <PLAYER>! There you are!"

	para "I wrote to you because I have"
	line "something for you."

	para "See? It's an S.S.Ticket."

	para "Now you can catch #mon"
	line "in Kanto."

	para "You can also take on new Gyms."

	para "If you earn eight more Badges,"

	para "the Elite Four will battle you"
	line "with all their strength."
	done

ElmGiveTicketText2:
	text "The ship departs from"
	line "Olivine City."

	para "But you knew that already,"
	line "<PLAYER>."

	para "After all, you've traveled all"
	line "over with your #mon."

	para "Oh, that reminds me!"

	para "Battle Tower has just opened up"
	line "near Olivine."

	para "A champ like you should do well"
	line "competing there!"
	done

LyraAnnouncesGymChallengeText:
	text "Lyra: There you are, <PLAYER>!"

	para "I saw your battle with the"
	line "Champion on TV."

	para "You were incredible!"

	para "It really inspired me, <PLAYER>."

	para "Even if I can't reach that level…"
	line "I want to try."

	para "I want to see what I'm"
	line "capable of."

	para "Prof.Elm, I'm sorry I can't keep"
	line "helping out here."

	para "I'm going to challenge all the"
	line "Gyms in Johto and make it"

	para "to the #mon League!"

	para "Wish me luck!"
	line "See you later!"
	done

ElmAfterTicketText:
	text "Elm: Well then, <PLAYER>,"

	para "you both have your own"
	line "journeys now."

	para "I wonder if she'll reach the"
	line "League first?"

	para "Give my regards to Prof.Oak"
	line "in Kanto!"
	done

ElmBeforeBattleText:
	text "Elm: <PLAYER>!"
	line "How is your #-journey"
	cont "so far?"
	done

ElmByTheWayText:
	text "While you're here, <PLAYER>…"
	done

ElmAskBattleText:
	text "I could use some practice"
	line "battling"

	para "a talented trainer like yourself."

	para "How about it, <PLAYER>?"
	done

ElmSeenText:
	text "Show me how much you've grown"
	line "since you left New Bark Town!"
	done

ElmWinText:
	text "Astounding!"
	done

ElmLoseText:
	text "Were you going easy on me?"
	done

ElmRefusedBattleText:
	text "If your #mon need healing,"
	line "just use the machine here."
	done


AideText_GiveYouPotions:
	text "<PLAYER>, I want you to have"
	line "this for your errand."
	done

AideText_AlwaysBusy:
	text "There are only two of us, so"
	line "we're always busy."
	done

AideText_TheftTestimony:
	text "There was a loud noise"
	line "outside…"

	para "When we went to look, someone"
	line "stole a #mon."

	para "It's unbelievable that anyone"
	line "would do that!"

	para "…sigh… That stolen #mon."

	para "I wonder how it's doing."

	para "They say a #mon raised by a"
	line "bad person turns bad itself."
	done

ElmsLabOfficerText1:
	text "I heard a #mon was"
	line "stolen here."

	para "Rule number one!"

	para "“The criminal will always return"
	line "to the scene of the crime…”"

	para "Oh my… So you're the thief?"
	done

ElmsLabOfficerText2:
	text "What?"

	para "You battled a trainer like that?"

	para "Did you happen to get"
	line "his name?"
	done

ElmsLabOfficerText3:
	text "OK! So <RIVAL> was his name."

	para "Thanks for helping my"
	line "investigation!"
	done

ElmsLabLyraWhichPokemonText:
	text "Which #mon are you going to"
	line "pick, <PLAYER>?"
	done

LyraChoosesStarterText:
	text "Lyra: Then I'll pick this one!"
	done

LyraReceivedStarterText:
	text "Lyra received"
	line ""
	text_ram wStringBuffer3
	text "!"
	done

LyraNicknamedTanemonText:
	text "Lyra: It's so cute! I'll nickname"
	line "it Chicory!"
	done

LyraNicknamedKoromonText:
	text "Lyra: It's so cute! I'll nickname"
	line "it Cinder!"
	done

LyraNicknamedBukamonText:
	text "Lyra: It's so cute! I'll nickname"
	line "it Toto!"
	done


ElmsLabLyraChallengeText:
	text "Lyra: <PLAYER>! Let's get to"
	line "know our #mon with a battle!"
	done

ElmsLabLyraWinText:
	text "Good job, <PLAYER>!"
	done

ElmsLabLyraLossText:
	text "Yay! I won!"
	done

ElmsLabLyraText_YouWon:
ElmsLabLyraText_YouLost:
	text "That was an exciting battle!"
	done

ElmsLabLyraThankYouText:
	text "Thank you for the #mon,"
	line "Prof. Elm."
	done

ElmsLabLyraSeeYouText:
	text "<PLAYER>, I'll see you later!"

	para "Have fun on your errand!"
	done

ElmsLabLyraTheftInnocentText:
	text "Lyra: Hold on! <PLAYER> has"
	line "nothing to do with it!"

	para "I saw a red-haired boy spying"
	line "on the building!"
	done

ElmsLabLyraTheftGoodbyeText:
	text "Lyra: <PLAYER>, I'm glad he"
	line "understood that you're innocent."

	para "I hope he makes the thief"
	line "return that #mon…"

	para "Well then, see you later!"
	done

ElmsLabWindowText1:
	text "The window's open."

	para "A pleasant breeze is blowing in."
	done

ElmsLabWindowText2:
	text "He broke in through here!"
	done

ElmsLabTravelTip1Text:
	text "<PLAYER> opened a book."

	para "Travel Tip 1:"

	para "Press Start to open the Menu."
	done

ElmsLabTravelTip2Text:
	text "<PLAYER> opened a book."

	para "Travel Tip 2:"

	para "Record your trip with Save!"
	done

ElmsLabTravelTip3Text:
	text "<PLAYER> opened a book."

	para "Travel Tip 3:"

	para "Open your Bag and press Select"
	line "to move items."
	done

ElmsLabTravelTip4Text:
	text "<PLAYER> opened a book."

	para "Travel Tip 4:"

	para "Check your #mon moves. Press"
	line "the A Button to switch moves."
	done

ElmsLabTrashcanText:
	text "The wrapper from the snack"
	line "Prof.Elm ate is in there…"
	done
