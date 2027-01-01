IcePathB3F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  5, ICE_PATH_B2F_MAHOGANY_SIDE, 2
	warp_event 15,  5, ICE_PATH_B2F_BLACKTHORN_SIDE, 2

	def_coord_events

	def_bg_events
	bg_event 16,  3, BGEVENT_JUMPTEXT, Text_IcePathB3FIceRock

	def_object_events
	object_event 10,  3, SPRITE_LORELEI, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, LoreleiScript, -1
	itemball_event  5,  7, NEVERMELTICE, 1, EVENT_ICE_PATH_B3F_NEVERMELTICE
	smashrock_event  6, 6

	object_const_def
	const ICEPATHB3F_LORELEI

LoreleiScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_ELITE_FOUR
	iftruefwd LoreleiRematchScript
	checkevent EVENT_BEAT_LORELEI
	iftruefwd LoreleiAfterScript
	checkevent EVENT_INTRODUCED_LORELEI
	iftruefwd LoreleiAfterIntroScript
	writetext LoreleiIntroText
	waitbutton
	setevent EVENT_INTRODUCED_LORELEI
LoreleiAfterIntroScript:
	writetext LoreleiAfterIntroText
	yesorno
	iffalse_jumpopenedtext LoreleiNoBattleText
	writetext LoreleiSeenText
	waitbutton
	closetext
	winlosstext LoreleiBeatenText, 0
	setlasttalked ICEPATHB3F_LORELEI
	loadtrainer LORELEI, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_LORELEI
	opentext
	writetext LoreleiRewardText
	promptbutton
	verbosegiveitem ICY_ROCK, iffalsefwd LoreleiAfterScript
	setevent EVENT_GOT_ICY_ROCK_FROM_LORELEI
LoreleiAfterScript:
	readvar VAR_BADGES
	ifequalfwd NUM_JOHTO_BADGES, .AllEightBadges
	writetext LoreleiOneMoreBadgeText
	sjumpfwd .Finish

.AllEightBadges:
	writetext LoreleiAllBadgesText
.Finish
	promptbutton
	jumpthisopenedtext

	text "If you do beat them, meet me"
	line "here for a rematch."
	done

LoreleiRematchScript:
	checkevent EVENT_BEAT_LORELEI_AGAIN
	iffalsefwd .DoRematch
	checkevent EVENT_GOT_ICY_ROCK_FROM_LORELEI
	iftrue_jumpopenedtext LoreleiRematchAfterText
	opentext
	sjumpfwd LoreleiGiveIcyRock
.DoRematch:
	checkevent EVENT_INTRODUCED_LORELEI
	iftruefwd LoreleiReintroductionScript
	writetext LoreleiIntroText
	waitbutton
	setevent EVENT_INTRODUCED_LORELEI
LoreleiAfterRematchIntroScript:
	writetext LoreleiRematchSeenText
	waitbutton
	closetext
	winlosstext LoreleiRematchBeatenText, 0
	setlasttalked ICEPATHB3F_LORELEI
	loadtrainer LORELEI, 3
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_LORELEI_AGAIN
	opentext
	checkevent EVENT_GOT_ICY_ROCK_FROM_LORELEI
	iftrue_jumpopenedtext LoreleiRematchAfterText
LoreleiGiveIcyRock:
	writetext LoreleiRewardText
	promptbutton
	verbosegiveitem ICY_ROCK, iffalse_jumpopenedtext LoreleiRematchAfterText
	setevent EVENT_GOT_ICY_ROCK_FROM_LORELEI
	jumpthisopenedtext

LoreleiRematchAfterText:
	text "Your journey isn't over,"
	line "you know."

	para "You can earn more Badges"
	line "in Kanto,"

	para "catch new species of #mon,"
	line "improve yourself and your team."

	para "Becoming a #mon master is a"
	line "life's work."
	done

LoreleiReintroductionScript:
	writetext LoreleiRematchIntroAgainText
	waitbutton
	sjump LoreleiAfterRematchIntroScript

Text_IcePathB3FIceRock:
	text "The boulder is coated with ice."

	para "It is bone-chilling to touch."
	done

LoreleiIntroText:
	text "Lorelei: Hello there, trainer."
	line "I am Lorelei."

	para "See that icy rock over there?"

	para "It emits an energy I've never"
	line "seen in Kanto."

	para "As an expert on Ice-type"
	line "#mon, I had to investigate it."

	para "And what are you doing here?"
	done

LoreleiAfterIntroText:
	text "Lorelei: You're taking the"
	line "#mon League challenge."

	para "I see."
	line "How ironic."

	para "Why don't I test your skill?"
	done

LoreleiNoBattleText:
	text "If you can't face me,"

	para "you'll never be able to beat"
	line "the Champion."
	done

LoreleiSeenText:
	text "Hahaha! Get ready to be"
	line "frozen solid!"
	done

LoreleiBeatenText:
	text "You're better than I thought!"
	done

LoreleiRewardText:
	text "You know how to handle"
	line "Ice-type #mon."

	para "Then you can use this item."
	done

LoreleiRematchIntroAgainText:
	text "Lorelei: Hello again, <PLAYER>."
	done

LoreleiRematchSeenText:
	text "So you battled the Elite Four?"

	para "I hope you took Karen down"
	line "a peg."

	para "…………You're the new Champion."
	line "I'm impressed."

	para "Then I won't have to hold back!"
	done

LoreleiRematchBeatenText:
	text "As expected of the Champion!"
	done

LoreleiOneMoreBadgeText:
	text "Go on ahead."

	para "You can challenge the #mon"
	line "League with one more Badge."
	done

LoreleiAllBadgesText:
	text "Go on ahead."

	para "You have enough Badges to"
	line "challenge the #mon League."
	done
