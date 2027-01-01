GiovannisCave_MapScriptHeader:
	def_scene_scripts
	scene_script DoNothingScript, SCENE_GIOVANNISCAVE_NOOP
	scene_script GiovannisCavePastBattleScene, SCENE_GIOVANNISCAVE_PAST_GIOVANNI

	def_callbacks

	def_warp_events
	warp_event  5,  7, TOHJO_FALLS, 3

	def_coord_events

	def_bg_events
	bg_event  5,  2, BGEVENT_READ, GiovannisCaveRadioScript
	bg_event  2,  6, BGEVENT_ITEM + BERSERK_GENE, EVENT_GIOVANNIS_CAVE_HIDDEN_BERSERK_GENE

	def_object_events
	object_event  5,  6, SPRITE_CELEBI, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_GIOVANNIS_CAVE_CELEBI
	object_event  4,  5, SPRITE_LYRA, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_GIOVANNIS_CAVE_LYRA
	object_event  5,  3, SPRITE_GIOVANNI, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_GIOVANNIS_CAVE_GIOVANNI
	smashrock_event  3,  6
	smashrock_event  6,  2

	object_const_def
	const GIOVANNISCAVE_CELEBI
	const GIOVANNISCAVE_LYRA
	const GIOVANNISCAVE_GIOVANNI

GiovannisCavePastBattleScene:
	sdefer .Script
	end

.Script:
	pause 30
	turnobject PLAYER, UP
	turnobject GIOVANNISCAVE_LYRA, UP
	showemote EMOTE_SHOCK, GIOVANNISCAVE_GIOVANNI, 15
	turnobject GIOVANNISCAVE_GIOVANNI, DOWN
	showtext GiovannisCaveGiovanniIntroText
	applyonemovement GIOVANNISCAVE_GIOVANNI, slow_step_down
	showtext GiovannisCaveGiovanniMemoriesText
	turnobject GIOVANNISCAVE_LYRA, RIGHT
	showtext GiovannisCaveLyraQuestionsText
	showemote EMOTE_SHOCK, GIOVANNISCAVE_LYRA, 15
	showtext GiovannisCaveLyraRecognizesGiovanniText
	playmusic MUSIC_ROCKET_OVERTURE
	turnobject GIOVANNISCAVE_LYRA, UP
	turnobject GIOVANNISCAVE_GIOVANNI, UP
	showtext GiovannisCaveBroadcastText
	turnobject GIOVANNISCAVE_GIOVANNI, DOWN
	showtext GiovannisCaveGiovanniIMustGoText
	setmapscene GIOVANNIS_CAVE, SCENE_GIOVANNISCAVE_NOOP
	clearevent EVENT_TIME_TRAVELING
	winlosstext GiovannisCaveGiovanniBeatenText, 0
	setlasttalked GIOVANNISCAVE_GIOVANNI
	loadtrainer GIOVANNI, GIOVANNI2
	startbattle
	reloadmapafterbattle
	setevent EVENT_TIME_TRAVELING
	applymovement GIOVANNISCAVE_GIOVANNI, GiovannisCave_GiovanniStepsBackMovementData
	showtext GiovannisCaveGiovanniAfterText
	applymovement GIOVANNISCAVE_GIOVANNI, GiovannisCave_GiovanniLeavesMovementData
	playsound SFX_ENTER_DOOR
	disappear GIOVANNISCAVE_GIOVANNI
	waitsfx
	turnobject PLAYER, DOWN
	turnobject GIOVANNISCAVE_LYRA, DOWN
	showtext GiovannisCaveBroadcastAfterText
	applyonemovement GIOVANNISCAVE_LYRA, slow_step_down
	showtext GiovannisCaveLyraFeelsSorryText
	playsound SFX_GAME_FREAK_LOGO_GS
	special FadeOutPalettes
	special LoadMapPalettes
	pause 30
	special FadeInPalettes_EnableDynNoApply
	waitsfx
	showemote EMOTE_SHOCK, PLAYER, 15
	applymovement PLAYER, GiovannisCave_PlayerStepsAsideMovementData
	applymovement GIOVANNISCAVE_LYRA, GiovannisCave_LyraLooksAroundMovementData
	showtext GiovannisCaveLyraWantsToLeaveText
	playsound SFX_PROTECT
	applymovement GIOVANNISCAVE_CELEBI, GiovannisCave_CelebiFloatsMovementData
	waitsfx
	playsound SFX_GAME_FREAK_LOGO_GS
	special FadeOutPalettes
	pause 30
	waitsfx
	disappear GIOVANNISCAVE_CELEBI
	disappear GIOVANNISCAVE_LYRA
	warp CINNABAR_LAB, 30, 16
	end

GiovannisCaveRadioScript:
	checkevent EVENT_TIME_TRAVEL_FINISHED
	iftrue_jumptext GiovannisCaveRadioAfterTimeTravelText
	jumpthistext

	text "There is a radio that no"
	line "longer works…"
	done

GiovannisCaveRadioAfterTimeTravelText:
	text "You cannot turn on the radio."

	para "Giovanni must have left"
	line "it here…"
	done

GiovannisCave_GiovanniStepsBackMovementData:
	turn_head_down
	fix_facing
	slow_step_up
	remove_fixed_facing
	slow_step_right
	step_end

GiovannisCave_GiovanniLeavesMovementData:
	step_down
	step_down
	step_down
	step_down
	step_left
	turn_head_down
	step_end

GiovannisCave_PlayerStepsAsideMovementData:
	turn_head_left
	fix_facing
	slow_step_right
	remove_fixed_facing
	step_end

GiovannisCave_LyraLooksAroundMovementData:
	turn_head_left
	step_sleep_8
	step_sleep_8
	step_sleep_8
	turn_head_right
	step_end

GiovannisCave_CelebiFloatsMovementData:
	turn_head_down
	fix_facing
	slow_step_up
	slow_step_up
	slow_step_up
	remove_fixed_facing
	step_end

GiovannisCaveGiovanniIntroText:
	text "…"

	para "I don't know why you came here,"
	line "but I have to warn you"

	para "that this is no place for kids"
	line "like you."

	para "Lyra: Huh? That's the guy we"
	line "just saw arguing with that boy!"
	done

GiovannisCaveGiovanniMemoriesText:
	text "You have a certain look…"

	para "I remember you!"

	para "That kid three years ago kept"
	line "ruining our plans,"

	para "but you caused all our problems"
	line "in the first place!"

	para "…"

	para "I'm on my way to Goldenrod City"
	line "to answer the call"

	para "and join my team."

	para "Are you going to get in my"
	line "way again?"
	done

GiovannisCaveLyraQuestionsText:
	text "Lyra: Three years ago…?"
	line "Goldenrod City…?"
	done

GiovannisCaveLyraRecognizesGiovanniText:
	text "This is who Team Rocket was"
	line "trying to reach!"

	para "Their boss, Giovanni!"

	para "<PLAYER>, when did you meet"
	line "Giovanni before…?"
	done

GiovannisCaveBroadcastText:
	text "“… …Ahem, we are Team Rocket!"
	line "After three years of"
	cont "preparation, we have risen"
	cont "again from the ashes! Giovanni!"
	cont "Can you hear? We did it! Where"
	cont "is our boss? Is he listening?”"

	para "Lyra: Team Rocket has occupied"
	line "the Radio Tower right now…"

	para "You're there, but you're"
	line "also here…"
	done

GiovannisCaveGiovanniIMustGoText:
	text "Giovanni: My old associates"
	line "need me…"

	para "We will not repeat the failure of"
	line "three years ago!"

	para "Team Rocket will be born again!"

	para "Lyra: Hah!"
	line "<PLAYER> already stopped you!"
	cont "…Will stop you."

	para "Will have stopped you…?"

	para "…Traveling through time"
	line "is confusing!"

	para "Giovanni: Enough chatter! Get"
	line "out of my way!"
	done

GiovannisCaveGiovanniBeatenText:
	text "What in the world are you?"
	done

GiovannisCaveGiovanniAfterText:
	text "Giovanni: How is this"
	line "possible…?"

	para "The past three years have been"
	line "a waste…?"

	para "How can a kid like you manage"

	para "to destroy my dream once"
	line "again?"
	done

GiovannisCaveBroadcastAfterText:
	text "“… …Hey! Where has Giovanni"
	line "gone?"
	cont "I wonder if he is listening to"
	cont "our broadcast… …”"
	done

GiovannisCaveLyraFeelsSorryText:
	text "Lyra: They keep calling for"
	line "their boss."

	para "I feel sorry they don't know he's"
	line "not coming."

	para "But right now, <PLAYER>, you"
	line "must be defeating them!"
	done

GiovannisCaveLyraWantsToLeaveText:
	text "Lyra: Not again…! I've had"
	line "enough!"

	para "Please let us go back to"
	line "our time!"
	done
