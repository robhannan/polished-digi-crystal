Route41_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 13, 17, WHIRL_ISLAND_NW, 1
	warp_event 37, 19, WHIRL_ISLAND_NE, 1
	warp_event 13, 37, WHIRL_ISLAND_SW, 1
	warp_event 37, 45, WHIRL_ISLAND_SE, 1

	def_coord_events

	def_bg_events
	bg_event  9, 35, BGEVENT_ITEM + MAX_ETHER, EVENT_ROUTE_41_HIDDEN_MAX_ETHER

	def_object_events
	object_event 57, 14, SPRITE_MARLON, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route41MarlonScript, -1
	object_event 32,  6, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmermCharlie, -1
	object_event 46,  8, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmermGeorge, -1
	object_event 20, 26, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_SPINCOUNTERCLOCKWISE, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmermBerke, -1
	object_event 32, 30, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmermKirk, -1
	object_event 19, 46, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_SPINCOUNTERCLOCKWISE, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmermMathew, -1
	object_event 57, 24, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmermLewis, -1
	object_event 17,  4, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmerfKaylee, -1
	object_event 23, 19, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmerfSusie, -1
	object_event 27, 34, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmerfDenise, -1
	object_event 44, 28, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerSwimmerfKara, -1
	object_event  9, 50, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerSwimmerfWendy, -1
	itemball_event 56, 12, SILVER_LEAF, 1, EVENT_ROUTE_41_SILVER_LEAF
	object_event 70, 20, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_DARK_GREEN, OBJECTTYPE_SCRIPT, 0, ObjectEvent, -1

	object_const_def
	const ROUTE41_MARLON

Route41MarlonScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_MARLON_AGAIN
	iftruefwd .Beaten
	checkevent EVENT_BEAT_MARLON
	iffalsefwd .NotYetBattled
	writetext .RematchText
	sjumpfwd .Battle
.NotYetBattled
	checkevent EVENT_INTRODUCED_MARLON
	iftruefwd .Introduced1
	writetext .IntroText
	waitbutton
	setevent EVENT_INTRODUCED_MARLON
.Introduced1
	writetext .ChallengeText
.Battle
	yesorno
	iffalse_jumpopenedtext .RefusedText
	writetext .SeenText
	waitbutton
	closetext
	winlosstext .BeatenText, 0
	setlasttalked ROUTE41_MARLON
	checkevent EVENT_BEAT_ELITE_FOUR_AGAIN
	iftruefwd .Rematch2
	checkevent EVENT_BEAT_ELITE_FOUR
	iftruefwd .Rematch1
	loadtrainer MARLON, 1
	sjumpfwd .StartBattle
.Rematch1
	loadtrainer MARLON, 2
	sjumpfwd .StartBattle
.Rematch2
	loadtrainer MARLON, 3
.StartBattle
	startbattle
	reloadmapafterbattle
	opentext
.Beaten:
	writetext .AfterText
	waitbutton
	closetext
	setevent EVENT_BEAT_MARLON
	setevent EVENT_BEAT_MARLON_AGAIN
	end

.IntroText:
	text "Marlon: Uihaa!"

	para "Sup, so you're <PLAYER>!"

	para "The name's Marlon, man of"
	line "the sea!"

	para "Me 'n' my #mon swam here"
	line "from the Unova region!"
	done

.ChallengeText:
	text "You look strong! Shoots!"

	para "We should totally have a battle!"
	done

.RematchText:
	text "Ohoho! 'Sup, <PLAYER>!"

	para "So I'm facing you again!"

	para "You're gonna get swept away,"
	line "fo' sho'!"
	done

.RefusedText:
	text "Aw, man!"
	done

.SeenText:
	text "Right on, let's roll!"
	done

.BeatenText:
	text "You totally rocked that!"

	para "You got this Trainer thing"
	line "down!"
	done

.AfterText:
	text "You don't just look strong,"
	line "you're strong fo' reals!"

	para "Eh, I was swept away, too!"
	done

GenericTrainerSwimmerfKaylee:
	generictrainer SWIMMERF, KAYLEE, EVENT_BEAT_SWIMMERF_KAYLEE, SwimmerfKayleeSeenText, SwimmerfKayleeBeatenText

	text "There's supposed to be a big"
	line "#mon deep beneath Whirl"
	cont "Islands."

	para "I wonder what it could be?"
	done

GenericTrainerSwimmerfSusie:
	generictrainer SWIMMERF, SUSIE, EVENT_BEAT_SWIMMERF_SUSIE, SwimmerfSusieSeenText, SwimmerfSusieBeatenText

	text "Wasn't there a hit song about a"
	line "boy riding a Seadramon?"
	done

GenericTrainerSwimmerfDenise:
	generictrainer SWIMMERF, DENISE, EVENT_BEAT_SWIMMERF_DENISE, SwimmerfDeniseSeenText, SwimmerfDeniseBeatenText

	text "A sunburn is the worst for skin."

	para "But I don't use a sunblock."

	para "I won't pollute the water."
	done

GenericTrainerSwimmerfKara:
	generictrainer SWIMMERF, KARA, EVENT_BEAT_SWIMMERF_KARA, SwimmerfKaraSeenText, SwimmerfKaraBeatenText

	text "I heard roars from deep inside"
	line "the Islands."
	done

GenericTrainerSwimmerfWendy:
	generictrainer SWIMMERF, WENDY, EVENT_BEAT_SWIMMERF_WENDY, SwimmerfWendySeenText, SwimmerfWendyBeatenText

	text "The clusters of Staryu light up"
	line "at the same time."

	para "It's so beautiful, it's scary."
	done

GenericTrainerSwimmermCharlie:
	generictrainer SWIMMERM, CHARLIE, EVENT_BEAT_SWIMMERM_CHARLIE, SwimmermCharlieSeenText, SwimmermCharlieBeatenText

	text "Isn't it relaxing just floating"
	line "like this?"
	done

GenericTrainerSwimmermGeorge:
	generictrainer SWIMMERM, GEORGE, EVENT_BEAT_SWIMMERM_GEORGE, SwimmermGeorgeSeenText, SwimmermGeorgeBeatenText

	text "It's so far to Cianwood."

	para "But it's no easy return trip to"
	line "Olivine either."

	para "What should I do?"
	done

GenericTrainerSwimmermBerke:
	generictrainer SWIMMERM, BERKE, EVENT_BEAT_SWIMMERM_BERKE, SwimmermBerkeSeenText, SwimmermBerkeBeatenText

	text "It was a dark and stormy night…"

	para "I saw this giant #mon flying"
	line "from the islands."

	para "It was scattering feathers from"
	line "its silver wings."
	done

GenericTrainerSwimmermKirk:
	generictrainer SWIMMERM, KIRK, EVENT_BEAT_SWIMMERM_KIRK, SwimmermKirkSeenText, SwimmermKirkBeatenText

	text "The currents keep me from"
	line "reaching that island."
	done

GenericTrainerSwimmermMathew:
	generictrainer SWIMMERM, MATHEW, EVENT_BEAT_SWIMMERM_MATHEW, SwimmermMathewSeenText, SwimmermMathewBeatenText

	text "A secret about Whirl Islands…"

	para "It's pitch-black inside!"
	done

GenericTrainerSwimmermLewis:
	generictrainer SWIMMERM, LEWIS, EVENT_BEAT_SWIMMERM_LEWIS, SwimmermLewisSeenText, SwimmermLewisBeatenText

	text "It takes knowledge and"
	line "experience"

	para "to not get lost in the water."
	done

SwimmermCharlieSeenText:
	text "The water's warm here. I'm loose"
	line "and limber."

	para "Sure, I'll take you on!"
	done

SwimmermCharlieBeatenText:
	text "Yikes! I've got prune skin!"
	done

SwimmermGeorgeSeenText:
	text "I'm a bit tired."
	line "If I win, lend me your #mon."
	done

SwimmermGeorgeBeatenText:
	text "Pant, pant…"
	done

SwimmermBerkeSeenText:
	text "See those islands that are"
	line "blocked by whirlpools?"

	para "There just has to be a secret!"
	done

SwimmermBerkeBeatenText:
	text "What's the secret to your"
	line "strength?"
	done

SwimmermKirkSeenText:
	text "The waves are wild here."

	para "They tire you out while"
	line "you swim."
	done

SwimmermKirkBeatenText:
	text "I'm beat!"
	done

SwimmermMathewSeenText:
	text "Are you seeking the secrets of"
	line "Whirl Islands?"
	done

SwimmermMathewBeatenText:
	text "Ooh, you've got great endurance!"
	done

SwimmermLewisSeenText:
	text "I feel right at home in the sea!"
	done

SwimmermLewisBeatenText:
	text "Beaten in my own home?"
	done

SwimmerfKayleeSeenText:
	text "I'm on my way to Whirl Islands."

	para "I'm going exploring with friends."
	done

SwimmerfKayleeBeatenText:
	text "Is that how you do it?"
	done

SwimmerfSusieSeenText:
	text "You look so elegant, riding"
	line "your #mon."
	done

SwimmerfSusieBeatenText:
	text "I'm crushed…"
	done

SwimmerfDeniseSeenText:
	text "The weather is so beautiful, I'm"
	line "in a daze!"
	done

SwimmerfDeniseBeatenText:
	text "Ohhh!"
	done

SwimmerfKaraSeenText:
	text "If you need to rest, just"
	line "tread water."

	para "You'll get your wind back, so"
	line "you can keep on going strong."
	done

SwimmerfKaraBeatenText:
	text "Oh! You have more energy than"
	line "I do."
	done

SwimmerfWendySeenText:
	text "At night, Staryu gather near the"
	line "water's surface."
	done

SwimmerfWendyBeatenText:
	text "Oh, dear…"
	done
