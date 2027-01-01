ShamoutiTouristCenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, SHAMOUTI_ISLAND, 4
	warp_event  3,  7, SHAMOUTI_ISLAND, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  4, SPRITE_LARRY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, LarryScript, -1

	object_const_def
	const SHAMOUTITOURISTCENTER_LARRY

LarryScript:
	faceplayer
	checkevent EVENT_BEAT_LARRY
	iftruefwd .After
	opentext
	checkevent EVENT_INTRODUCED_LARRY
	iftruefwd .Introduced
	writetext .IntroText
	sjumpfwd .Question
.Introduced
	writetext .RematchText
.Question
	yesorno
	iffalse_jumpopenedtext .RefusedText
	writetext .SeenText
	waitbutton
	closetext
	setevent EVENT_INTRODUCED_LARRY
	winlosstext .BeatenText, 0
	setlasttalked SHAMOUTITOURISTCENTER_LARRY
	checkevent EVENT_BEAT_ELITE_FOUR_AGAIN
	iftruefwd .Rematch
	loadtrainer LARRY, 1
	sjumpfwd .StartBattle
.Rematch
	loadtrainer LARRY, 2
.StartBattle
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_LARRY
.After
	opentext
	checkevent EVENT_GOT_SWEET_HONEY_FROM_LARRY
	iftruefwd .Done
	writetext .RewardText
	promptbutton
	verbosegiveitem SWEET_HONEY, iffalse_endtext
	setevent EVENT_GOT_SWEET_HONEY_FROM_LARRY
.Done
	jumpthisopenedtext

	text "Now, I'd better get back to work."

	para "If you'll excuse me."
	done

.RewardText:
	text "For me,"

	para "the best part of traveling is"
	line "trying out the local dishes."

	para "The restaurant nearby makes a"

	para "decadent dessert"
if DEF(FAITHFUL)
	line "with Honey."
else
	line "with Sweet Honey."
endc

	para "Let me share some with you."
	done

.IntroText:
	text "Hello."
	line "I'm Larry."

	para "My boss sent me out here"
	line "on business,"

	para "but I may as well enjoy myself"
	line "while I'm at it."

	para "I just ate at the Oasis"
	line "Restaurant in the hotel."

	para "It whet my appetite for an even"
	line "stronger battle."

	para "Care to join me?"
	done

.RematchText:
	text "Hello again, <PLAYER>."

	para "You already faced me,"

	para "so I doubt this will leave much"
	line "of an impression on you."

	para "In any case, shall we get"
	line "started?"
	done

.SeenText:
	text "I, Larry, will be at your service."
	done

.BeatenText:
	text "Well, I've had my fill…"
	done

.RefusedText:
	text "Maybe another time when our"
	line "schedules align."
	done
