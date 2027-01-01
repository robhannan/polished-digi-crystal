AzaleaPokeCenter1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  5,  7, AZALEA_TOWN, 1
	warp_event  6,  7, AZALEA_TOWN, 1
	warp_event  0,  7, POKECENTER_2F, 1

	def_coord_events

	def_bg_events
	bg_event 10,  1, BGEVENT_READ, PokemonJournalBugsyScript

	def_object_events
	pc_nurse_event  5, 1
	object_event  8,  4, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, AzaleaPokeCenter1FCooltrainermScript, -1
	object_event 11,  6, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, AzaleaPokeCenter1FGentlemanText, -1
	object_event  8,  1, SPRITE_SIGHTSEER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, AzaleaPokeCenter1FSightseermText, -1
	object_event  2,  5, SPRITE_MATRON, SPRITEMOVEDATA_WANDER, 2, 1, -1, PAL_NPC_BROWN, OBJECTTYPE_COMMAND, jumptextfaceplayer, AzaleaPokeCenter1FPokefanfText, -1

PokemonJournalBugsyScript:
	setflag ENGINE_READ_BUGSY_JOURNAL
	jumpthistext

	text "#mon Journal"

	para "Special Feature: Leader Bugsy!"

	para "Bugsy is reported to have won"
	line "the Bug-Catching Contest"

	para "so often that he no longer"
	line "participates."
	done

AzaleaPokeCenter1FCooltrainermScript:
	checktime (1 << EVE) | (1 << NITE)
	iftrue_jumptextfaceplayer .NiteText
	jumpthistextfaceplayer

	text "For a guy who makes # Balls,"
	line "Kurt isn't much of a trainer."

	para "He does have a #mon, but he"
	line "doesn't use it much."
	done

.NiteText:
	text "Kurt and Prof.Oak are old"
	line "friends."

	para "They're also close with Agatha,"

	para "a former member of the"
	line "Elite Four."
	done

AzaleaPokeCenter1FGentlemanText:
	text "Do your #mon know HM"
	line "moves?"

	para "Those moves can be used even"
	line "if your #mon has fainted."
	done

AzaleaPokeCenter1FSightseermText:
	text "This Bill guy created the system"
	line "for storing #mon in a PC."

	para "Bill's PC can store up to 20"
	line "#mon per Box."
	done

AzaleaPokeCenter1FPokefanfText:
	text "Do you know about Apricorns?"

	para "Crack one open, hollow it out"
	line "and fit it with a special device."

	para "Then you can catch #mon"
	line "with it."

	para "Before # Balls were invented,"
	line "everyone used Apricorns."
	done
