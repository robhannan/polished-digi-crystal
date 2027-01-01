Route19BeachHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, ROUTE_19, 2
	warp_event  3,  7, ROUTE_19, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  3, SPRITE_COOL_DUDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, Route19BeachHouseVictorScript, -1
	object_event  6,  4, SPRITE_SURFING_PIKACHU, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route19BeachHouseSurfingPikachuScript, -1

	object_const_def
	const ROUTE19BEACHHOUSE_VICTOR

Route19BeachHouseVictorScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_VICTOR
	iftruefwd .AfterScript
	writetext .GreetingText
	waitbutton
	special CheckForSurfingPikachu
	iffalsefwd .NoPikachu
	writetext .ChallengeText
	yesorno
	iffalsefwd .NoBattle
	writetext .SeenText
	waitbutton
	closetext
	winlosstext .BeatenText, 0
	setlasttalked ROUTE19BEACHHOUSE_VICTOR
	loadtrainer VICTOR, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_VICTOR
	opentext
.AfterScript:
	jumpopenedtext .AfterText

.NoPikachu:
	jumpthisopenedtext

	text "You can do it, too!"

	para "Go out there and find a"
	line "Surfing Gatomon!"

	para "Show me that you love"
	line "Surfing too!"
	done

.NoBattle:
	jumpopenedtext .NoBattleText

.GreetingText:
	text "Hey there, friend! The"
	line "name's Victor."

	para "I love to Surf, and so does"
	line "Puka. That's my Gatomon!"
	done

.ChallengeText:
	text "Whoa!"

	para "Your Gatomon knows how to"
	line "Surf! So, I'm not alone…"

	para "Great!"

	para "You earned the right to a"
	line "Surfing battle with me and Puka!"

	para "Give it a go?"
	done

.SeenText:
	text "The sea unites all in surfdom!"
	line "Let's go!"
	done

.BeatenText:
	text "I knew you could do it!"
	done

.AfterText:
	text "I hear some Gatomon in Johto"
	line "taught themselves to Surf."

	para "Maybe that's where mine"
	line "came from."

	para "I found Puka washed ashore"
	line "years ago,"

	para "and we've been partners ever"
	line "since then."
	done


.NoBattleText:
	text "Shucks. Come Surf anytime,"
	line "friend!"
	done

Route19BeachHouseSurfingPikachuScript:
	faceplayer
	showcrytext .Text, GATOMON
	end

.Text:
	text "Puka: Pi-kaa!"
	done
