VermilionCity_MapScriptHeader:
	def_scene_scripts
	scene_script LawrenceIntroScript, SCENE_VERMILIONCITY_LAWRENCE_INTRO
	scene_const SCENE_VERMILIONCITY_NOOP

	def_callbacks
	callback MAPCALLBACK_OBJECTS, VermilionCitySetupLawrenceCallback
	callback MAPCALLBACK_TILES, VermilionCitySetupBattleFactoryCallback
	callback MAPCALLBACK_CMDQUEUE, VermilionCitySetUpPaletteSwap

	def_warp_events
	warp_event  5,  3, VERMILION_HOUSE_FISHING_SPEECH_HOUSE, 1
	warp_event  9,  3, VERMILION_POKECENTER_1F, 1
	warp_event  7, 13, POKEMON_FAN_CLUB, 1
	warp_event 13, 13, VERMILION_MAGNET_TRAIN_SPEECH_HOUSE, 1
	warp_event 21, 13, VERMILION_MART, 2
	warp_event 21, 17, VERMILION_HOUSE_DIGLETTS_CAVE_SPEECH_HOUSE, 1
	warp_event  8, 19, VERMILION_GYM, 1
	warp_event 18, 31, VERMILION_PORT, 1
	warp_event 19, 31, VERMILION_PORT, 3
	warp_event 38, 13, DIGLETTS_CAVE, 1
	warp_event 28, 31, SEAGALLOP_FERRY_VERMILION_GATE, 1
	warp_event 29, 31, SEAGALLOP_FERRY_VERMILION_GATE, 1
	warp_event 13,  3, VERMILION_POLLUTION_SPEECH_HOUSE, 1
	warp_event 19,  3, VERMILION_S_S_ANNE_SPEECH_HOUSE, 1
	warp_event 28,  7, BATTLE_FACTORY_1F, 1

	def_coord_events

	def_bg_events
	bg_event 15,  6, BGEVENT_JUMPTEXT, VermilionCitySignText
	bg_event  9, 19, BGEVENT_JUMPTEXT, VermilionGymSignText
	bg_event  5, 13, BGEVENT_JUMPTEXT, PokemonFanClubSignText
	bg_event 35, 13, BGEVENT_JUMPTEXT, VermilionCityDiglettsCaveSignText
	bg_event 27, 15, BGEVENT_JUMPTEXT, VermilionCityPortSignText
	bg_event 27, 24, BGEVENT_JUMPTEXT, VermilionCityPierSignText
	bg_event 22,  7, BGEVENT_JUMPTEXT, VermilionCityBattleFactorySignText
	bg_event 12, 22, BGEVENT_JUMPTEXT, VermilionCityAdvancedTipsSignText
	bg_event 12, 19, BGEVENT_ITEM + FULL_HEAL, EVENT_VERMILION_CITY_HIDDEN_FULL_HEAL
	bg_event 32,  4, BGEVENT_ITEM + MAX_ETHER, EVENT_VERMILION_CITY_HIDDEN_MAX_ETHER

	def_object_events
	object_event 37, 14, SPRITE_BIG_SNORLAX, SPRITEMOVEDATA_SNORLAX, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, VermilionSnorlax, EVENT_VERMILION_CITY_SNORLAX
	object_event 18, 27, SPRITE_LAWRENCE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_LAWRENCE_VERMILION_CITY
	object_event 18, 10, SPRITE_BATTLE_GIRL, SPRITEMOVEDATA_WANDER, 1, 1, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, VermilionCityTeacherText, -1
	object_event 20,  6, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, VermilionMachokeOwnerScript, -1
	pokemon_event 21,  6, STRKDRAMON, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_RED_GRAY, VermilionMachokeText, -1
	object_event 16, 16, SPRITE_ROCKER, SPRITEMOVEDATA_WANDER, 1, 1, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, VermilionCitySuperNerdText, -1
	object_event 31, 10, SPRITE_POKEMANIAC, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, VermilionCitySuperNerd2Script, -1
	object_event 11,  6, SPRITE_SAILOR, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 3, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, VermilionCitySailorText, -1
	object_event  5, 22, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_PURPLE, OBJECTTYPE_SCRIPT, 0, VermilionGymBadgeGuy, -1
	object_event 28,  8, SPRITE_OFFICER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, VermilionCityOfficerFText, EVENT_RESTORED_POWER_TO_KANTO
	object_event 30,  1, SPRITE_PEARL, SPRITEMOVEDATA_ARCH_TREE_LEFT, 0, 0, -1, PAL_NPC_COPY_BG_GREEN, OBJECTTYPE_COMMAND, end, NULL, -1
	object_event 26,  1, SPRITE_PEARL, SPRITEMOVEDATA_ARCH_TREE_RIGHT, 0, 0, -1, PAL_NPC_COPY_BG_GREEN, OBJECTTYPE_COMMAND, end, NULL, -1
	object_event 27, 32, SPRITE_BIG_LAPRAS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_COPY_BG_WATER, OBJECTTYPE_COMMAND, end, NULL, -1
	object_event 30, 32, SPRITE_BIG_LAPRAS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_COPY_BG_WATER, OBJECTTYPE_COMMAND, end, NULL, -1

	object_const_def
	const VERMILIONCITY_BIG_SNORLAX
	const VERMILIONCITY_LAWRENCE

VermilionCitySetupLawrenceCallback:
	checkscene
	iftruefwd .done
	readvar VAR_XCOORD
	ifequalfwd 18, .done
	disappear VERMILIONCITY_LAWRENCE
	moveobject VERMILIONCITY_LAWRENCE, 19, 27
	appear VERMILIONCITY_LAWRENCE
.done
	endcallback

VermilionCitySetupBattleFactoryCallback:
	checkevent EVENT_RESTORED_POWER_TO_KANTO
	iftruefwd .done
	changeblock 28, 6, $f7
.done
	endcallback

VermilionCitySetUpPaletteSwap:
	usepaletteswap .PaletteSwap
	endcallback

.PaletteSwap:
	paletteswap 0, 15, 5, 17, PAL_BG_GREEN, PAL_BG_GREEN, PokemonFanClubRoofPalettes
	paletteswap 21, 36, 27, 39, PAL_BG_ROOF, GROUP_VERMILION_CITY, SeagallopFerryRoofPalettes
	db -1 ; end

LawrenceIntroScript:
	turnobject PLAYER, UP
	showemote EMOTE_SHOCK, PLAYER, 15
	special Special_FadeOutMusic
	pause 15
	showtext LawrenceOverheardText
	applymovement VERMILIONCITY_LAWRENCE, LawrenceApproachMovementData
	playsound SFX_TACKLE
	applymovement VERMILIONCITY_LAWRENCE, LawrenceBumpMovementData
	showemote EMOTE_SHOCK, VERMILIONCITY_LAWRENCE, 15
	pause 15
	readvar VAR_XCOORD
	ifequalfwd 18, .left
	applymovement VERMILIONCITY_LAWRENCE, LawrenceWalkAroundRightMovementData
	turnobject PLAYER, LEFT
	sjumpfwd .continue

.left
	applymovement VERMILIONCITY_LAWRENCE, LawrenceWalkAroundLeftMovementData
	turnobject PLAYER, RIGHT
.continue
	playmusic MUSIC_ZINNIA_ENCOUNTER_ORAS
	showtext LawrenceIntroText
	applymovement VERMILIONCITY_LAWRENCE, LawrenceWalkAwayMovementData
	disappear VERMILIONCITY_LAWRENCE
	setscene SCENE_VERMILIONCITY_NOOP
	setevent EVENT_TELEPORT_GUY
	setflag ENGINE_FLYPOINT_VERMILION
	special RestartMapMusic
	end

LawrenceWalkAwayMovementData:
	step_down
	step_down
LawrenceApproachMovementData:
	step_down
	step_down
	step_down
	step_end

LawrenceBumpMovementData:
	fix_facing
	run_step_up
	remove_fixed_facing
	step_sleep_8
	step_sleep_8
	step_end

LawrenceWalkAroundLeftMovementData:
	step_right
	step_down
	step_down
	turn_head_left
	step_end

LawrenceWalkAroundRightMovementData:
	step_left
	step_down
	step_down
	turn_head_right
	step_end

VermilionSnorlax:
	opentext
	special SpecialSnorlaxAwake
	iftruefwd .Awake
	jumpthisopenedtext

	text "Snorlax is snoring peacefully…"
	done

.Awake:
	writetext VermilionCityRadioNearSnorlaxText
	pause 15
	cry SNORLAX
	closetext
	loadvar VAR_BATTLETYPE, BATTLETYPE_FORCEITEM
	loadwildmon SNORLAX, 60
	startbattle
	disappear VERMILIONCITY_BIG_SNORLAX
	setevent EVENT_FOUGHT_SNORLAX
	reloadmapafterbattle
	end

VermilionGymBadgeGuy:
	checkevent EVENT_GOT_BOTTLE_CAP_FROM_VERMILION_GUY
	iftrue_jumptextfaceplayer VermilionCityBadgeGuyBattleEdgeText
	readvar VAR_BADGES
	ifequalfwd 16, .AllBadges
	ifgreater 13, .MostBadges
	ifgreater 9, .SomeBadges
	jumpthistextfaceplayer

	text "Skilled tamers gather in Kanto."

	para "Chosen Children are especially"
	line "strong."

	para "They won't be easy to defeat."
	done

.SomeBadges:
	jumpthistextfaceplayer

	text "You've started to collect Kanto"
	line "Gym Badges?"

	para "Don't you agree that the"
	line "tamers here are tough?"
	done

.MostBadges:
	jumpthistextfaceplayer

	text "I guess you'll be finished"

	para "with your conquest of Kanto"
	line "Gyms soon."

	para "Let me know if you get all"
	line "eight Badges."
	done

.AllBadges:
	faceplayer
	opentext
	writetext VermilionCityBadgeGuyAllBadgesText
	promptbutton
	verbosegiveitem BOTTLE_CAP, iffalse_endtext
	setevent EVENT_GOT_BOTTLE_CAP_FROM_VERMILION_GUY
	writetext VermilionCityBadgeGuyBattleEdgeText
	waitendtext

VermilionMachokeOwnerScript:
	checkevent EVENT_RESTORED_POWER_TO_KANTO
	iftrue_jumptextfaceplayer VermilionMachokeOwnerText
	jumpthistextfaceplayer

	text "My #mon prepared the land to"
	line "construct that huge building!"

	para "It's quite a shame that the"
	line "public can't enter yet…"
	done

VermilionCitySuperNerd2Script:
	checkevent EVENT_RESTORED_POWER_TO_KANTO
	iftrue_jumptextfaceplayer VermilionCitySuperNerd2Text
	jumpthistextfaceplayer

	text "The Battle Factory is"
	line "brand-new!"

	para "But it draws a huge amount"
	line "of power…"

	para "With the Power Plant offline,"
	line "it's useless!"
	done

VermilionCityBadgeGuyBattleEdgeText:
	text "Having a variety of #mon"
	line "types should give you"

	para "an edge in battle."

	para "I'm sure the Crests of Kanto"
	line "will help you."
	done

LawrenceOverheardText:
	text "…So the legendary #mon was"
	line "not on that island…"

	para "I must continue my search"
	line "elsewhere…"
	done

LawrenceIntroText:
	text "Lawrence: Please excuse me for"
	line "bumping into you."

	para "I'm in a hurry to complete"
	line "my collection."

	para "My name is Lawrence III."

	para "And you're the League"
	line "Champion?"

	para "…Well, appearances can"
	line "be deceiving."

	para "Legendary #mon have always"
	line "been my passion."

	para "I took the Seagallop Ferry here"
	line "to Shamouti Island,"

	para "but did not find the one"
	line "I sought."

	para "Oh, you've encountered #mon"
	line "out of Johto's legends?"

	para "Then our paths may cross again"
	line "as fellow collectors."

	para "But I really must be on my"
	line "way. Farewell!"
	done

VermilionCityTeacherText:
	text "Vermilion Port is Kanto's"
	line "seaside gateway."

	para "Luxury liners from around the"
	line "world dock here."
	done

VermilionMachokeOwnerText:
	text "My #mon prepared the land to"
	line "construct that huge building!"

	para "It was an Impmon three"
	line "years ago,"

	para "but the effort made it Digivolve!"
	done

VermilionMachokeText:
	text "Strkdramon: Guooh gogogoh!"
	done

VermilionCitySuperNerdText:
	text "There are eight Gyms in Kanto."

	para "That big building is Vermilion's"
	line "#mon Gym."
	done

VermilionCitySuperNerd2Text:
	text "The Battle Factory is brand-"
	line "new, but tamers are already"

	para "arriving from distant regions to"
	line "take its challenge!"
	done

VermilionCityOfficerFText:
	text "Sorry, the Battle Factory is"
	line "closed until the Power Plant"

	para "is up and running again."
	done

VermilionCitySailorText:
	text "Nothing beats good sea air!"
	done

VermilionCityRadioNearSnorlaxText:
	text "The D-Terminal was placed near"
	line "the sleeping Snorlax…"

	para "…"

	para "Snorlax woke up!"
	done

VermilionCityBadgeGuyAllBadgesText:
	text "Congratulations!"

	para "You got all the Kanto Gym"
	line "Badges."

	para "I've got a reward for your"
	line "efforts."
	done

VermilionCitySignText:
	text "Vermilion City"

	para "The Port of Exquisite Sunsets"
	done

VermilionGymSignText:
	text "Vermilion City #mon Gym"
	line "Chosen Child: Izzy"

	para "The Curious Computer Whiz"
	done

PokemonFanClubSignText:
	text "#mon Fan Club"

	para "All #mon Fans Welcome!"
	done

VermilionCityDiglettsCaveSignText:
	text "Diglett's Cave"
	done

VermilionCityPortSignText:
	text "Vermilion Port Entrance"
	done

VermilionCityPierSignText:
	; '◀' and '▼' are not compressible
	assert '◀' > HUFFMAN_LAST_SHIFTED_CHAR && '◀' >= HUFFMAN_FIRST_SHIFTED_TOKEN
	assert '▼' > HUFFMAN_LAST_SHIFTED_CHAR && '▼' >= HUFFMAN_FIRST_SHIFTED_TOKEN
	db "◀ S.S.Aqua<LINE>▼ Seagallop Ferry<DONE>"

VermilionCityAdvancedTipsSignText:
	text "Advanced Tips!"

	para "Your Tamer Card has room to"
	line "show sixteen Badges!"
	done

VermilionCityBattleFactorySignText:
	text "Battle Factory"

	para "Win it All with Rental #mon!"
	done
