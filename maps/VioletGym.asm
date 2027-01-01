VioletGym_MapScriptHeader:
	def_scene_scripts
	scene_script VioletGymFalknerAwayScene, SCENE_VIOLETGYM_FALKNER_AWAY
	scene_const SCENE_VIOLETGYM_NOOP

	def_callbacks

	def_warp_events
	warp_event  4, 17, VIOLET_CITY, 2
	warp_event  5, 17, VIOLET_CITY, 2

	def_coord_events

	def_bg_events
	bg_event  3, 15, BGEVENT_READ, VioletGymStatue
	bg_event  6, 15, BGEVENT_READ, VioletGymStatue

	def_object_events
	object_event  4, 15, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_DARK_CAVE_FALKNER
	object_event  5,  2, SPRITE_FALKNER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, VioletGymFalknerScript, EVENT_VIOLET_GYM_FALKNER
	object_event  7,  7, SPRITE_BIRD_KEEPER, SPRITEMOVEDATA_STANDING_LEFT, 0, 2, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerBird_keeperRod, EVENT_VIOLET_GYM_FALKNER
	object_event  2, 11, SPRITE_BIRD_KEEPER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 2, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerBird_keeperAbe, EVENT_VIOLET_GYM_FALKNER
	object_event  7, 15, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, VioletGymGuyScript, EVENT_VIOLET_GYM_FALKNER

	object_const_def
	const VIOLETGYM_GYM_GUY2

VioletGymFalknerAwayScene:
	sdefer .Script
	end

.Script:
	showemote EMOTE_SHOCK, VIOLETGYM_GYM_GUY2, 15
	applyonemovement VIOLETGYM_GYM_GUY2, step_down
	showtext VioletGymGuyFalknerAwayText
	turnobject PLAYER, DOWN
	warpcheck
	warpsound
	newloadmap MAPSETUP_DOOR
	end

VioletGymFalknerScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_FALKNER
	iftruefwd .FightDone
	writetext FalknerIntroText
	waitbutton
	closetext
	winlosstext FalknerWinLossText, 0
	loadtrainer FALKNER, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_FALKNER
	opentext
	givebadge ZEPHYRBADGE, JOHTO_REGION
.FightDone:
	checkevent EVENT_GOT_TM31_ROOST
	iftrue_jumpopenedtext FalknerFightDoneText
	setevent EVENT_BEAT_BIRD_KEEPER_ROD
	setevent EVENT_BEAT_BIRD_KEEPER_ABE
	setmapscene ELMS_LAB, SCENE_ELMSLAB_NOOP
	specialphonecall SPECIALCALL_ASSISTANT
	writetext FalknerZephyrBadgeText
	promptbutton
	verbosegiveitem DIGIMENTAL_LOVE, iffalse_endtext
	writetext FalknerZephyrBadgeText2
	promptbutton
	verbosegivetmhm TM_ROOST
	setevent EVENT_GOT_TM31_ROOST
	jumpthisopenedtext

	text "By using a TM, a #mon will"
	line "instantly learn a new move."

	para "A TM can be used as many times"
	line "as you want."

	para "TM51 contains Roost."

	para "It lands on the ground to"
	line "restore half the max HP."
	done

GenericTrainerBird_keeperRod:
	generictrainer BIRD_KEEPER, ROD, EVENT_BEAT_BIRD_KEEPER_ROD, Bird_keeperRodSeenText, Bird_keeperRodBeatenText

	text "Yolei's skills are for real!"

	para "Don't get cocky just because you"
	line "beat me!"
	done

GenericTrainerBird_keeperAbe:
	generictrainer BIRD_KEEPER, ABE, EVENT_BEAT_BIRD_KEEPER_ABE, Bird_keeperAbeSeenText, Bird_keeperAbeBeatenText

	text "This is pathetic, losing to some"
	line "rookie trainer…"
	done

VioletGymGuyScript:
	checkevent EVENT_BEAT_FALKNER
	iftrue_jumptextfaceplayer VioletGymGuyWinText
	jumpthistextfaceplayer

	text "Hey! I'm no trainer but I can"
	line "give some advice!"

	para "Believe me!"

	para "If you believe, a championship"
	line "dream can come true."

	para "You believe?"
	line "Then listen."

	para "The Flying-type is weak against"
	line "Electric and Ice-type moves."

	para "Keep this in mind."
	done

VioletGymStatue:
	gettrainername FALKNER, 1, STRING_BUFFER_4
	checkflag ENGINE_ZEPHYRBADGE
	iftruefwd .Beaten
	jumpstd gymstatue1
.Beaten:
	readvar VAR_BADGES
	ifgreater 8, .LyraToo
	jumpstd gymstatue2
.LyraToo
	jumpstd gymstatue3

FalknerIntroText:
	text "Hi there! I'm Yolei, the Leader"
	line "of the Violet Gym!"

	para "My family runs a store, so I"
	line "know a good deal when I see"

	para "one."

	para "And you look like a good deal of"
	line "trouble!"

	para "Hawkmon and I have the sky"
	line "covered. Prodigious!"

	para "Let's see what you've got!"
	done

FalknerWinLossText:
	text "Aww! And we were doing so well!"

	para "Oh, fine. You earned it fair and"
	line "square."

	para "Here's the official #mon"
	line "League Zephyr Badge."
	done

FalknerZephyrBadgeText2:
	text "The Digimental of Love! Use it"
	line "on a Hawkmon, and it will Armor"

	para "Digivolve into Halsemon!"

	para "You can have this TM too."
	done

FalknerZephyrBadgeText:
	text "The Zephyr Badge lets you"
	line "command #mon up to <LV>20,"

	para "even traded ones."

	para "And this is from me and"
	line "Hawkmon!"
	done


FalknerFightDoneText:
	text "There are more Gyms in the"
	line "cities and towns ahead."

	para "The next Leader is Cody, in"
	line "Azalea Town. He's the serious"

	para "one!"

	para "Hawkmon and I will keep on"
	line "training!"
	done

Bird_keeperRodSeenText:
	text "The keyword is guts!"

	para "Those here are training night"
	line "and day"

	para "to become bird #mon masters."

	para "Come on!"
	done

Bird_keeperRodBeatenText:
	text "Gaaah!"
	done

Bird_keeperAbeSeenText:
	text "Let me see if you are good"
	line "enough to face Yolei!"
	done

Bird_keeperAbeBeatenText:
	text "This can't be true!"
	done


VioletGymGuyWinText:
	text "Nice battle!"

	para "Keep it up, and you'll be the"
	line "Champ in no time at all!"
	done

VioletGymGuyFalknerAwayText:
	text "Hey! You can't challenge Yolei"
	line "right now."

	para "She's in Dark Cave, calming down"
	line "a Monzaemon that attacked a"

	para "young trainer."

	para "Come back later."
	done
