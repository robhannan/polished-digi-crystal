Route6_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_CMDQUEUE, Route6SetUpPaletteSwap

	def_warp_events
	warp_event 21, 11, ROUTE_6_UNDERGROUND_PATH_ENTRANCE, 1
	warp_event 12,  1, ROUTE_6_SAFFRON_GATE, 3

	def_coord_events

	def_bg_events
	bg_event 23, 12, BGEVENT_JUMPTEXT, Route5UndergroundPathSignText
	bg_event  7, 11, BGEVENT_JUMPTEXT, Route6AdvancedTipsSignText

	def_object_events
	object_event 10, 26, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 0, GenericTrainerPokefanmRex, -1
	object_event 11, 26, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 0, GenericTrainerPokefanmAllan, -1
	object_event 14, 19, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerTwinsDayanddani1, -1
	object_event 15, 19, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerTwinsDayanddani2, -1
	object_event 22, 24, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerYoungsterChaz, -1
	object_event  6, 15, SPRITE_BATTLE_GIRL, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerGuitaristfWanda, -1
	object_event  9,  7, SPRITE_OFFICER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 1, OfficerfJennyScript, -1
	fruittree_event 17,  3, FRUITTREE_ROUTE_6, STARF_BERRY, PAL_NPC_GREEN

Route6SetUpPaletteSwap:
	usepaletteswap .PaletteSwap
	endcallback

.PaletteSwap:
	paletteswap 0, 255, 0, 15, PAL_BG_ROOF, GROUP_VERMILION_CITY, PAL_BG_BROWN
	db -1 ; end

GenericTrainerPokefanmRex:
	generictrainer POKEFANM, REX, EVENT_BEAT_POKEFANM_REX, PokefanmRexSeenText, PokefanmRexBeatenText

	text "Look how adorable my"
	line "Phanpy acts!"

	para "Isn't it cute enough to make"
	line "your heart melt?"
	done

PokefanmRexSeenText:
	text "My Phanpy is the cutest in"
	line "the world."
	done

PokefanmRexBeatenText:
	text "My Phanpy!"
	done

GenericTrainerPokefanmAllan:
	generictrainer POKEFANM, ALLAN, EVENT_BEAT_POKEFANM_ALLAN, PokefanmAllanSeenText, PokefanmAllanBeatenText

	text "Look how adorable my"
	line "Impmon acts!"

	para "Isn't it cute enough to make"
	line "your heart melt?"
	done

PokefanmAllanSeenText:
	text "My Impmon is the cutest in"
	line "the world."
	done

PokefanmAllanBeatenText:
	text "My Impmon!"
	done

GenericTrainerTwinsDayanddani1:
	generictrainer TWINS, DAYANDDANI1, EVENT_BEAT_TWINS_DAY_AND_DANI, TwinsDayanddani1SeenText, TwinsDayanddani1BeatenText

	text "Day: You beat us…"
	done

TwinsDayanddani1SeenText:
	text "Day: Are you going to beat us?"
	done

TwinsDayanddani1BeatenText:
	text "Day: Waah!"
	done

GenericTrainerTwinsDayanddani2:
	generictrainer TWINS, DAYANDDANI2, EVENT_BEAT_TWINS_DAY_AND_DANI, TwinsDayanddani2SeenText, TwinsDayanddani2BeatenText

	text "Dani: Looks like we got bounced."
	done

TwinsDayanddani2SeenText:
	text "Dani: We'll knock you flat!"
	done

TwinsDayanddani2BeatenText:
	text "Dani: Eeeeh!"
	done

GenericTrainerYoungsterChaz:
	generictrainer YOUNGSTER, CHAZ, EVENT_BEAT_YOUNGSTER_CHAZ, .SeenText, .BeatenText

	text "Me and my big mouth…"
	done

.SeenText:
	text "Do I see a strong trainer?"

	para "Nope, there's only trash here!"
	done

.BeatenText:
	text "The trash was me…"
	done

GenericTrainerGuitaristfWanda:
	generictrainer GUITARISTF, WANDA, EVENT_BEAT_GUITARISTF_WANDA, .SeenText, .BeatenText

	text "Just move along…"
	done

.SeenText:
	text "You'd better scatter and run!"
	done

.BeatenText:
	text "The battle's lost and not won…"
	done

OfficerfJennyScript:
	checktime 1 << NITE
	iffalse_jumptextfaceplayer .DaytimeText
	checkevent EVENT_BEAT_OFFICERF_JENNY
	iftrue_jumptextfaceplayer .AfterText
	faceplayer
	opentext
	special SaveMusic
	playmusic MUSIC_OFFICER_ENCOUNTER
	writetext .SeenText
	waitbutton
	closetext
	winlosstext .BeatenText, 0
	loadtrainer OFFICERF, JENNY
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_OFFICERF_JENNY
	endtext

.DaytimeText:
	text "Us Officers are here to keep"
	line "the peace."
	done

.SeenText:
	text "You don't look familiar."

	para "Garurumon Squad, attack!"
	done

.BeatenText:
	text "Garurumon Squad, retreat…"
	done

.AfterText:
	text "Sorry to bother you, kid."

	para "I get jumpy at night."
	done

Route6AdvancedTipsSignText:
	text "Advanced Tips!"

	para "Some items may seem harmful to"
	line "the holder,"

	para "like an Iron Ball or a Choice"
	line "Scarf."

	para "But with the move Trick,"

	para "the holder can swap their item"
	line "with the opponent!"
	done
