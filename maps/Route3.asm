Route3_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, Route3FlyPoint

	def_warp_events
	warp_event 68,  5, MOUNT_MOON_1F, 1
	warp_event 59,  5, ROUTE_3_CABLE_CAR_GATE, 1

	def_coord_events

	def_bg_events
	bg_event 63, 19, BGEVENT_JUMPTEXT, Route3MtMoonSquareSignText
	bg_event 11, 21, BGEVENT_ITEM + DIGIMENTAL_LOVE, EVENT_ROUTE_3_HIDDEN_MOON_STONE
	bg_event  8, 19, BGEVENT_JUMPTEXT, Route3MeteoriteText
	bg_event  8, 21, BGEVENT_JUMPTEXT, Route3MeteoriteText
	bg_event  9, 21, BGEVENT_JUMPTEXT, Route3MeteoriteText
	bg_event 12, 19, BGEVENT_JUMPTEXT, Route3MeteoriteText
	bg_event 14, 21, BGEVENT_JUMPTEXT, Route3MeteoriteText
	bg_event 15, 21, BGEVENT_JUMPTEXT, Route3MeteoriteText

	def_object_events
	object_event 12, 11, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerYoungsterRegis, -1
	object_event 17,  7, SPRITE_YOUNGSTER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerYoungsterJimmy, -1
	object_event 25,  7, SPRITE_YOUNGSTER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerYoungsterWarren, -1
	object_event 30, 16, SPRITE_FIREBREATHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerFirebreatherOtis, -1
	object_event 60, 14, SPRITE_FIREBREATHER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerFirebreatherBurt, -1
	object_event 44, 12, SPRITE_BLACK_BELT, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerBlackbeltManford, -1
	object_event 52, 22, SPRITE_BLACK_BELT, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerBlackbeltAnder, -1
	object_event 38, 10, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerHikerBruce, -1
	object_event 61, 23, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 5, GenericTrainerHikerDwight, -1
	object_event 14, 16, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerAceDuoZacandjen1, -1
	object_event 15, 16, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerAceDuoZacandjen2, -1
	itemball_event 36, 18, BIG_ROOT, 1, EVENT_ROUTE_3_BIG_ROOT

Route3FlyPoint:
	setflag ENGINE_FLYPOINT_MT_MOON
	endcallback

GenericTrainerYoungsterRegis:
	generictrainer YOUNGSTER, REGIS, EVENT_BEAT_YOUNGSTER_REGIS, .SeenText, .BeatenText

	text "Looks like I need more training!"
	done

.SeenText:
	text "Youngster? Goodness, how rude!"

	para "Call me Shorts Boy!"
	done

.BeatenText:
	text "That is…"
	line "Fail Boy…"
	done

GenericTrainerYoungsterJimmy:
	generictrainer YOUNGSTER, JIMMY, EVENT_BEAT_YOUNGSTER_JIMMY, .SeenText, .BeatenText

	text "I wear shorts the whole"
	line "year round."

	para "That's my fashion policy."
	done

.SeenText:
	text "I can run like the wind!"
	done

.BeatenText:
	text "Blown away!"
	done

GenericTrainerYoungsterWarren:
	generictrainer YOUNGSTER, WARREN, EVENT_BEAT_YOUNGSTER_WARREN, .SeenText, .BeatenText

	text "You looked strong."

	para "I was afraid to take you on…"
	done

.SeenText:
	text "Hmmm… I don't know what to do…"
	done

.BeatenText:
	text "I knew I'd lose…"
	done

GenericTrainerFirebreatherOtis:
	generictrainer FIREBREATHER, OTIS, EVENT_BEAT_FIREBREATHER_OTIS, .SeenText, .BeatenText

	text "When it rains, it's hard to"
	line "get ignition…"
	done

.SeenText:
	text "Ah! The weather's as fine"
	line "as ever."
	done

.BeatenText:
	text "It's sunny, but I'm all wet…"
	done

GenericTrainerFirebreatherBurt:
	generictrainer FIREBREATHER, BURT, EVENT_BEAT_FIREBREATHER_BURT, .SeenText, .BeatenText

	text "The greatest fire-breather in"
	line "Kanto, that's me."

	para "But not the best trainer…"
	done

.SeenText:
	text "Step right up and take a look!"
	done

.BeatenText:
	text "Yow! That's hot!"
	done

GenericTrainerBlackbeltManford:
	generictrainer BLACKBELT_T, MANFORD, EVENT_BEAT_BLACKBELT_MANFORD, .SeenText, .BeatenText

	text "You must have trained under a"
	line "well-known master!"
	done

.SeenText:
	text "Slow down and give me the"
	line "chance to defeat you!"
	done

.BeatenText:
	text "I've been beaten at my"
	line "own game…"
	done

GenericTrainerBlackbeltAnder:
	generictrainer BLACKBELT_T, ANDER, EVENT_BEAT_BLACKBELT_ANDER, .SeenText, .BeatenText

	text "You came all the way from"
	line "Johto?"

	para "You must be very persistent!"
	done

.SeenText:
	text "Wait a moment! Come fight me!"
	done

.BeatenText:
	text "You did it…"
	done

GenericTrainerHikerBruce:
	generictrainer HIKER, BRUCE, EVENT_BEAT_HIKER_BRUCE, .SeenText, .BeatenText

	text "All right, guess I should carry"
	line "my Bag again!"
	done

.SeenText:
	text "My Bag is digging into"
	line "my shoulders!"

	para "I'll take a break and have"
	line "a battle!"
	done

.BeatenText:
	text "Feh."
	done

GenericTrainerHikerDwight:
	generictrainer HIKER, DWIGHT, EVENT_BEAT_HIKER_DWIGHT, .SeenText, .BeatenText

	text "Greeting someone you"
	line "don't know…"

	para "That's the best thing about"
	line "mountains!"
	done

.SeenText:
	text "Peace!"

	para "When you meet the unknown on"
	line "a mountain road,"

	para "all you want is peace, right?"
	done

.BeatenText:
	text "Peace--even though I lost!"
	done

GenericTrainerAceDuoZacandjen1:
	generictrainer ACE_DUO, ZACANDJEN1, EVENT_BEAT_ACE_DUO_ZAC_AND_JEN, .SeenText, .BeatenText

	text "Zac: Your future looks"
	line "promising."
	done

.SeenText:
	text "Zac: Really, you want to"
	line "battle us?"

	para "You've got a lot of courage for"
	line "someone so young."
	done

.BeatenText:
	text "Zac: You weren't bluffing…"
	done

GenericTrainerAceDuoZacandjen2:
	generictrainer ACE_DUO, ZACANDJEN2, EVENT_BEAT_ACE_DUO_ZAC_AND_JEN, .SeenText, .BeatenText

	text "Jen: I'm looking forward"
	line "to seeing"

	para "what kind of trainer you'll"
	line "become."
	done

.SeenText:
	text "Jen: Huh? You'd like to go up"
	line "against us? Great!"
	done

.BeatenText:
	text "Jen: You're so much stronger"
	line "than I thought."
	done

Route3MeteoriteText:
	text "Never seen a stone like"
	line "this before!"

	para "Could it be…"
	line "a meteorite from space?"
	done

Route3MtMoonSquareSignText:
	text "Mt.Moon Tunnel"
	done
