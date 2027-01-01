Route32PokeCenter1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  5,  7, ROUTE_32, 1
	warp_event  6,  7, ROUTE_32, 1
	warp_event  0,  7, POKECENTER_2F, 1

	def_coord_events

	def_bg_events
	bg_event 10,  1, BGEVENT_READ, PokemonJournalKurtScript

	def_object_events
	pc_nurse_event  5, 1
	object_event  3,  4, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, Route32Pokecenter1FFishingGuruScript, -1
	object_event  8,  2, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route32Pokecenter1FCooltrainerFText, -1
	object_event  0,  5, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_PURPLE, OBJECTTYPE_SCRIPT, 0, Route32PokeCenter1FPokefanMScript, -1

PokemonJournalKurtScript:
	setflag ENGINE_READ_KURT_JOURNAL
	jumpthistext

	text "#mon Journal"

	para "Special Feature: Craftsman Kurt!"

	para "Kurt does not let anyone near"

	para "while he is making # Balls"
	line "except his granddaughter Maizie."
	done

Route32Pokecenter1FFishingGuruScript:
	checkevent EVENT_GOT_OLD_ROD
	iftrue_jumptextfaceplayer .DoneText
	faceplayer
	opentext
	writetext .IntroText
	yesorno
	iffalse_jumpopenedtext .NoText
	writetext .YesText
	promptbutton
	verbosegivekeyitem OLD_ROD
	writetext .AfterText
	waitbutton
	closetext
	setevent EVENT_GOT_OLD_ROD
	end

.IntroText:
	text "This is a great fishing spot."

	para "You saw people fishing? How"
	line "about you?"

	para "Would you like one of my Rods?"
	done

.YesText:
	text "Heh, that's good to hear."

	para "Now you're an angler too!"
	done

.AfterText:
	text "Fishing is great!"

	para "If there's water, be it the sea"
	line "or a stream, try out your Rod."
	done

.NoText:
	text "Oh. That's rather disappointing…"
	done

.DoneText:
	text "Yo, kid. How are they biting?"
	done

Route32PokeCenter1FPokefanMScript:
	checkevent EVENT_GOT_LURE_BALL_FROM_FRENCHMAN
	iftrue_jumptextfaceplayer .Text5
	faceplayer
	opentext
	writetext .Text1
	yesorno
	iftruefwd .Yes
	writetext .Text2
	sjumpfwd .Continue
.Yes:
	writetext .Text3
.Continue
	promptbutton
	verbosegiveitem LURE_BALL, iffalsefwd .NoRoom
	setevent EVENT_GOT_LURE_BALL_FROM_FRENCHMAN
	jumpthisopenedtext

	text "This Ball easily catches #mon"
	line "hooked on a Rod!"

	para "Kurt of Azalea Town made it"
	line "from an Apricorn."

	para "Apricorns, hourrah!"
	done

.NoRoom
	endtext

.Text1:
	text "Bonjour. How are you? Do you"
	line "know about Apricorns?"
	done

.Text2:
	text "Non? What a waste! I will show"
	line "you how great Apricorns are!"
	done

.Text3:
	text "Youpi! Way to go! I feel so"
	line "great, I want to give you this!"
	done

.Text5:
	text "Kurt is the hero of every"
	line "Apricorn collector."

	para "Apricorns, hourrah!"
	done

Route32Pokecenter1FCooltrainerFText:
	text "What should I make my"
	line "#mon hold?"

	para "Maybe an item that increases"
	line "Attack power…"
	done
