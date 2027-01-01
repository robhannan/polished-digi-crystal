ShamoutiCoast_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 22, 15, FIRE_ISLAND, 1
	warp_event 54, 11, ICE_ISLAND, 1
	warp_event 84, 13, LIGHTNING_ISLAND, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  4,  9, SPRITE_ARTIST, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerArtistRin, -1
	object_event 12,  5, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_SPINCOUNTERCLOCKWISE, 0, 0, -1, PAL_NPC_DARK_GREEN, OBJECTTYPE_TRAINER, 3, TrainerSwimmerfMarina, -1
	object_event 34,  9, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerFisherDallas, -1
	object_event 39, 13, SPRITE_LADY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerSightseerfPilar, -1
	object_event 66,  4, SPRITE_SIGHTSEER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_PURPLE, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerSightseersCyandvi1, -1
	object_event 67,  4, SPRITE_LADY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_PURPLE, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerSightseersCyandvi2, -1
	object_event 71, 16, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, PAL_NPC_DARK_RED, OBJECTTYPE_TRAINER, 3, TrainerSwimmermAshe, -1
	object_event  6, -3, SPRITE_LADY, SPRITEMOVEDATA_STANDING_DOWN, 0, 2, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ObjectEvent, -1
	itemball_event  6, 11, STAR_PIECE, 1, EVENT_SHAMOUTI_COAST_STAR_PIECE
	object_event 17, -5, SPRITE_MON_ICON, SPRITEMOVEDATA_POKEMON, 0, SLOWKING, -1, PAL_MON_WHITE_PINK, OBJECTTYPE_SCRIPT, PLAIN_FORM, ObjectEvent, -1

GenericTrainerArtistRin:
	generictrainer ARTIST, RIN, EVENT_BEAT_ARTIST_RIN, .SeenText, .BeatenText

	text "There's a strange sense of"
	line "power from the islands."

	para "I want to capture that in"
	line "my painting."
	done

.SeenText:
	text "I'm painting the three islands!"

	para "Please don't block my view!"
	done

.BeatenText:
	text "I can't paint and battle at the"
	line "same time."
	done

TrainerSwimmerfMarina:
	trainer SWIMMERF, MARINA, EVENT_BEAT_SWIMMERF_MARINA, .SeenText, .BeatenText, 0, .Script, TRAINERPAL_DARK_SWIMMERF

.Script:
	endifjustbattled
	jumpthistextfaceplayer

	text "If I were stranded on a desert"
	line "island, I'd take…"

	para "my #mon, of course!"
	done

.SeenText:
	text "If you were stranded on a"
	line "desert island,"

	para "what three things would"
	line "you bring?"
	done

.BeatenText:
	text "Washed away without a paddle!"
	done

GenericTrainerFisherDallas:
	generictrainer FISHER, DALLAS, EVENT_BEAT_FISHER_DALLAS, .SeenText, .BeatenText

	text "No matter where I fish, I just"
	line "keep reeling in Bottle Caps."

	para "It's driving me nuts!"
	done

.SeenText:
	text "Gah! Not another one!"
	done

.BeatenText:
	text "Huh? Oh, not you--you're fine."
	done

GenericTrainerSightseerfPilar:
	generictrainer SIGHTSEERF, PILAR, EVENT_BEAT_SIGHTSEERF_PILAR, .SeenText, .BeatenText

	text "¡Qué fuertes son tus #mon!"

	para "Debes de haber viajado"
	line "un montón"

	para "para tener tanta experiencia."
	done

.SeenText:
	text "¡Hola! He venido hasta acá"
	line "desde muy lejos."

	para "¿Qué tal si combatimos?"
	done

.BeatenText:
	text "Pensé que duraría más…"
	done

GenericTrainerSightseersCyandvi1:
	generictrainer SIGHTSEERS, CYANDVI1, EVENT_BEAT_SIGHTSEERS_CY_AND_VI, .SeenText, .BeatenText

; text > text
	text "Cy: TODO"
	done

.SeenText: ; text > text
	text "Cy: TODO"
	done

.BeatenText: ; text > text
	text "Cy: TODO"
	done

GenericTrainerSightseersCyandvi2:
	generictrainer SIGHTSEERS, CYANDVI2, EVENT_BEAT_SIGHTSEERS_CY_AND_VI, .SeenText, .BeatenText

; text > text
	text "Vi: TODO"
	done

.SeenText: ; text > text
	text "Vi: TODO"
	done

.BeatenText: ; text > text
	text "Vi: TODO"
	done

TrainerSwimmermAshe:
	trainer SWIMMERM, ASHE, EVENT_BEAT_SWIMMERM_ASHE, .SeenText, .BeatenText, 0, .Script, TRAINERPAL_DARK_SWIMMERM

.Script:
	endifjustbattled
	jumpthistextfaceplayer

	text "I couldn't swim at all a"
	line "while ago."

	para "Now I do it so much it's hard"
	line "to remember"

	para "what I did before. Haha!"
	done

.SeenText:
	text "Swimming? Me? Yeah, I dig it."
	done

.BeatenText:
	text "I have that sinking feeling…"
	done
