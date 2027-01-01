Route22_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  4, POKEMON_LEAGUE_GATE, 1
	warp_event  4,  5, POKEMON_LEAGUE_GATE, 2

	def_coord_events

	def_bg_events
	bg_event  7,  7, BGEVENT_JUMPTEXT, VictoryRoadEntranceSignText
	bg_event 23, 11, BGEVENT_JUMPTEXT, Route22AdvancedTipsSignText

	def_object_events
	object_event 20, 11, SPRITE_KUKUI, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, KukuiScript, -1
	object_event 28,  2, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route22CooltrainerfText, -1

	object_const_def
	const ROUTE22_KUKUI

KukuiScript:
	checkevent EVENT_BEAT_KUKUI
	iftrue_jumptextfaceplayer .AfterText
	faceplayer
	opentext
	checkevent EVENT_INTRODUCED_KUKUI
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
	setevent EVENT_INTRODUCED_KUKUI
	winlosstext .BeatenText, 0
	setlasttalked ROUTE22_KUKUI
	checkevent EVENT_BEAT_ELITE_FOUR_AGAIN
	iftruefwd .Rematch
	loadtrainer KUKUI, 1
	sjumpfwd .StartBattle
.Rematch
	loadtrainer KUKUI, 2
.StartBattle
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_KUKUI
	jumpthistext

.AfterText:
	text "Amazing! I went right at you,"
	line "and you still won!"

	para "No wonder you're the Champion!"

	para "I need to train harder before"
	line "I'm ready for the League."

	para "And when I do, I'll battle you"
	line "again! Woo!"
	done

.IntroText:
	text "Hey there!"
	line "The name's Kukui."

	para "So, you go by <PLAYER>? 10-4,"
	line "good buddy!"

	para "I'm from the far-off region"
	line "of Alola!"

	para "But we don't have a #mon"
	line "League,"

	para "so I came to Kanto to battle the"
	line "Elite Four here, yeah!"

	para "Huh? You're the new Champion?"

	para "Woo, no wonder you look"
	line "so stylin'!"

	para "My team and I feel ready."

	para "How about we skip the League"
	line "and challenge you right now?"
	done

.RematchText:
	text "Hey there, <PLAYER>!"

	para "I've been training hard since our"
	line "last battle, yeah!"

	para "You look like you got stronger"
	line "too!"

	para "Say, how about a rematch?"
	done

.SeenText:
	text "Let's have a battle worthy of"
	line "this moment!"
	done

.BeatenText:
	text "I couldn't win even though I"
	line "went all out…"
	done

.RefusedText:
	text "Totally focused on your own"
	line "quest, yeah?"

	para "I respect that!"
	done

Route22CooltrainerfText:
	text "The name “Kanto” means “east"
	line "of the barrier.”"

	para "I suppose the barrier must"
	line "be Mt.Silver."
	done

VictoryRoadEntranceSignText:
	text "Route 22"

	para "#mon League Reception Gate"
	done

Route22AdvancedTipsSignText:
	text "Advanced Tips!"

	para "Starting a New Game+ will keep"
	line "your previous game's money,"

	para "Battle Points, and any #mon"
	line "stored in the PC!"
	done
