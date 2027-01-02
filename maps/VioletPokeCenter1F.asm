VioletPokeCenter1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  5,  7, VIOLET_CITY, 5
	warp_event  6,  7, VIOLET_CITY, 5
	warp_event  0,  7, POKECENTER_2F, 1

	def_coord_events

	def_bg_events
	bg_event 10,  1, BGEVENT_READ, PokemonJournalFalknerScript

	def_object_events
	object_event 10,  2, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, VioletPokeCenter1FElmsAideScript, EVENT_ELMS_AIDE_IN_VIOLET_POKEMON_CENTER
	pc_nurse_event  5, 1
	object_event  9,  4, SPRITE_GAMEBOY_KID, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, VioletPokeCenter1FGameboyKidText, -1
	object_event  2,  3	, SPRITE_GENTLEMAN, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, VioletPokeCenter1FGentlemanText, -1
	object_event  0,  5, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, VioletPokeCenter1FSageText, -1
	object_event 11,  5, SPRITE_SCHOOLBOY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, VioletPokeCenter1FYoungsterText, -1

	object_const_def
	const VIOLETPOKECENTER1F_SCIENTIST

PokemonJournalFalknerScript:
	setflag ENGINE_READ_FALKNER_JOURNAL
	jumpthistext

	text "#mon Journal"

	para "Special Feature: Chosen Child"
	line "Yolei!"

	para "Yolei is said to memorize the"
	line "price of everything in her"

	para "family's store."
	done

VioletPokeCenter1FElmsAideScript:
	faceplayer
	opentext
	checkevent EVENT_REFUSED_TO_TAKE_EGG_FROM_ELMS_AIDE
	iftruefwd .SecondTimeAsking
	writetext .IntroText
	sjumpfwd .AskTakeEgg
.SecondTimeAsking:
	writetext .QuestionText
.AskTakeEgg:
	yesorno
	iffalsefwd .RefusedEgg
	giveegg DEMIVEEMON
	iffalse_jumpopenedtext .PartyAndBoxFull
	setevent EVENT_GOT_DEMIVEEMON_EGG_FROM_ELMS_AIDE
	clearevent EVENT_ELMS_AIDE_IN_LAB
	clearevent EVENT_DEMIVEEMON_HATCHED
	setmapscene ROUTE_32, SCENE_ROUTE32_LYRA_GROTTOES
	writetext .GoodbyeText
	waitbutton
	closetext
	readvar VAR_FACING
	ifequalfwd UP, .AideWalksAroundPlayer
	turnobject PLAYER, DOWN
	applymovement VIOLETPOKECENTER1F_SCIENTIST, .WalkStraightMovement
	sjumpfwd .Finish
.AideWalksAroundPlayer:
	applymovement VIOLETPOKECENTER1F_SCIENTIST, .WalkAroundMovement
	turnobject PLAYER, DOWN
	applymovement VIOLETPOKECENTER1F_SCIENTIST, .WalkDownMovement
.Finish:
	playsound SFX_EXIT_BUILDING
	disappear VIOLETPOKECENTER1F_SCIENTIST
	waitsfx
	end

.PartyAndBoxFull:
	text "Oh, no. You can't carry any more"
	line "#mon with you."

	para "You have no space in your"
	line "Box, too."

	para "I'll wait here while you make"
	line "room for the Digi-egg."
	done

.RefusedEgg:
	setevent EVENT_REFUSED_TO_TAKE_EGG_FROM_ELMS_AIDE
	jumpthisopenedtext

	text "B-but… Prof.Elm asked for you…"
	done

.IntroText:
	text "<PLAYER>, long time, no see."

	para "I was browsing the #mon"
	line "Journal while I waited."

	para "Its gossip is a good pastime…"

	para "Anyway, Prof.Elm has another"
	line "favor to ask you."

	para "Would you take the #mon"
	line "Digi-egg?"
	done

.QuestionText:
	text "<PLAYER>, will you take"
	line "the Digi-egg?"
	done

.GoodbyeText:
	text "We discovered that a #mon"
	line "will not hatch until it"

	para "grows in the Digi-egg."

	para "It also has to be with other"
	line "active #mon to hatch."

	para "<PLAYER>, you're the only"
	line "person we can rely on."

	para "Please write to Prof. Elm when"
	line "that Digi-egg hatches!"
	done

.WalkAroundMovement:
	step_left
	step_left
	step_down
	step_left
	step_left
	step_end

.WalkStraightMovement:
	step_down
	step_left
	step_left
	step_left
	step_left
.WalkDownMovement:
	step_down
	step_down
	step_down
	step_down
	step_end

VioletPokeCenter1FGameboyKidText:
	text "A guy named Bill made the"
	line "#mon PC storage system."
	done

VioletPokeCenter1FGentlemanText:
	text "It was around three years ago."

	para "Team Rocket was up to no good"
	line "with #mon."

	para "But justice prevailed--a young"
	line "kid broke 'em up."
	done

VioletPokeCenter1FSageText:
	text "Some Lalamon are found with"
	line "Gold Leaves."

	para "And some Goblimon are found"
	line "with Silver Leaves."

	para "These are valued by a certain"
	line "type of person."
	done

VioletPokeCenter1FYoungsterText:
	text "#mon are smart."

	para "They won't obey a tamer they"
	line "don't respect."

	para "Without the right Gym Badges,"
	line "they will just do as they please."
	done
