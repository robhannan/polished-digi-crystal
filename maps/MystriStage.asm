MystriStage_MapScriptHeader:
	def_scene_scripts
	scene_const SCENE_MYSTRISTAGE_NOOP
	scene_const SCENE_MYSTRISTAGE_ARCEUS_EVENT

	def_callbacks

	def_warp_events
	warp_event  6, 19, SINJOH_RUINS, 1
	warp_event  7, 19, SINJOH_RUINS, 1

	def_coord_events
	coord_event  6, 11, SCENE_MYSTRISTAGE_ARCEUS_EVENT, MystriStageTrigger1Script
	coord_event  7, 11, SCENE_MYSTRISTAGE_ARCEUS_EVENT, MystriStageTrigger2Script

	def_bg_events

	def_object_events
	object_event  6, 10, SPRITE_CYNTHIA, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, MystriStageCynthiaSafeguardScript, EVENT_LISTENED_TO_CYNTHIA_INTRO
	object_event  7,  7, SPRITE_CYNTHIA, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, MystriStageCynthiaScript, EVENT_MYSTRI_STAGE_CYNTHIA
	object_event  6,  8, SPRITE_MON_ICON, SPRITEMOVEDATA_POKEMON, 0, EGG, -1, PAL_MON_TAN_BROWN, OBJECTTYPE_SCRIPT, NO_FORM, MystriStageEggScript, EVENT_MYSTRI_STAGE_EGG

	object_const_def
	const MYSTRISTAGE_CYNTHIA1
	const MYSTRISTAGE_CYNTHIA2
	const MYSTRISTAGE_EGG

MystriStageTrigger2Script:
	applyonemovement PLAYER, step_up
MystriStageTrigger1Script:
	faceobject PLAYER, MYSTRISTAGE_CYNTHIA1
	pause 10
	showemote EMOTE_SHOCK, MYSTRISTAGE_CYNTHIA1, 15
	pause 10
	faceobject MYSTRISTAGE_CYNTHIA1, PLAYER
MystriStageCynthiaSafeguardScript:
	showtext MystriStageCynthiaIntroText
	follow MYSTRISTAGE_CYNTHIA1, PLAYER
	applymovement MYSTRISTAGE_CYNTHIA1, MystriStageMovementData_CynthiaStepsUp
	stopfollow
	turnobject MYSTRISTAGE_CYNTHIA1, LEFT
	turnobject PLAYER, RIGHT
	showtext MystriStageCynthiaSpeechText
	showemote EMOTE_SHOCK, MYSTRISTAGE_CYNTHIA1, 15
	showtext MystriStageCynthiaLeadText2
	pause 10
	appear MYSTRISTAGE_CYNTHIA2
	disappear MYSTRISTAGE_CYNTHIA1
	setlasttalked MYSTRISTAGE_CYNTHIA2
	setevent EVENT_LISTENED_TO_CYNTHIA_INTRO
	setscene SCENE_MYSTRISTAGE_NOOP
	; fallthrough

MystriStageCynthiaScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_CYNTHIA
	iftruefwd MystriStageBeatCynthiaScript
	writetext MystriStageCynthiaIdeaText
	waitbutton
	checkevent EVENT_BEAT_ELITE_FOUR
	iffalse_jumpopenedtext MystriStageCynthiaNotNowText
	writetext MystriStageCynthiaChallengeText
	yesorno
	iffalse_jumpopenedtext MystriStageCynthiaNoText
	writetext MystriStageCynthiaYesText
	waitbutton
	closetext
	winlosstext MystriStageCynthiaWinText, 0
	setlasttalked MYSTRISTAGE_CYNTHIA2
	loadtrainer CYNTHIA, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_CYNTHIA
	opentext
MystriStageBeatCynthiaScript:
	checkevent EVENT_GOT_WISE_GLASSES_FROM_CYNTHIA
	iftrue_jumpopenedtext MystriStageCynthiaFinalText
	writetext MystriStageCynthiaItemText
	waitbutton
	verbosegiveitem WISE_GLASSES, iffalse_endtext
	setevent EVENT_GOT_WISE_GLASSES_FROM_CYNTHIA
	writetext MystriStageCynthiaAfterText
	waitbutton
	closetext
	pause 15
	showemote EMOTE_SHOCK, MYSTRISTAGE_CYNTHIA2, 15
	special Special_FadeOutMusic
	pause 15
	special Special_FadeBlackQuickly
	special Special_ReloadSpritesNoPalettes
	pause 15
	playsound SFX_UNKNOWN_60
	waitsfx
	pause 20
	playsound SFX_METRONOME
	waitsfx
	special Special_FadeInQuickly
	pause 10
	special Special_FadeBlackQuickly
	special Special_ReloadSpritesNoPalettes
	playsound SFX_PROTECT
	waitsfx
	special Special_FadeInQuickly
	pause 10
	special Special_FadeBlackQuickly
	special Special_ReloadSpritesNoPalettes
	pause 20
	playsound SFX_EGG_HATCH
	waitsfx
	appear MYSTRISTAGE_EGG
	faceplayer
	pause 30
	special RestartMapMusic
	special Special_FadeInQuickly
	pause 20
	turnobject MYSTRISTAGE_CYNTHIA2, DOWN
	pause 40
	jumpthistextfaceplayer

	text "Cynthia: Could it be… a"
	line "Digi-egg?"

	para "Did we just witness the very"
	line "moment a Digi-egg was brought"

	para "to this world?"

	para "A moment no one has ever"
	line "seen?"
	done

MystriStageEggScript:
	special GiveMystriEgg
	iffalse_jumptext MystriStageNoRoomText
	disappear MYSTRISTAGE_EGG
	opentext
	writetext MystriStageEggText
	playsound SFX_KEY_ITEM
	waitsfx
	ifequalfwd 1, .InParty
	special Special_CurBoxFullCheck
	iffalsefwd .BoxNotFull
	farwritetext _CurBoxFullText
.BoxNotFull
	special GetCurBoxName
	farwritetext _EggSentToPCText
.InParty
	waitendtext

MystriStageCynthiaIntroText:
	text "My name is Cynthia. I am a"
	line "#mon trainer."

	para "And you are?"

	para "…I see. The power of the Unown"
	line "brought you here."
	done

MystriStageCynthiaSpeechText:
	text "Cynthia: These are the"
	line "Sinjoh Ruins."

	para "A long time ago…"

	para "people came from Sinnoh, my"
	line "home region, to live here."

	para "They must have longed"
	line "for home,"

	para "and built this temple to honor"
	line "their traditions."

	para "We are standing on the"
	line "Mystri Stage."

	para "People once celebrated here"
	line "with music and dance."

	para "Cynthia: I study myths about"
	line "ancient sites"

	para "like the Sinjoh Ruins."

	para "One claims that this stage"
	line "is imbued"

	para "with the power of creation."

	para "It speaks of when “the"
	line "lead enters"

	para "the Mystri Stage at last…”"
	done

MystriStageCynthiaLeadText2:
	text "Cynthia: What?"

	para "You read that phrase in the"
	line "Ruins of Alph?"

	para "That is very intriguing."

	para "Could “the lead” be a #mon?"
	line "Or a person?"
	done

MystriStageCynthiaIdeaText:
	text "Cynthia: …I have an idea. Call it"
	line "a trainer's intuition."

	para "When you and I battle on this"
	line "stage, something will happen."
	done

MystriStageCynthiaNotNowText:
	text "Cynthia: But I don't think we"
	line "should battle now."

	para "You aren't ready."

	para "Come back when you've beaten"
	line "the Elite Four."
	done

MystriStageCynthiaChallengeText:
	text "Cynthia: Are you prepared to be"
	line "my opponent?"
	done

MystriStageCynthiaNoText:
	text "Cynthia: Come back when"
	line "you're ready."
	done

MystriStageCynthiaYesText:
	text "Cynthia: Before I send out"
	line "my #mon,"

	para "my heart always begins to race…"
	done

MystriStageCynthiaWinText:
	text "I can't remember the last time I"
	line "was outclassed like this!"
	done

MystriStageCynthiaItemText:
	text "Cynthia: That was beyond"
	line "my expectation!"

	para "What an exceptional battle!"

	para "Please take this item."

	para "I believe you will know how to"
	line "use it well."
	done

MystriStageCynthiaAfterText:
	text "Cynthia: But did our battle"
	line "affect the Mystri Stage?"
	done


MystriStageCynthiaFinalText:
	text "Cynthia: A Digi-egg is the cradle"
	line "of every being."

	para "The planet itself is a Digi-egg"
	line "in a sense…"

	para "Life that comes from a Digi-egg"
	line "will come to an end in due"
	cont "course…"

	para "to begin anew…"
	done

MystriStageEggText:
	text "<PLAYER> found a mysterious"
	line "Digi-egg!"
	done

MystriStageNoRoomText:
	text "You don't have room for this,"
	line "even in your Box!"
	done

MystriStageMovementData_CynthiaStepsUp:
	step_up
	step_up
	step_up
	step_right
	step_end
