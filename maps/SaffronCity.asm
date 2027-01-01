SaffronCity_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, SaffronCityFlyPoint
	callback MAPCALLBACK_CMDQUEUE, SaffronCitySetUpPaletteSwap

	def_warp_events
	warp_event 26,  3, FIGHTING_DOJO, 1
	warp_event 32,  3, SAFFRON_GYM, 1
	warp_event 27, 11, SAFFRON_MART, 2
	warp_event  9, 29, SAFFRON_POKECENTER_1F, 1
	warp_event 29, 29, MR_PSYCHICS_HOUSE, 1
	warp_event  6,  3, SAFFRON_TRAIN_STATION, 2
	warp_event 19, 21, SILPH_CO_1F, 1
	warp_event  9, 11, COPYCATS_HOUSE_1F, 1
	warp_event 18,  1, ROUTE_5_SAFFRON_CITY_GATE, 3
	warp_event  0, 18, ROUTE_7_SAFFRON_GATE, 3
	warp_event  0, 19, ROUTE_7_SAFFRON_GATE, 4
	warp_event 16, 35, ROUTE_6_SAFFRON_GATE, 1
	warp_event 17, 35, ROUTE_6_SAFFRON_GATE, 2
	warp_event 39, 18, ROUTE_8_SAFFRON_GATE, 1
	warp_event 39, 19, ROUTE_8_SAFFRON_GATE, 2
	warp_event 34, 11, POKEMON_TRAINER_FAN_CLUB, 1
	warp_event  5, 29, SAFFRON_ORRE_SPEECH_HOUSE, 1
	warp_event 13, 29, SAFFRON_BOOK_SPEECH_HOUSE, 1
	warp_event 23, 29, SAFFRON_HITMONTOP_KID_HOUSE, 1
	warp_event 13, 11, SAFFRON_RICH_SPEECH_HOUSE, 1
	warp_event 20, 21, SILPH_CO_1F, 2

	def_coord_events

	def_bg_events
	bg_event 20,  5, BGEVENT_JUMPTEXT, SaffronCitySignText
	bg_event 33,  3, BGEVENT_JUMPTEXT, SaffronGymSignText
	bg_event 27,  3, BGEVENT_JUMPTEXT, FightingDojoSignText
	bg_event 15, 21, BGEVENT_JUMPTEXT, SilphCoSignText
	bg_event 27, 29, BGEVENT_JUMPTEXT, MrPsychicsHouseSignText
	bg_event  8,  5, BGEVENT_JUMPTEXT, SaffronCityMagnetTrainStationSignText
	bg_event 31, 11, BGEVENT_JUMPTEXT, PokemonTrainerFanClubSignText
	bg_event  5, 21, BGEVENT_JUMPTEXT, SaffronTrainerTips1Text
	bg_event 35, 25, BGEVENT_JUMPTEXT, SaffronTrainerTips2Text

	def_object_events
	object_event  7, 14, SPRITE_CUTE_GIRL, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, SaffronCityLass1Script, -1
	object_event 18, 30, SPRITE_POKEFAN_M, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, SaffronCityPokefanMScript, -1
	object_event 32,  7, SPRITE_COOL_DUDE, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronCityCooltrainerMText, -1
	object_event 19, 25, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_WANDER, 1, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronCityCooltrainerFText, -1
	object_event 35, 14, SPRITE_FAT_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, SaffronCityFisherScript, -1
	object_event 15, 19, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronCityYoungster1Text, -1
	object_event 32, 23, SPRITE_BIRD_KEEPER, SPRITEMOVEDATA_WANDER, 1, 1, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronCityYoungster2Text, -1
	object_event 14,  6, SPRITE_CUTE_GIRL, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronCityLass2Text, -1
	object_event  3, 24, SPRITE_BLACK_BELT, SPRITEMOVEDATA_WALK_UP_DOWN, 4, 0, (1 << MORN) | (1 << EVE), 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronCityBlackBelt1Text, -1
	object_event  4, 25, SPRITE_BLACK_BELT, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, (1 << DAY) | (1 << NITE), 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronCityBlackBelt2Text, -1
	object_event 22,  8, SPRITE_PSYCHIC, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 4, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronCitySuperNerdText, -1
	object_event 22, 22, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 4, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronCityScientistText, -1
	object_event 11, 22, SPRITE_SILPH_EMPLOYEE, SPRITEMOVEDATA_SPINRANDOM_SLOW, 4, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronCitySilphEmployeeText, -1

SaffronCityFlyPoint:
	setflag ENGINE_FLYPOINT_SAFFRON
	endcallback

SaffronCitySetUpPaletteSwap:
	usepaletteswap .PaletteSwap
	endcallback

.PaletteSwap:
	paletteswap 0, 255, 20, 255, PAL_BG_WATER, PAL_BG_WATER, MrPsychicsHouseRoofPalettes
	paletteswap 10, 29, 5, 18, PAL_BG_GREEN, PAL_BG_GREEN, SilphCoRoofPalettes
	db -1 ; end

SaffronCityLass1Script:
	checkevent EVENT_RESTORED_POWER_TO_KANTO
	iftrue_jumptextfaceplayer SaffronCityLass1Text_ReturnedMachinePart
	jumpthistextfaceplayer

	text "A little girl who is an expert at"
	line "mimicking people lives here."

	para "She even mimics the people"
	line "she's conversing with."

	para "It's confusing."
	done

SaffronCityPokefanMScript:
	checkevent EVENT_RESTORED_POWER_TO_KANTO
	iftrue_jumptextfaceplayer SaffronCityPokefanMText_ReturnedMachinePart
	jumpthistextfaceplayer

	text "You came out from Johto?"

	para "You can zip back home if the"
	line "Magnet Train's running."
	done

SaffronCityFisherScript:
	checkevent EVENT_RESTORED_POWER_TO_KANTO
	iftrue_jumptextfaceplayer SaffronCityFisherText_ReturnedMachinePart
	jumpthistextfaceplayer

	text "Chew… Chew…"

	para "I hear there's big trouble"
	line "brewing at the Power Plant."

	para "Chew… Chew…"
	done


SaffronCityLass1Text_ReturnedMachinePart:
	text "The Copycat girl looked"
	line "unhappy."

	para "She said she lost her favorite"
	line "# Doll--Veemon."
	done


SaffronCityPokefanMText_ReturnedMachinePart:
	text "You came out from Johto?"

	para "You can zip back home by"
	line "hopping on the Magnet Train."
	done

SaffronCityCooltrainerMText:
	text "I went to the Gym, raring for"
	line "battles against trainers…"

	para "It turns out, I stumbled into"
	line "the Fighting Dojo next door."

	para "Boy, I was pretty embarrassed."
	done

SaffronCityCooltrainerFText:
	text "This is Silph Co., famous for"
	line "#mon merchandise."

	para "In the past,"

	para "Team Rocket wanted the"
	line "company because of that."
	done


SaffronCityFisherText_ReturnedMachinePart:
	text "Chew… Chew…"

	para "I hear there was big trouble at"
	line "the Power Plant."

	para "Chew… Chew…"
	line "Haaah, I'm full!"
	done

SaffronCityYoungster1Text:
	text "Going into an alley for the first"
	line "time makes me sorta anxious."
	done

SaffronCityYoungster2Text:
	text "There's a place called Trainer"
	line "House in Viridian"

	para "where trainers gather from all"
	line "over the place."
	done

SaffronCityLass2Text:
	text "Our city was featured on a"
	line "radio program."

	para "It's nice to hear praise for"
	line "your city,"

	para "but it's a bit embarrassing too."
	done

SaffronCityBlackBelt1Text:
	text "Every morning when I wake up I"
	line "run two laps around the city."

	para "It's a great way to start"
	line "the day!"
	done

SaffronCityBlackBelt2Text:
	text "If I was an item, I'd be"
	line "X Attack."

	para "I'm just brimming with power,"
	line "and the X makes it sound cool."
	done

SaffronCitySuperNerdText:
	text "There was a time when Psychic-"
	line "type #mon were believed"

	para "to be the strongest, and Bug"
	line "types the weakest."

	para "The irony is, Bug is super"
	line "effective against Psychic!"
	done

SaffronCityScientistText:
	text "The original Silph Scope had"
	line "some bugs, so we've been"

	para "working tirelessly on its"
	line "successor--the SilphScope2!"
	done

SaffronCitySilphEmployeeText:
	text "Silph is named after a mythical"
	line "spirit of the air."

	para "What that has to do with the"
	line "company's business,"

	para "I have no idea."
	done

SaffronCitySignText:
	text "Saffron City"

	para "Shining, Golden"
	line "Land of Commerce"
	done

SaffronGymSignText:
	text "Saffron City #mon Gym"
	line "Leader: Sabrina"

	para "The Mistress of Psychic #mon!"
	done

FightingDojoSignText:
	text "Everyone Welcome!"
	line "Fighting Dojo"
	done

SilphCoSignText:
	text "Silph Co."
	line "Office Building"
	done

MrPsychicsHouseSignText:
	text "Mr.Psychic's"
	line "House"
	done

SaffronCityMagnetTrainStationSignText:
	text "Saffron City Magnet Train"
	line "Station"
	done

PokemonTrainerFanClubSignText:
	text "#mon Trainer Fan Club"

	para "Many trainers have scribbled"
	line "their names here…"
	done

SaffronTrainerTips1Text:
	text "Trainer Tips"

	para "New SilphScope2 identifies even"
	line "the most well-disguised #mon!"
	done

SaffronTrainerTips2Text:
	text "Trainer Tips"

	para "Use Quick Balls early during a"
	line "battle. Later, use Timer Balls."

	para "They cost more than # Balls,"
	line "but they're more convenient."
	done
