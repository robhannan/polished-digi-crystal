SilverCavePokeCenter1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  5,  7, SILVER_CAVE_OUTSIDE, 1
	warp_event  6,  7, SILVER_CAVE_OUTSIDE, 1
	warp_event  0,  7, POKECENTER_2F, 1

	def_coord_events

	def_bg_events
	bg_event 10,  1, BGEVENT_READ, PokemonJournalLanceScript

	def_object_events
	pc_nurse_event  5, 1
	object_event  9,  4, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 1, 2, -1, 0, OBJECTTYPE_SCRIPT, 0, SilverCavePokeCenterGrampsScript, -1
	object_event  2,  4, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_LEFT, 1, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SilverCavePokeCenter1FGrannyText, -1

PokemonJournalLanceScript:
	setflag ENGINE_READ_LANCE_JOURNAL
	jumpthistext

	text "#mon Journal"

	para "Special Feature: Champion Lance!"

	para "Lance has been spotted buying"
	line "his capes at Celadon Dept.Store."
	done

SilverCavePokeCenterGrampsScript:
	checkevent EVENT_GOT_EXPERT_BELT
	iftrue_jumptextfaceplayer .AfterText
	faceplayer
	opentext
	writetext .GreetingText
	waitbutton
	readvar VAR_PKMN_JOURNALS
	ifequalfwd 0, .ReadNone
	ifequalfwd NUM_POKEMON_JOURNALS, .ReadThemAll
	jumpthisopenedtext

	text "Oh, you've read "
	text_decimal hScriptVar, 1, 2
	text " of them?"

	para "Not bad, but I've read all {d:NUM_POKEMON_JOURNALS}!"
	done

.ReadNone:
	jumpthisopenedtext

	text "You haven't read any? What"
	line "a shame."

	para "#mon Centers have most of"
	line "them on their shelves,"

	para "but real fans like me track down"
	line "the rare issues."
	done

.ReadThemAll:
	writetext .ReadAllText
	promptbutton
	verbosegiveitem EXPERT_BELT, iffalse_endtext
	setevent EVENT_GOT_EXPERT_BELT
	jumpthisopenedtext

.AfterText:
	text "That Belt's not just for show."

	para "It'll power up your #mon if"
	line "they hold it."
	done

.GreetingText:
	text "In my youth I was a talented"
	line "trainer myself."

	para "Now I just read about others in"
	line "#mon Journal."

	para "Are you a Journal reader too?"
	done

.ReadAllText:
	text "You've read them all? Then"
	line "you're a Journal expert like me!"

	para "Take this to show you're a fan!"
	done

SilverCavePokeCenter1FGrannyText:
	text "Trainers who seek power climb"
	line "Mt. Silver"

	para "despite its many dangers…"

	para "With their trusted #mon,"

	para "they must feel they can"
	line "go anywhere…"
	done
