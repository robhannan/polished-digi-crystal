EusinesHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, EusinesHouseEusineCallback

	def_warp_events
	warp_event  2,  7, CELADON_CITY, 14
	warp_event  3,  7, CELADON_CITY, 14

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  3, SPRITE_EUSINE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CeladonEusine, EVENT_EUSINES_HOUSE_EUSINE
	object_event  5,  3, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, EusinesHouseGrampsScript, -1

	object_const_def
	const EUSINESHOUSE_EUSINE

EusinesHouseEusineCallback:
	special UpdateEusineVisibility
	endcallback

CeladonEusine:
	special UpdateEusineVisibility
	ifnotequal EUSINE_RESEARCHING, .Gone
	faceplayer
	opentext
	writetext CeladonEusineText1
	promptbutton
	special SpecialBeastsCheck
	iffalsefwd .NoBeasts

.HoOh:
	writetext EusineLeavesCeladonText
	waitbutton
	closetext
	setevent EVENT_EUSINE_LEFT_CELADON
	special UpdateEusineVisibility
	readvar VAR_FACING
	ifnotequal UP, .PathClear
	applymovement PLAYER, .PlayerStepsAsideMovement
.PathClear:
	applymovement EUSINESHOUSE_EUSINE, .EusineLeavesMovement
	disappear EUSINESHOUSE_EUSINE
	playsound SFX_EXIT_BUILDING
	waitsfx
	end

.NoBeasts:
	writetext EusineNoBeastsText
	waitbutton
	closetext
	checkflag ENGINE_PLAYER_CAUGHT_RAIKOU
	iftruefwd .OwnRaikou
	showtext EusineShowsRaikouText
	reanchormap
	pokepic RAIKOU
	cry RAIKOU
	waitbutton
	closepokepic
	setmonval RAIKOU
	special SpecialSeenMon
.OwnRaikou
	checkflag ENGINE_PLAYER_CAUGHT_ENTEI
	iftruefwd .OwnEntei
	showtext EusineShowsEnteiText
	reanchormap
	pokepic ENTEI
	cry ENTEI
	waitbutton
	closepokepic
	setmonval ENTEI
	special SpecialSeenMon
.OwnEntei
	checkflag ENGINE_PLAYER_CAUGHT_SUICUNE
	iftruefwd .OwnSuicune
	showtext EusineShowsSuicuneText
	reanchormap
	pokepic BAIHUMON
	cry BAIHUMON
	waitbutton
	closepokepic
	setmonval BAIHUMON
	special SpecialSeenMon
.OwnSuicune
	jumpthistext

	text "If you catch even one, I hope"
	line "that you'll inform me."

	para "I'm counting on you, <PLAYER>!"
	done

.Gone:
	disappear EUSINESHOUSE_EUSINE
	end

.PlayerStepsAsideMovement:
	step_left
	turn_head_right
	step_end

.EusineLeavesMovement:
	step_down
	step_down
	step_down
	step_down
	step_end

EusinesHouseGrampsScript:
	special UpdateEusineVisibility
	ifequalfwd EUSINE_RESEARCHING, .Home
	ifequalfwd EUSINE_SEARCHING, .Searching
	ifequalfwd EUSINE_TRAVELING, .AfterFarewell
	jumpthistextfaceplayer

	text "My grandson Eusine is on"
	line "another adventure."

	para "He left to visit Bell Tower in"
	line "Ecruteak City."
	done

.Home:
	jumpthistextfaceplayer

	text "My grandson came home!"
	line "I'm overjoyed!"
	done

.Searching:
	jumpthistextfaceplayer

	text "My grandson Eusine is in Johto,"

	para "searching far and wide"
	line "for Baihumon."

	para "I taught him all about the"
	line "legendary #mon!"
	done

.AfterFarewell:
	checkevent EVENT_DECO_ABRA_DOLL
	iftrue_jumptextfaceplayer EusinesHouseGrampsEusineTravelingWorldText
	faceplayer
	opentext
	writetext EusinesHouseGrampsThankYouGiftText
	waitbutton
	writetext ReceivedAbraDollText
	playsound SFX_ITEM
	pause 60
	waitbutton
	writetext AbraDollSentHomeText
	setevent EVENT_DECO_ABRA_DOLL
	waitbutton
	closetext
	end

ReceivedAbraDollText:
	text "<PLAYER> received Wizardmon"
	line "Doll."
	done

AbraDollSentHomeText:
	text "Wizardmon Doll was sent home."
	done

CeladonEusineText1:
	text "Eusine: Hi!"

	para "I'm back visiting my hometown."

	para "It's been quite a while."
	done

EusineLeavesCeladonText:
	text "<PLAYER>, have you heard?"

	para "There have been fresh rumors"
	line "of a rainbow-colored #mon"

	para "appearing at Bell Tower."

	para "I've just had my party healed,"
	line "so now I'm headed to Ecruteak."

	para "I'll be seeing you, <PLAYER>!"
	done

EusineNoBeastsText:
	text "Oh, by the way, <PLAYER>."

	para "Have you caught the legendary"
	line "beast #mon?"

	para "………………"

	para "OK…"

	para "Let me give you my research"
	line "notes."
	done

EusineShowsRaikouText:
	text "This is Raikou:"
	done

EusineShowsEnteiText:
	text "This is Entei:"
	done

EusineShowsSuicuneText:
	text "This, of course, is Baihumon:"
	done

EusinesHouseGrampsThankYouGiftText:
	text "My grandson Eusine wrote to me."

	para "He's doing well. I'm happy"
	line "for him!"

	para "Thank you for checking on"
	line "me, <PLAYER>!"

	para "Please take this to show"
	line "my appreciation."
	done

EusinesHouseGrampsEusineTravelingWorldText:
	text "Eusine is out traveling"
	line "the world."

	para "I'm so proud of him!"
	done
