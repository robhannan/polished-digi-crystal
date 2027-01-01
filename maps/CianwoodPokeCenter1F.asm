CianwoodPokeCenter1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  5,  7, CIANWOOD_CITY, 3
	warp_event  6,  7, CIANWOOD_CITY, 3
	warp_event  0,  7, POKECENTER_2F, 1

	def_coord_events

	def_bg_events
	bg_event 10,  1, BGEVENT_READ, PokemonJournalChuckScript

	def_object_events
	pc_nurse_event  5, 1
	object_event  6,  3, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, CianwoodGymGuyScript, -1
	object_event  1,  5, SPRITE_PICNICKER, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CianwoodPokeCenter1FLassText, -1
	object_event  9,  7, SPRITE_JUGGLER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CianwoodPokeCenter1FSuperNerdText, -1
	object_event 11,  5, SPRITE_RICH_BOY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_COMMAND, jumptextfaceplayer, CianwoodPokeCenter1FRichBoyText, -1

PokemonJournalChuckScript:
	setflag ENGINE_READ_CHUCK_JOURNAL
	jumpthistext

	text "#mon Journal"

	para "Special Feature: Leader Chuck!"

	para "Chuck is said to really like"
	line "sweet desserts."

	para "However, he has also been seen"
	line "training under a heavy waterfall"

	para "to work them off."
	done

CianwoodGymGuyScript:
	checkevent EVENT_GOT_HM04_STRENGTH
	iffalsefwd .no_strength
	checkevent EVENT_BEAT_CHUCK
	iftrue_jumptextfaceplayer .WinText
	jumptextfaceplayer .Text

.no_strength
	faceplayer
	opentext
	writetext .Text
	waitbutton
	writetext .StrengthText1
	promptbutton
	verbosegivetmhm HM_STRENGTH
	setevent EVENT_GOT_HM04_STRENGTH
	writetext .StrengthText2
	waitendtext

.Text:
	text "The #mon Gym trainers here"
	line "are macho bullies."

	para "If I stick around, they might"
	line "come after me."

	para "Here's some advice: the Gym"
	line "Leader uses the Fighting-type."

	para "So you should confound him with"
	line "Psychic #mon."

	para "Wipe out his #mon before"
	line "they can"

	para "use their physical strength."

	para "And those boulders in the"
	line "middle of the Gym?"

	para "If you don't move them"
	line "correctly,"

	para "you won't reach the Gym Leader."

	para "If you get stuck, go outside."
	done

.StrengthText1:
	text "You can't move the boulders"
	line "aside?"

	para "Here, use this and teach your"
	line "#mon Strength!"
	done

.StrengthText2:
	text "Good luck!"
	done

.WinText:
	text "<PLAYER>! You won! I could tell"
	line "by looking at you!"
	done

CianwoodPokeCenter1FLassText:
	text "Did you meet the #Maniac?"

	para "He's always bragging about his"
	line "rare #mon."
	done

CianwoodPokeCenter1FSuperNerdText:
	text "I love showing off the #mon"
	line "that I've raised."

	para "Don't you?"

	para "I'm going to get into a bunch"
	line "of battles,"

	para "and show off my #mon!"
	done

CianwoodPokeCenter1FRichBoyText:
	text "There's no # Mart in"
	line "this town,"

	para "so we have to import products"
	line "from across the sea."
	done
