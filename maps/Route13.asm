Route13_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events

	def_coord_events

	def_bg_events
	bg_event 35, 13, BGEVENT_JUMPTEXT, Route13TrainerTips1Text
	bg_event 53,  5, BGEVENT_JUMPTEXT, Route13TrainerTips2Text
	bg_event 51, 11, BGEVENT_JUMPTEXT, Route13SignText
	bg_event 17, 13, BGEVENT_JUMPTEXT, Route13DirectionsSignText
	bg_event 36, 13, BGEVENT_ITEM + CALCIUM, EVENT_ROUTE_13_HIDDEN_CALCIUM
	bg_event  5, 15, BGEVENT_ITEM + DIGIMENTAL_FATE, EVENT_ROUTE_13_HIDDEN_OVAL_STONE

	def_object_events
	object_event  5,  5, SPRITE_CAMPER, SPRITEMOVEDATA_SPINCOUNTERCLOCKWISE, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerCamperClark, -1
	object_event 16,  6, SPRITE_PICNICKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerPicnickerGinger, -1
	object_event 60, 11, SPRITE_BIRD_KEEPER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 5, GenericTrainerBird_keeperPerry, -1
	object_event 64,  1, SPRITE_BIRD_KEEPER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerBird_keeperBret, -1
	object_event 34,  5, SPRITE_CAMPER, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerCamperTanner, -1
	object_event 65,  9, SPRITE_PICNICKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerPicnickerPiper, -1
	object_event 52,  6, SPRITE_COOL_DUDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerCoupleTimandsue1, -1
	object_event 53,  6, SPRITE_CUTE_GIRL, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerCoupleTimandsue2, -1
	object_event 38,  8, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerPokefanmJoshua, -1
	object_event 14, 10, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerHikerKenny, -1
	object_event 25,  6, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerPokefanmAlex, -1
	object_event 21, 13, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_PURPLE, OBJECTTYPE_SCRIPT, 0, Route13GrampsScript, -1
	cuttree_event 54,  4, EVENT_ROUTE_13_CUT_TREE

Route13GrampsScript:
	special CheckIfTrendyPhraseIsLucky
	iftruefwd .lucky
	jumpthistextfaceplayer

	text "I can't see Lucky Island today…"

	para "But I know it's appeared before!"
	done

.lucky
	jumpthistextfaceplayer

	text "I can see Lucky Island today!"
	line "What a spectacle!"
	done

GenericTrainerCamperClark:
	generictrainer CAMPER, CLARK, EVENT_BEAT_CAMPER_CLARK, .SeenText, .BeatenText

	text "It doesn't matter what kind of"
	line "prep work you've done."

	para "If you lose, you lose."
	done

.SeenText:
	text "Collect water! Don't let the fire"
	line "go out!"

	para "Look out for wild #mon!"

	para "Let's go, Campfire!"
	done

.BeatenText:
	text "Pfuuuuhh…"
	done

GenericTrainerPicnickerGinger:
	generictrainer PICNICKER, GINGER, EVENT_BEAT_PICNICKER_GINGER, .SeenText, .BeatenText

	text "You can communicate with"
	line "#mon"

	para "through whistling instead"
	line "of words!"
	done

.SeenText:
	text "Why do I always get the urge to"
	line "whistle outdoors?"
	done

.BeatenText:
	text "Tweeee!"
	done

GenericTrainerBird_keeperPerry:
	generictrainer BIRD_KEEPER, PERRY, EVENT_BEAT_BIRD_KEEPER_PERRY, Bird_keeperPerrySeenText, Bird_keeperPerryBeatenText

	text "Your #mon are remarkably"
	line "well-trained."
	done

Bird_keeperPerrySeenText:
	text "Agility is the key attribute of"
	line "bird #mon."
	done

Bird_keeperPerryBeatenText:
	text "You beat me with your speed…"
	done

GenericTrainerBird_keeperBret:
	generictrainer BIRD_KEEPER, BRET, EVENT_BEAT_BIRD_KEEPER_BRET, Bird_keeperBretSeenText, Bird_keeperBretBeatenText

	text "If you groom them, #mon"
	line "get happy."
	done

Bird_keeperBretSeenText:
	text "Check out my #mon."

	para "Just look at their coloring and"
	line "their plumage."
	done

Bird_keeperBretBeatenText:
	text "Shoot!"
	line "Not good enough!"
	done

GenericTrainerCamperTanner:
	generictrainer CAMPER, TANNER, EVENT_BEAT_CAMPER_TANNER, .SeenText, .BeatenText

	text "I figured it would be easy to"
	line "knock you out…"
	done

.SeenText:
	text "I can fit in a quick battle while"
	line "preparing a meal!"
	done

.BeatenText:
	text "Oh, I'm hungry…"
	done

GenericTrainerPicnickerPiper:
	generictrainer PICNICKER, PIPER, EVENT_BEAT_PICNICKER_PIPER, .SeenText, .BeatenText

	text "The way you were walking made"
	line "me think I could win."
	done

.SeenText:
	text "How about we bring out your"
	line "#mon and mine for a battle?"
	done

.BeatenText:
	text "Oh, that's too bad…"
	done

GenericTrainerCoupleTimandsue1:
	generictrainer COUPLE, TIMANDSUE1, EVENT_BEAT_COUPLE_TIM_AND_SUE, .SeenText, .BeatenText

	text "Tim: If you've beaten her, you"
	line "must be strong!"
	done

.SeenText:
	text "Tim: I'll give you a little hint."

	para "My girlfriend's stronger than me!"
	done

.BeatenText:
	text "Tim: You're the strongest!"
	done

GenericTrainerCoupleTimandsue2:
	generictrainer COUPLE, TIMANDSUE2, EVENT_BEAT_COUPLE_TIM_AND_SUE, .SeenText, .BeatenText

	text "Sue: That strength of yours…"
	line "I've got it!"

	para "Are you in love?"
	done

.SeenText:
	text "Sue: Women who don't take love"
	line "seriously might get hurt."
	done

.BeatenText:
	text "Sue: Wa ha…"
	done

GenericTrainerPokefanmAlex:
	generictrainer POKEFANM, ALEX, EVENT_BEAT_POKEFANM_ALEX, PokefanmAlexSeenText, PokefanmAlexBeatenText

	text "Doesn't everyone wish to"
	line "someday be a king?"
	done

PokefanmAlexSeenText:
	text "Bow down before my regal"
	line "#mon!"
	done

PokefanmAlexBeatenText:
	text "How… How dare you mock"
	line "royalty!"
	done

GenericTrainerPokefanmJoshua:
	generictrainer POKEFANM, JOSHUA, EVENT_BEAT_POKEFANM_JOSHUA, PokefanmJoshuaSeenText, PokefanmJoshuaBeatenText

	text "You look like you have"
	line "many #mon,"

	para "but Gatomon is still the best."
	done

PokefanmJoshuaSeenText:
	text "Nihihi! Would you like to battle"
	line "my Gatomon gang?"
	done

PokefanmJoshuaBeatenText:
	text "Pi-Gatomon!"
	done

GenericTrainerHikerKenny:
	generictrainer HIKER, KENNY, EVENT_BEAT_HIKER_KENNY, HikerKennySeenText, HikerKennyBeatenText

	text "Geological features don't appear"
	line "to change."

	para "But they actually change, little"
	line "by little."
	done

HikerKennySeenText:
	text "I should go to Rock Tunnel to"
	line "get myself an Armdilomon."
	done

HikerKennyBeatenText:
	text "I lost…"
	done

Route13TrainerTips1Text:
	text "Trainer Tips"

	para "Look! Right there, at the left"
	line "side of the post."
	done

Route13TrainerTips2Text:
	text "Trainer Tips"

	para "Some #mon need items"
	line "to evolve."

	para "If you're lucky,"

	para "a wild #mon can be found"
	line "holding its own evolution item!"
	done

Route13SignText:
	text "Route 13"

	para "North to Silence Bridge"
	done

Route13DirectionsSignText:
	text "North to Lavender Town"

	para "West to Fuchsia City"
	done
