RuinsOfAlphResearchCenter_MapScriptHeader:
	def_scene_scripts
	scene_script DoNothingScript, SCENE_RUINSOFALPHRESEARCHCENTER_NOOP
	scene_script RuinsOfAlphResearchCenterGetUnownDexScene, SCENE_RUINSOFALPHRESEARCHCENTER_GET_UNOWN_DEX

	def_callbacks
	callback MAPCALLBACK_OBJECTS, RuinsOfAlphResearchCenterScientistCallback

	def_warp_events
	warp_event  4,  7, RUINS_OF_ALPH_OUTSIDE, 7
	warp_event  5,  7, RUINS_OF_ALPH_OUTSIDE, 7

	def_coord_events

	def_bg_events
	bg_event  8,  5, BGEVENT_JUMPTEXT, RuinsOfAlphResearchCenterAcademicBooksText
	bg_event  5,  4, BGEVENT_READ, MapRuinsofAlphResearchCenterSignpost1Script
	bg_event  9,  1, BGEVENT_JUMPTEXT, RuinsOfAlphResearchCenterPrinterText_DoesntWork
	bg_event  7,  0, BGEVENT_JUMPTEXT, RuinsOfAlphResearchCenterProfSilktreePhotoText
	bg_event  1,  3, BGEVENT_JUMPTEXT, RuinsOfAlphResearchCenterFossilComputerText

	def_object_events
	object_event  6,  5, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, RuinsOfAlphResearchCenterScientist1Script, -1
	object_event  7,  2, SPRITE_SCIENTIST, SPRITEMOVEDATA_WANDER, 1, 2, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, RuinsOfAlphResearchCenterScientist2Script, -1
	object_event  4,  5, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, RuinsOfAlphResearchCenterScientist3Script, EVENT_RUINS_OF_ALPH_RESEARCH_CENTER_SCIENTIST
	object_event  0,  4, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, RuinsOfAlphResearchCenterScientist4Script, -1

	object_const_def
	const RUINSOFALPHRESEARCHCENTER_SCIENTIST1
	const RUINSOFALPHRESEARCHCENTER_SCIENTIST2
	const RUINSOFALPHRESEARCHCENTER_SCIENTIST3
	const RUINSOFALPHRESEARCHCENTER_SCIENTIST4

RuinsOfAlphResearchCenterScientistCallback:
	checkscene
	ifequalfwd $1, .ShowScientist
	endcallback

.ShowScientist:
	moveobject RUINSOFALPHRESEARCHCENTER_SCIENTIST3, 5, 7
	appear RUINSOFALPHRESEARCHCENTER_SCIENTIST3
	endcallback

RuinsOfAlphResearchCenterGetUnownDexScene:
	sdefer .Script
	end

.Script:
	applymovement RUINSOFALPHRESEARCHCENTER_SCIENTIST3, RuinsOfAlphResearchCenterApproachesComputerMovement
	playsound SFX_BOOT_PC
	pause 60
	playsound SFX_SWITCH_POKEMON
	pause 30
	playsound SFX_TALLY
	pause 30
	playsound SFX_TRANSACTION
	pause 30
	turnobject RUINSOFALPHRESEARCHCENTER_SCIENTIST3, DOWN
	showtext RuinsOfAlphResearchCenterModifiedDexText
	applyonemovement RUINSOFALPHRESEARCHCENTER_SCIENTIST3, step_down
	opentext
	writetext RuinsOfAlphResearchCenterDexUpgradedText
	playsound SFX_ITEM
	waitsfx
	setflag ENGINE_UNOWN_DEX
	writetext RuinsOfAlphResearchCenterScientist3Text
	waitbutton
	closetext
	applyonemovement RUINSOFALPHRESEARCHCENTER_SCIENTIST3, step_up
	setscene SCENE_RUINSOFALPHRESEARCHCENTER_NOOP
	special RestartMapMusic
	end

RuinsOfAlphResearchCenterScientist3Script:
	faceplayer
	opentext
	checkevent EVENT_RUINS_OF_ALPH_CLIMAX_DONE
	iftruefwd .Conclusion
	readvar VAR_UNOWNCOUNT
	ifequalfwd NUM_UNOWN, .PrinterAvailable
	jumpopenedtext RuinsOfAlphResearchCenterScientist3Text

.Conclusion:
	jumpthisopenedtext

	text "We're going to gradually study"
	line "the chamber that opened up."

	para "We have to take care not to"
	line "disturb the site."
	done

.PrinterAvailable:
	writetext RuinsOfAlphResearchCenterScientist3_PrinterAvailable
	promptbutton
	setevent EVENT_DECO_UNOWN_DOLL
	writetext GotUnownDollText
	playsound SFX_ITEM
	pause 60
	waitbutton
	writetext UnownDollSentText
	promptbutton
	writetext RuinsofAlphResearchCenterScientistRewardText
	promptbutton
	writetext RuinsofAlphResearchCenterScientistInterruptedText
	pause 30
	closetext
	pause 15
	playsound SFX_EMBER
	earthquake 60
	waitsfx
	setevent EVENT_DOOR_OPENED_IN_RUINS_OF_ALPH
	turnobject PLAYER, DOWN
	turnobject RUINSOFALPHRESEARCHCENTER_SCIENTIST1, DOWN
	turnobject RUINSOFALPHRESEARCHCENTER_SCIENTIST2, DOWN
	turnobject RUINSOFALPHRESEARCHCENTER_SCIENTIST3, DOWN
	turnobject RUINSOFALPHRESEARCHCENTER_SCIENTIST4, DOWN
	showemote EMOTE_SHOCK, PLAYER, 15
	showemote EMOTE_SHOCK, RUINSOFALPHRESEARCHCENTER_SCIENTIST3, 15
	faceobject PLAYER, RUINSOFALPHRESEARCHCENTER_SCIENTIST3
	faceobject RUINSOFALPHRESEARCHCENTER_SCIENTIST3, PLAYER
	showtext RuinsofAlphResearchCenterScientistShockedText
	readvar VAR_FACING
	ifequalfwd UP, .GoAround
	follow RUINSOFALPHRESEARCHCENTER_SCIENTIST3, PLAYER
	applymovement RUINSOFALPHRESEARCHCENTER_SCIENTIST3, RuinsofAlphResearchCenterLeave2MovementData
	stopfollow
	sjumpfwd .Continue
.GoAround:
	applymovement RUINSOFALPHRESEARCHCENTER_SCIENTIST3, RuinsofAlphResearchCenterScientistStepAsideMovementData
	follow RUINSOFALPHRESEARCHCENTER_SCIENTIST3, PLAYER
	applyonemovement RUINSOFALPHRESEARCHCENTER_SCIENTIST3, step_down
	stopfollow
.Continue:
	playsound SFX_EXIT_BUILDING
	disappear RUINSOFALPHRESEARCHCENTER_SCIENTIST3
	applyonemovement PLAYER, step_down
	playsound SFX_EXIT_BUILDING
	disappear PLAYER
	special FadeOutPalettes
	setevent EVENT_RUINS_OF_ALPH_OUTSIDE_TOURIST_YOUNGSTERS
	clearevent EVENT_RUINS_OF_ALPH_RESEARCH_CENTER_SCIENTIST
	clearevent EVENT_RUINS_OF_ALPH_OUTSIDE_SCIENTIST_CLIMAX
	setevent EVENT_DO_RUINS_OF_ALPH_CLIMAX
	pause 15
	warpfacing DOWN, RUINS_OF_ALPH_OUTSIDE, 23, 18
	end

RuinsofAlphResearchCenterScientistStepAsideMovementData:
	step_right
	step_down
	step_end

RuinsofAlphResearchCenterLeave2MovementData:
	step_down
	step_down
	step_end

RuinsOfAlphResearchCenterScientist1Script:
	faceplayer
	opentext
	readvar VAR_UNOWNCOUNT
	ifequalfwd NUM_UNOWN, .GotAllUnown
	checkflag ENGINE_UNOWN_DEX
	iftruefwd .GotUnownDex
	checkevent EVENT_MADE_UNOWN_APPEAR_IN_RUINS
	iftruefwd .UnownAppeared
	jumpthisopenedtext

	text "The ruins are about 1,500"
	line "years old."

	para "But it's not known why they"
	line "were built--or by whom."
	done

.UnownAppeared:
	jumpthisopenedtext

	text "#mon appeared in the ruins?"

	para "That's incredible news!"

	para "We'll need to investigate this."
	done

.GotUnownDex:
	jumpthisopenedtext

	text "I wonder how many kinds of"
	line "#mon are in the ruins?"
	done

.GotAllUnown:
	writetext RuinsOfAlphResearchCenterScientist1Text_GotAllUnown
	waitbutton
	closetext
	clearevent EVENT_RUINS_OF_ALPH_OUTSIDE_TOURIST_YOUNGSTERS
	end

RuinsOfAlphResearchCenterScientist2Script:
	faceplayer
	opentext
	readvar VAR_UNOWNCOUNT
	ifgreater 3, .GotAllUnown
	checkevent EVENT_MADE_UNOWN_APPEAR_IN_RUINS
	iftruefwd .UnownAppeared
	jumpthisopenedtext

	text "There are odd patterns drawn"
	line "on the walls of the ruins."

	para "They must be the keys for"
	line "unraveling the mystery of"
	cont "the ruins."
	done

.UnownAppeared:
	jumpthisopenedtext

	text "The strange #mon you saw in"
	line "the ruins?"

	para "They appear to be very much"
	line "like the drawings"

	para "on the walls there."

	para "Hmm…"

	para "That must mean there are many"
	line "kinds of them…"
	done

.GotAllUnown:
	readvar VAR_UNOWNCOUNT
	ifequalfwd NUM_UNOWN, .ResearchComplete
	readvar VAR_UNOWNCOUNT
	ifgreater 10, .ResearchOngoing
	jumpthisopenedtext

	text "Why did those ancient patterns"
	line "appear on the wall now?"

	para "The mystery deepens…"
	done

.ResearchComplete:
	writetext RuinsOfAlphResearchCenterScientist2Text_RadioWaves
	waitbutton
	closetext
	clearevent EVENT_RUINS_OF_ALPH_OUTSIDE_TOURIST_YOUNGSTERS
	end

.ResearchOngoing:
	jumpthisopenedtext

	text "We think something caused the"
	line "cryptic patterns"

	para "to appear in the ruins."

	para "We've focused our studies"
	line "on that."
	done

RuinsOfAlphResearchCenterScientist4Script:
	checkevent EVENT_RUINS_OF_ALPH_CLIMAX_DONE
	iftruefwd .CanResurrectFossils
	checkflag ENGINE_UNOWN_DEX
	iffalse_jumptextfaceplayer .TooBusyText
	jumpthistextfaceplayer

	text "You're investigating the"
	line "Unown too?"

	para "Maybe with your help, I'll"
	line "have time"

	para "to finish my research on the"
	line "#mon fossils around here."
	done

.CanResurrectFossils
	faceplayer
	opentext
	checkevent EVENT_CAN_RESURRECT_FOSSILS_IN_RUINS_OF_ALPH
	iftruefwd .SkipIntro
	writetext .IntroText
	waitbutton
	setevent EVENT_CAN_RESURRECT_FOSSILS_IN_RUINS_OF_ALPH
.SkipIntro
	writetext .QuestionText
	waitbutton
	loadmem wResurrectFossilScriptBank, BANK(.FaceUp)
	loadmem wResurrectFossilScript+0, LOW(.FaceUp)
	loadmem wResurrectFossilScript+1, HIGH(.FaceUp)
	farsjump AskResurrectFossilScript

.FaceUp:
	turnobject RUINSOFALPHRESEARCHCENTER_SCIENTIST4, UP
	end

.TooBusyText:
	text "We sometimes find fossils in the"
	line "rocks that we excavate here."

	para "I'm eager to study them…"

	para "but so far, understanding the"
	line "ruins has kept me too busy."
	done

.IntroText:
	text "You're the kid who figured out"
	line "the Unown's secrets!"

	para "Thanks to you, I've had time to"
	line "study my passion of fossils."

	para "I found a way to extract living"
	line "#mon from them!"
	done

.QuestionText:
	text "If you find a fossil in"
	line "some rock,"

	para "bring it here and I'll revive it"
	line "for you."
	done

MapRuinsofAlphResearchCenterSignpost1Script:
	opentext
	checkevent EVENT_RUINS_OF_ALPH_RESEARCH_CENTER_SCIENTIST
	iffalsefwd .SkipChecking
	checkevent EVENT_DECO_UNOWN_DOLL
	iftruefwd .SkipChecking
	jumpthisopenedtext

	text "Ruins of Alph"

	para "Exploration"
	line "Year 10"
	done

.SkipChecking:
	readvar VAR_UNOWNCOUNT
	jumpopenedtext RuinsOfAlphResearchCenterComputerText_GotAllUnown

RuinsOfAlphResearchCenterApproachesComputerMovement:
	step_up
	step_up
	step_left
	turn_head_up
	step_end

RuinsOfAlphResearchCenterModifiedDexText:
	text "Done!"

	para "I modified your Digivice."

	para "I added an optional mode to"
	line "store Unown data."

	para "It records them in alphabetical"
	line "order."
	done

RuinsOfAlphResearchCenterDexUpgradedText:
	text "<PLAYER>'s Digivice was"
	line "upgraded."
	done

RuinsOfAlphResearchCenterScientist3Text:
	text "The Unown you catch will all"
	line "be recorded."

	para "Check to see how many"
	line "kinds exist."

	para "You're doing a favor for us,"

	para "so I'll give you something nice"
	line "if you find all of them."
	done

RuinsOfAlphResearchCenterScientist3_PrinterAvailable:
	text "You caught all the Unown"
	line "variations?"

	para "That's a great achievement!"

	para "You've been very helpful to"
	line "our research."

	para "Let me give you this."
	done

GotUnownDollText:
	text "<PLAYER> received Unown Doll."
	done

UnownDollSentText:
	text "Unown Doll was sent home."
	done

RuinsofAlphResearchCenterScientistRewardText:
	text "I designed that doll myself!"
	done

RuinsofAlphResearchCenterScientistInterruptedText:
	text "You can--"
	done

RuinsofAlphResearchCenterScientistShockedText:
	text "What was THAT?!"
	done

RuinsOfAlphResearchCenterScientist1Text_GotAllUnown:
	text "Our investigation, with"
	line "your help,"

	para "is giving us insight into"
	line "the ruins."

	para "The ruins appear to have been"
	line "built as a habitat for #mon."
	done

RuinsOfAlphResearchCenterScientist2Text_RadioWaves:
	text "According to my research…"

	para "Those mysterious patterns"
	line "appeared"

	para "when the #Com Center"
	line "was built."

	para "It must mean that radio waves"
	line "have some sort of a link…"
	done

RuinsOfAlphResearchCenterComputerText_GotAllUnown:
	text "Mystery #mon"
	line "Name: Unown"

	para "A total of "
	text_decimal hScriptVar, 1, 2
	text " kinds found."
	done

RuinsOfAlphResearchCenterPrinterText_DoesntWork:
	text "It's a printer."
	line "The display says “PC LOAD"
	cont "LETTER”."

	para "…What does that mean?"
	done

RuinsOfAlphResearchCenterProfSilktreePhotoText:
	text "It's a photo of the Research"
	line "Center's founder, Prof.Silktree."
	done

RuinsOfAlphResearchCenterFossilComputerText:
	text "“Resurrecting the Past”…"

	para "It's a paper on #mon fossils."
	done

RuinsOfAlphResearchCenterAcademicBooksText:
	text "There are many academic books."

	para "Ancient Ruins… Mysteries of"
	line "the Ancients…"
	done
