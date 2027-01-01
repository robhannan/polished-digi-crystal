EcruteakCity_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, EcruteakCityFlyPoint

	def_warp_events
	warp_event 35, 22, ROUTE_42_ECRUTEAK_GATE, 1
	warp_event 35, 23, ROUTE_42_ECRUTEAK_GATE, 2
	warp_event 23, 11, ECRUTEAK_HOUSE, 1
	warp_event 17,  9, ECRUTEAK_SHRINE_OUTSIDE, 3
	warp_event 18,  9, ECRUTEAK_SHRINE_OUTSIDE, 4
	warp_event 23, 27, ECRUTEAK_POKECENTER_1F, 1
	warp_event  5, 21, ECRUTEAK_LUGIA_SPEECH_HOUSE, 1
	warp_event 23, 21, DANCE_THEATRE, 1
	warp_event 29, 21, ECRUTEAK_MART, 2
	warp_event  6, 27, ECRUTEAK_GYM, 1
	warp_event 13, 27, ECRUTEAK_ITEMFINDER_HOUSE, 1
	warp_event  5, 16, VALERIES_HOUSE, 1
	warp_event  5,  5, BURNED_TOWER_1F, 1
	warp_event  0, 22, ROUTE_38_ECRUTEAK_GATE, 3
	warp_event  0, 23, ROUTE_38_ECRUTEAK_GATE, 4
	warp_event 29, 27, ECRUTEAK_CHERISH_BALL_HOUSE, 1
	warp_event 13, 16, ECRUTEAK_DESTINY_KNOT_HOUSE, 1

	def_coord_events

	def_bg_events
	bg_event 15, 21, BGEVENT_JUMPTEXT, EcruteakCitySign
	bg_event  7, 27, BGEVENT_JUMPTEXT, EcruteakGymSign
	bg_event 21, 21, BGEVENT_JUMPTEXT, EcruteakDanceTheaterSign
	bg_event  7,  9, BGEVENT_JUMPTEXT, BurnedTowerSign
	bg_event 15, 11, BGEVENT_JUMPTEXT, EcruteakShrineSign
	bg_event 21, 11, BGEVENT_JUMPTEXT, EcruteakBarrierStationSign
	bg_event  9, 15, BGEVENT_JUMPTEXT, EcruteakCityAdvancedTips
	bg_event 25, 14, BGEVENT_ITEM + HYPER_POTION, EVENT_ECRUTEAK_CITY_HIDDEN_HYPER_POTION
	bg_event 33, 16, BGEVENT_ITEM + RARE_CANDY, EVENT_ECRUTEAK_CITY_HIDDEN_RARE_CANDY
	bg_event  1, 21, BGEVENT_ITEM + ULTRA_BALL, EVENT_ECRUTEAK_CITY_HIDDEN_ULTRA_BALL
	bg_event  6,  6, BGEVENT_ITEM + ETHER, EVENT_ECRUTEAK_CITY_HIDDEN_ETHER

	def_object_events
	object_event 20, 15, SPRITE_GRAMPS, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, EcruteakCityGramps1Text, -1
	object_event 20, 21, SPRITE_GRAMPS, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, EcruteakCityGramps2Text, -1
	object_event 20, 26, SPRITE_CUTE_GIRL, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, PAL_NPC_PURPLE, OBJECTTYPE_COMMAND, jumptextfaceplayer, EcruteakCityLass1Text, -1
	object_event  8, 10, SPRITE_CUTE_GIRL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, EcruteakCityLass2Script, -1
	object_event  9, 22, SPRITE_FISHER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakCityFisherScript, -1
	object_event 11, 16, SPRITE_SCHOOLBOY, SPRITEMOVEDATA_WANDER, 1, 1, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, EcruteakCityYoungsterText, -1
	object_event  3, 10, SPRITE_GRAMPS, SPRITEMOVEDATA_WANDER, 1, 1, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, EcruteakCityGramps3Text, EVENT_ECRUTEAK_CITY_GRAMPS
	object_event 11, 11, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, (1 << EVE) | (1 << NITE), 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, EcruteakCityHexManiacText, -1
	object_event 11, 11, SPRITE_SIGHTSEER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, (1 << MORN) | (1 << DAY), 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, EcruteakCitySightseerMText, -1
	pokemon_event 12, 11, SMEARGLE, SPRITEMOVEDATA_POKEMON, (1 << MORN) | (1 << DAY), PAL_MON_TAN_BROWN, EcruteakCitySmeargleText, -1
	object_event 16,  5, SPRITE_BIG_SNORLAX, SPRITEMOVEDATA_ARCH_TREE_LEFT, 0, 0, -1, PAL_NPC_COPY_BG_GREEN, OBJECTTYPE_COMMAND, end, NULL, -1
	object_event 19,  5, SPRITE_BIG_SNORLAX, SPRITEMOVEDATA_ARCH_TREE_RIGHT, 0, 0, -1, PAL_NPC_COPY_BG_GREEN, OBJECTTYPE_COMMAND, end, NULL, -1
	object_event 16,  9, SPRITE_BIG_SNORLAX, SPRITEMOVEDATA_ARCH_TREE_LEFT, 0, 0, -1, PAL_NPC_COPY_BG_GREEN, OBJECTTYPE_COMMAND, end, NULL, -1
	object_event 19,  9, SPRITE_BIG_SNORLAX, SPRITEMOVEDATA_ARCH_TREE_RIGHT, 0, 0, -1, PAL_NPC_COPY_BG_GREEN, OBJECTTYPE_COMMAND, end, NULL, -1
	object_event 23, 18, SPRITE_PAGODA, SPRITEMOVEDATA_PAGODA_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, end, NULL, -1
	object_event 24, 18, SPRITE_PAGODA, SPRITEMOVEDATA_PAGODA_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, end, NULL, -1

EcruteakCityFlyPoint:
	setflag ENGINE_FLYPOINT_ECRUTEAK
	endcallback

EcruteakCityLass2Script:
	checkevent EVENT_RELEASED_THE_BEASTS
	iftrue_jumptextfaceplayer EcruteakCityLass2Text_ReleasedBeasts
	jumpthistextfaceplayer

	text "The tower that used to"
	line "be here…"

	para "My grandma told me it used to"
	line "be much taller."
	done

EcruteakCityFisherScript:
	checkevent EVENT_JASMINE_RETURNED_TO_GYM
	iftrue_jumptextfaceplayer EcruteakCityFisherText_JasmineReturned
	jumpthistextfaceplayer

	text "I heard a rumor about"
	line "Olivine Lighthouse."

	para "The #mon that serves as the"
	line "beacon fell ill."

	para "Sounds like they are in trouble."
	done

EcruteakCityGramps1Text:
	text "Ecruteak used to have"
	line "two towers:"

	para "one each in the east and west."
	done

EcruteakCityGramps2Text:
	text "Ah, child."

	para "Have you learned to dance like"
	line "the Kimono Girls?"

	para "If you go to their Dance"
	line "Theater,"

	para "an odd old man will give you"
	line "something nice, I hear."
	done

EcruteakCityLass1Text:
	text "I'm going to get my #mon"
	line "blessed at the shrine."

	para "Care to join me?"
	done

EcruteakCityHexManiacText:
	text "Spirits of #mon haunt"
	line "this place…"
	done

EcruteakCitySightseerMText:
	text "Ecruteak has such an incredible"
	line "history."

	para "Smeargle and I traveled here to"
	line "draw it."
	done

EcruteakCitySmeargleText:
	text "Smeargle: Smeer!"
	done


EcruteakCityLass2Text_ReleasedBeasts:
	text "Three big #mon ran off in"
	line "different directions. What"
	cont "were they?"
	done


EcruteakCityFisherText_JasmineReturned:
	text "The #mon at Olivine"
	line "Lighthouse has been cured."

	para "Boats can safely sail out to sea"
	line "at night again."
	done

EcruteakCityYoungsterText:
	text "I hear #mon are rampaging at"
	line "the Lake of Rage."

	para "I'd like to see that."
	done

EcruteakCityGramps3Text:
	text "In the distant past…"

	para "This tower burned in a fire."

	para "Three nameless #mon"
	line "perished in it."

	para "A rainbow-colored #mon"
	line "descended from the sky"

	para "and resurrected them…"

	para "It's a legend that has been"
	line "passed down"

	para "by Ecruteak Gym Leaders."

	para "Me?"

	para "I was a trainer way back"
	line "when. Hohoho!"
	done

EcruteakCitySign:
	text "Ecruteak City"
	line "A Historical City"

	para "Where the Past"
	line "Meets the Present"
	done

EcruteakGymSign:
	text "Ecruteak City #mon Gym"
	line "Leader: Morty"

	para "The Mystic Seer of the Future"
	done

EcruteakCityAdvancedTips:
	text "Advanced Tips!"

	para "Some #mon you encounter may"
	line "have a rare ability,"

	para "also known as a hidden Ability!"

	para "A hatched #mon also has a"
	line "low chance"

	para "to have a hidden Ability."
	done

EcruteakDanceTheaterSign:
	text "Ecruteak Dance Theater"
	done

BurnedTowerSign:
	text "Burned Tower"

	para "It was destroyed by a"
	line "mysterious fire."

	para "Please stay away, as it"
	line "is unsafe."
	done

EcruteakShrineSign:
	text "Ecruteak Shrine"

	para "“Life is a lamp-flame before"
	line "a wind.”"
	done

EcruteakBarrierStationSign:
	text "Barrier Station to Bell Tower"

	para "No Trespassing by the Unworthy"
	done
