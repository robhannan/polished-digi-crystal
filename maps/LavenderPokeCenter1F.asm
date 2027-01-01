LavenderPokeCenter1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  5,  7, LAVENDER_TOWN, 1
	warp_event  6,  7, LAVENDER_TOWN, 1
	warp_event  0,  7, POKECENTER_2F, 1

	def_coord_events

	def_bg_events
	bg_event 10,  1, BGEVENT_READ, PokemonJournalMrFujiScript

	def_object_events
	pc_nurse_event  5, 1
	object_event  1,  5, SPRITE_SCHOOLBOY, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, LavenderPokeCenter1FYoungsterScript, -1
	object_event 11,  6, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, LavenderPokeCenter1FGentlemanText, -1
	object_event  6,  3, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, LavenderPokeCenter1FTeacherText, -1

PokemonJournalMrFujiScript:
	setflag ENGINE_READ_MR_FUJI_JOURNAL
	jumpthistext

	text "#mon Journal"

	para "Editor: The shy Mr.Fuji turned"
	line "down our interview requests."

	para "He is a kindly man who"
	line "is adored"

	para "and respected in Lavender Town."
	done

LavenderPokeCenter1FYoungsterScript:
	checkevent EVENT_RESTORED_POWER_TO_KANTO
	iffalse_jumptextfaceplayer .NoMachinePartText
	checkevent EVENT_EXORCISED_LAV_RADIO_TOWER
	iffalse_jumptextfaceplayer .NoExorcismText
	jumpthistextfaceplayer

	text "The Director of the Radio"
	line "Station sure was happy."

	para "He said they're finally back on"
	line "the air!"
	done

.NoMachinePartText:
	text "If the Power Plant isn't running,"

	para "the Magnet Train won't"
	line "run either…"

	para "It also means the Radio Tower"
	line "can't broadcast…"
	done

.NoExorcismText:
	text "The Power Plant is running"
	line "smoothly again,"

	para "but the Radio Tower still"
	line "isn't broadcasting."

	para "What's going on over there?"
	done

LavenderPokeCenter1FGentlemanText:
	text "To the north of Lavender is"
	line "Rock Tunnel."

	para "Go through it to get to the"
	line "Power Plant."
	done

LavenderPokeCenter1FTeacherText:
	text "There's a radio program that"
	line "plays # Flute music."

	para "Oh? Ah, your radio needs an"
	line "Expn.Card to tune into it."
	done
