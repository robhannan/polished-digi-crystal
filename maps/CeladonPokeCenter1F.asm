CeladonPokeCenter1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  5,  7, CELADON_CITY, 5
	warp_event  6,  7, CELADON_CITY, 5
	warp_event  0,  7, POKECENTER_2F, 1

	def_coord_events

	def_bg_events
	bg_event 10,  1, BGEVENT_READ, PokemonJournalErikaScript

	def_object_events
	pc_nurse_event  5, 1
	object_event  2,  5, SPRITE_GENTLEMAN, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumpstd, happinesschecknpc, -1
	object_event  1,  3, SPRITE_PHARMACIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonPokeCenter1FPharmacistText, -1
	object_event 11,  5, SPRITE_BATTLE_GIRL, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonPokeCenter1FCooltrainerfText, -1
	object_event 11,  6, SPRITE_CUTE_GIRL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonPokeCenter1FLassText, -1

PokemonJournalErikaScript:
	setflag ENGINE_READ_ERIKA_JOURNAL
	jumpthistext

	text "#mon Journal"

	para "Special Feature: Chosen Child"
	line "Mimi!"

	para "Mimi is said to love cooking."

	para "Her favorite dish has"
	line "strawberries, natto and whipped"

	para "cream."
	done

CeladonPokeCenter1FPharmacistText:
	text "Team Rocket's hideout is in the"
	line "basement of the Game Corner."

	para "Oh, wait. That was three"
	line "years ago."

	para "I wonder what it's used"
	line "for now?"
	done

CeladonPokeCenter1FCooltrainerfText:
	text "Mimi is a master of Grass"
	line "#mon."

	para "She'll tell you exactly what she"
	line "thinks of your battling!"
	done

CeladonPokeCenter1FLassText:
	text "Mimi isn't just a Chosen Child."

	para "She also teaches cooking at the"
	line "university."
	done
