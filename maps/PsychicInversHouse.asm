PsychicInversHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, ROUTE_16_WEST, 1
	warp_event  3,  7, ROUTE_16_WEST, 1

	def_coord_events

	def_bg_events
	bg_event  7,  1, BGEVENT_JUMPSTD, difficultbookshelf

	def_object_events
	object_event  2,  2, SPRITE_PSYCHIC, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, PsychicInverScript, -1
	object_event  6,  3, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PsychicInversHouseHexManiacText, -1

	object_const_def
	const PSYCHICINVERSHOUSE_INVER

PsychicInverScript:
	checkflag ENGINE_FOUGHT_PSYCHIC_INVER
	iftrue_jumptextfaceplayer PsychicInverTomorrowText
	faceplayer
	opentext
	writetext PsychicInverGreetingText
	yesorno
	iffalse_jumpopenedtext PsychicInverNoText
	writetext PsychicInverYesText
	waitbutton
	closetext
	setflag ENGINE_FOUGHT_PSYCHIC_INVER
	winlosstext PsychicInverBeatenText, 0
	setlasttalked PSYCHICINVERSHOUSE_INVER
	special PickPsychicInverParty
	loadtrainer INVER, 1
	loadvar VAR_BATTLETYPE, BATTLETYPE_INVERSE
	startbattle
	reloadmapafterbattle
	opentext
	readmem wInverseBattleScore
	ifequalfwd 0, .Score0
	ifgreater 127, .Score0 ; negative
	ifless 4, .Score1_3
	ifless 7, .Score4_6
	ifless 10, .Score7_9
	writetext InverseBattle10PointRewardText
	setval RARE_CANDY
.Reward
	waitbutton
	writetext PsychicInverRewardText
.GiveReward
	promptbutton
	; The daily reward is forfeited if the Bag is full.
	verbosegiveitem_unsafe ITEM_FROM_MEM
	endtext

.Score0
	writetext InverseBattle0PointRewardText
	waitbutton
	writetext PsychicInverZeroRewardText
	setval ORAN_BERRY
	sjump .GiveReward

.Score1_3
	writetext InverseBattle1_3PointRewardText
	setval SITRUS_BERRY
	sjump .Reward

.Score4_6
	writetext InverseBattle4_6PointRewardText
	random MARANGABERRY - LUM_BERRY + 1 ; excludes early common berries
	addval LUM_BERRY
	sjump .Reward

.Score7_9
	writetext InverseBattle7_9PointRewardText
	random FAIRYFEATHER - SILK_SCARF + 1 ; items that power up a type
	addval SILK_SCARF
	sjump .Reward

PsychicInverGreetingText:
	text "Oh. I wasn't expecting a visitor"
	line "here. Hmm…"

	para "Shall we have a rather"
	line "strange battle?"

	para "I call this an Inverse Battle!"

	para "What do you think? Would you"
	line "care to try an Inverse Battle?"
	done

PsychicInverNoText:
	text "Oh, I see… That's too bad."

	para "If you change your mind,"
	line "come again."
	done

PsychicInverYesText:
	text "Super effective moves will not"
	line "be very effective, and"
	cont "vice-versa."
	done

PsychicInverBeatenText:
	text "That battle may have tired me"
	line "out even more than my #mon…"
	done

InverseBattle0PointRewardText:
	text "I'm not sure if you understand"
	line "Inverse Battles…"
	done

InverseBattle1_3PointRewardText:
	text "You understand Inverse"
	line "Battles…"
	done

InverseBattle4_6PointRewardText:
	text "You understand Inverse Battles"
	line "pretty well."
	done

InverseBattle7_9PointRewardText:
	text "You understand Inverse"
	line "Battles perfectly!"
	done

InverseBattle10PointRewardText:
	text "You're an expert at Inverse"
	line "Battles."

	para "I'm no match for you."
	done

PsychicInverZeroRewardText:
	text "Still, I'll give you a little"
	line "something, so be sure to come"
	cont "try again!"
	done

PsychicInverRewardText:
	text "I've got a little something for"
	line "an opponent like you!"

	para "Here! Take it!"
	done

PsychicInverTomorrowText:
	text "This strange power that"
	line "reverses type matchups…"

	para "I can't use it very often."

	para "Please come back tomorrow."
	done

PsychicInversHouseHexManiacText:
	text "My brother has a mysterious"
	line "power!"

	para "He can reverse type matchups!"
	line "It's really crazy!"

	para "Super effective and not very"
	line "effective moves get swapped!"
	done
