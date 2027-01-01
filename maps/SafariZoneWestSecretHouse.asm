SafariZoneWestSecretHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, SAFARI_ZONE_WEST, 8
	warp_event  3,  7, SAFARI_ZONE_WEST, 8

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  4, SPRITE_FLANNERY, SPRITEMOVEDATA_WANDER, 1, 2, -1, 0, OBJECTTYPE_SCRIPT, 0, SafariZoneWestSecretHouseFlanneryScript, -1

	object_const_def
	const SAFARIZONEWESTSECRETHOUSE_FLANNERY

SafariZoneWestSecretHouseFlanneryScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_FLANNERY
	iftruefwd .Beaten
	checkevent EVENT_INTRODUCED_FLANNERY
	iftruefwd .Introduced
	writetext .IntroText
	sjumpfwd .Question
.Introduced
	writetext .RematchText
.Question
	yesorno
	iffalsefwd .Refused
	writetext .SeenText
	waitbutton
	closetext
	winlosstext .BeatenText, 0
	setlasttalked SAFARIZONEWESTSECRETHOUSE_FLANNERY
	checkevent EVENT_BEAT_ELITE_FOUR_AGAIN
	iftruefwd .Rematch
	loadtrainer FLANNERY, 1
	sjumpfwd .StartBattle
.Rematch
	loadtrainer FLANNERY, 2
.StartBattle
	startbattle
	reloadmapafterbattle
	setevent EVENT_INTRODUCED_FLANNERY
	setevent EVENT_BEAT_FLANNERY
	opentext
.Beaten:
	jumpopenedtext .AfterText

.Refused:
	jumpopenedtext .RefusedText

.IntroText:
	text "Hi there!"

	para "Good to see someone else"
	line "exploring this place!"

	para "I am Flannery."

	para "I'm from the Hoenn region, so I"
	line "like humidity and hot springs."

	para "The Safari Zone feels like home!"

	para "Let's exchange superhot moves"
	line "in a battle!"
	done

.RematchText:
	text "Hi there, <PLAYER>!"

	para "Good to see you again!"

	para "Losing a match isn't going to"
	line "deflate me."

	para "Let's exchange superhot moves"
	line "in another battle!"
	done

.SeenText:
	text "I'm going to demonstrate the hot"
	line "moves I honed close"

	para "to a volcano!"
	done

.BeatenText:
	text "Whew! On the verge of eruption!"
	done

.AfterText:
	text "I lost the match, but I'm"
	line "completely satisfied."

	para "It's not often I get to enjoy a"
	line "battle this heated."

	para "Let's have another one like"
	line "this sometime!"
	done

.RefusedText:
	text "OK then… Uh…"
	line "Don't be shy about it if"
	cont "you return!"
	done
