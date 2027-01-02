BlackthornPokeCenter1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  5,  7, BLACKTHORN_CITY, 5
	warp_event  6,  7, BLACKTHORN_CITY, 5
	warp_event  0,  7, POKECENTER_2F, 1

	def_coord_events

	def_bg_events
	bg_event 10,  1, BGEVENT_READ, PokemonJournalClairScript

	def_object_events
	pc_nurse_event  5, 1
	object_event  8,  1, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ProfOaksAide4Script, -1
	object_event 11,  6, SPRITE_COOL_DUDE, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumpstd, happinesschecknpc, -1
	object_event  8,  4, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, BlackthornPokeCenter1FGentlemanText, -1
	object_event  1,  4, SPRITE_SCHOOLGIRL, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, BlackthornPokeCenter1FTwinText, -1

PokemonJournalClairScript:
	setflag ENGINE_READ_CLAIR_JOURNAL
	jumpthistext

	text "#mon Journal"

	para "Special Feature: Chosen Child"
	line "Davis!"

	para "Davis says that his dream is to"
	line "run a noodle cart."

	para "His #mon taste all of his"
	line "recipes."
	done

ProfOaksAide4Script:
	checkevent EVENT_GOT_LUCKY_EGG_FROM_PROF_OAKS_AIDE
	iftrue_jumptextfaceplayer .ExplainText
	faceplayer
	opentext
	writetext .HiText
	waitbutton
	setval16 60
	special CountCaught
	iftruefwd .HereYouGo
	jumpthisopenedtext

	text "Let's see…"
	line "Uh-oh!"

	para "You've only caught "
	text_decimal wTempDexOwn, 2, 3
	text " kinds"
	line "of #mon."

	para "Come back and see me when you"
	line "catch 60 kinds."
	done

.HereYouGo
	writetext .HereYouGoText
	waitbutton
	verbosegiveitem LUCKY_EGG, iffalse_jumpopenedtext .NoRoomText
	setevent EVENT_GOT_LUCKY_EGG_FROM_PROF_OAKS_AIDE
	jumpthisopenedtext

.ExplainText:
	text "That Lucky Egg helps a #mon"
	line "gain more experience than usual."

	para "Use it to complete the Digivice!"
	done

.HiText:
	text "Hello there! I'm Prof.Oak's aide."

	para "If you caught 60 kinds"
	line "of #mon,"

	para "I'm supposed to give you"
	line "an item."

	para "So, <PLAYER>, have you caught"
	line "at least 60 kinds of #mon?"
	done

.HereYouGoText:
	text "Let's see…"
	line "Great job!"

	para "You've caught "
	text_decimal wTempDexOwn, 2, 3
	text " kinds"
	line "of #mon."

	para "Congratulations! Here you go!"
	done

.NoRoomText:
	text "Oh! I see you don't have any"
	line "room for this."
	done

BlackthornPokeCenter1FGentlemanText:
	text "Deep inside far-off Indigo"
	line "Plateau is the #mon League."

	para "I hear the best tamers gather"
	line "there from around the country."
	done

BlackthornPokeCenter1FTwinText:
	text "There was this move I just had"
	line "to teach my #mon."

	para "So I got the Move Deleter to"
	line "make it forget an HM move."
	done
