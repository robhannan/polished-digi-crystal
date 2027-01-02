EcruteakShrineInside_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  5,  9, ECRUTEAK_SHRINE_OUTSIDE, 1
	warp_event  6,  9, ECRUTEAK_SHRINE_OUTSIDE, 1

	def_coord_events

	def_bg_events
	bg_event  5,  1, BGEVENT_JUMPTEXT, EcruteakShrineInsideAltarText
	bg_event  6,  1, BGEVENT_JUMPTEXT, EcruteakShrineInsideAltarText
	bg_event  4,  0, BGEVENT_JUMPTEXT, EcruteakShrineInsideSignText
	bg_event  7,  0, BGEVENT_JUMPTEXT, EcruteakShrineInsideSignText

	def_object_events
	object_event  4,  2, SPRITE_SABRINA, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakShrineInsideReiScript, -1
	object_event  3,  6, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, EcruteakShrineInsideGrampsText, -1
	object_event 10,  6, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, EcruteakShrineInsideSageText, -1
	object_event  1,  6, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, EcruteakShrineInsideGrannyText, -1
	pokemon_event  9,  6, SALAMON, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_YELLOW_BROWN, EcruteakShrineInsideFurretText, -1

	object_const_def
	const ECRUTEAKSHRINEINSIDE_REI

EcruteakShrineInsideReiScript:
	faceplayer
	opentext
	checkflag ENGINE_DAILY_SHRINE_VISIT
	iftruefwd .ReiDone
	writetext EcruteakShrineInsideReiGreetingText
	loadmenu .ReiMenuDataHeader
	verticalmenu
	closewindow
	ifequalfwd $1, .ReiBless
	ifequalfwd $2, .ReiBattle
	sjumpfwd .ReiCancel

.ReiBless
	writetext EcruteakShrineInsideReiBlessText
	promptbutton
	special Special_ReiBlessing
	ifequalfwd $0, .ReiCancel
	ifequalfwd $1, .EggBlessing
	setflag ENGINE_DAILY_SHRINE_VISIT
	writetext EcruteakShrineInsideReiBlessingText
	special PlayCurMonCry
	waitbutton
	writetext EcruteakShrineInsideHappinessText
	waitbutton
	sjumpfwd .ReiDone

.ReiBattle
	writetext EcruteakShrineInsideReiBattleText
	waitbutton
	closetext
	setflag ENGINE_DAILY_SHRINE_VISIT
	winlosstext EcruteakShrineInsideReiBeatenText, 0
	setlasttalked ECRUTEAKSHRINEINSIDE_REI
	readvar VAR_BADGES
	ifequalfwd 16, .Battle3
	checkevent EVENT_BEAT_ELITE_FOUR
	iftruefwd .Battle2
	loadtrainer REI, 1
	startbattle
	reloadmapafterbattle
	sjumpfwd .AfterRematch

.Battle2:
	loadtrainer REI, 2
	startbattle
	reloadmapafterbattle
	sjumpfwd .AfterRematch

.Battle3:
	loadtrainer REI, 3
	startbattle
	reloadmapafterbattle
	; fallthrough

.AfterRematch:
	opentext
	; fallthrough

.ReiDone
	jumpthisopenedtext

	text "Rei: Please come again tomorrow."
	done

.ReiCancel
	jumpthisopenedtext

	text "Rei: Please come back if you"
	line "change your mind."
	done

.EggBlessing
	jumpthisopenedtext

	text "Rei: I can't bless a Digi-egg."
	done

.ReiMenuDataHeader:
	db MENU_BACKUP_TILES
	menu_coords 0, 4, 11, 11
	dw .MenuData2
	db 1 ; default option

.MenuData2:
	db $80 ; flags
	db 3 ; items
	db "Blessing@"
	db "Battle@"
	db "Cancel@"

EcruteakShrineInsideReiGreetingText:
	text "Rei: Oh, hello. Welcome to"
	line "our shrine."

	para "Did you come to have me bless"
	line "one of your #mon?"

	para "Or would you like to battle?"
	done

EcruteakShrineInsideReiBlessText:
	text "Rei: OK, which #mon should"
	line "I bless?"
	done

EcruteakShrineInsideReiBlessingText:
	text "Rei: May you be at ease, and"
	line "find peace."
	done

EcruteakShrineInsideHappinessText:
	text_ram wStringBuffer3
	text " looks"
	line "content."
	done

EcruteakShrineInsideReiBattleText:
	text "Rei: Very well. Evil spirits,"
	line "begone!"
	done

EcruteakShrineInsideReiBeatenText:
	text "I admit defeat!"
	done

EcruteakShrineInsideGrampsText:
	text "The shrine maiden here is"
	line "my granddaughter."
	done

EcruteakShrineInsideGrannyText:
	text "I'm glad they didn't approve a"
	line "stop in Ecruteak for the"
	cont "Magnet Train."

	para "It would ruin our traditional"
	line "landscape."
	done

EcruteakShrineInsideSageText:
	text "Most of us here at the shrine"
	line "train Poromon"

	para "and Tsunomon to battle ghosts."

	para "Rei is unique."
	line "She uses Fire and Psychic types."
	done

EcruteakShrineInsideFurretText:
	text "Salamon: Dook-dook!"
	done

EcruteakShrineInsideAltarText:
	text "It's an altar with a sacred"
	line "mirror and flowers."
	done

EcruteakShrineInsideSignText:
	text "Please show honor and respect"
	line "while visiting."
	done
