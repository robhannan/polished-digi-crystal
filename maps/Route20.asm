Route20_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 70,  9, SEAFOAM_ISLANDS_1F, 1
	warp_event 62,  5, SEAFOAM_ISLANDS_1F, 4

	def_coord_events

	def_bg_events
	bg_event 69, 11, BGEVENT_JUMPTEXT, CinnabarGymSignText
	bg_event 65,  7, BGEVENT_JUMPTEXT, SeafoamIslandsSignText
	bg_event 21, 11, BGEVENT_ITEM + STARDUST, EVENT_ROUTE_20_HIDDEN_STARDUST

	def_object_events
	object_event 99, 10, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmerfNicole, -1
	object_event 78, 13, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_SPINCOUNTERCLOCKWISE, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmerfLori, -1
	object_event 32,  4, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmerfMayu, -1
	object_event 62, 14, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerSwimmerfLeona, -1
	object_event  8,  6, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmermCameron, -1
	object_event 77,  3, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmermLuis, -1
	object_event 88,  8, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmermElmo, -1
	object_event 18, 12, SPRITE_PICNICKER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerPicnickerCheyenne, -1
	object_event 25, 14, SPRITE_PICNICKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 5, GenericTrainerPicnickerAdrian, -1
	object_event 13, 14, SPRITE_CAMPER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerCamperPedro, -1
	object_event 46,  9, SPRITE_BIRD_KEEPER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerBird_keeperBert, -1
	object_event 69,  5, SPRITE_BIRD_KEEPER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerBird_keeperErnie, -1
	itemball_event 72,  3, BIG_PEARL, 1, EVENT_ROUTE_20_BIG_PEARL
	object_event -4, 10, SPRITE_BLUE, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_BLUE_IN_CINNABAR
	itemball_event -2, -2, MAGMARIZER, 1, EVENT_CINNABAR_ISLAND_MAGMARIZER

GenericTrainerSwimmerfNicole:
	generictrainer SWIMMERF, NICOLE, EVENT_BEAT_SWIMMERF_NICOLE, SwimmerfNicoleSeenText, SwimmerfNicoleBeatenText

	text "Swimming exercises your"
	line "full body."

	para "It's really good for you."
	done

SwimmerfNicoleSeenText:
	text "I feel so much lighter in water."
	done

SwimmerfNicoleBeatenText:
	text "Oh, no!"
	done

GenericTrainerSwimmerfLori:
	generictrainer SWIMMERF, LORI, EVENT_BEAT_SWIMMERF_LORI, SwimmerfLoriSeenText, SwimmerfLoriBeatenText

	text "Surf is no longer the only HM"
	line "move you use in water."
	done

SwimmerfLoriSeenText:
	text "What an impressive collection of"
	line "Gym Badges. We should battle!"
	done

SwimmerfLoriBeatenText: ; text > text
	text "No!"
	done

GenericTrainerSwimmerfMayu:
	generictrainer SWIMMERF, MAYU, EVENT_BEAT_SWIMMERF_MAYU, .SeenText, .BeatenText

	text "I was trying to see how long I"
	line "could hold my breath!"
	done

.SeenText:
	text "Mmph? Mmmph mmmmphh?"

	para "Mmmmph mmmmmppphh!"
	done

.BeatenText:
	text "Pwah!"
	done

GenericTrainerSwimmerfLeona:
	generictrainer SWIMMERF, LEONA, EVENT_BEAT_SWIMMERF_LEONA, .SeenText, .BeatenText

	text "Your #mon--are you following"
	line "the latest trend in teams?"
	done

.SeenText:
	text "Look! It's my very best swimsuit"
	line "and my very best #mon!"
	done

.BeatenText:
	text "Ohhh!"
	done

GenericTrainerSwimmermCameron:
	generictrainer SWIMMERM, CAMERON, EVENT_BEAT_SWIMMERM_CAMERON, SwimmermCameronSeenText, SwimmermCameronBeatenText

	text "Besides the sea, I can also"
	line "swim in ponds and rivers."
	done

SwimmermCameronSeenText:
	text "I guess it's impossible to swim"
	line "all the way to Johto."
	done

SwimmermCameronBeatenText:
	text "Aiyah!"
	done

GenericTrainerSwimmermLuis:
	generictrainer SWIMMERM, SWIMMERM_LUIS, EVENT_BEAT_SWIMMERM_LUIS, .SeenText, .BeatenText

	text "All right! Next time I'll wear"
	line "party swim trunks!"
	done

.SeenText:
	text "I've worn my best swim"
	line "trunks today!"
	done

.BeatenText:
	text "Even with my best pants, I just"
	line "didn't win."
	done

GenericTrainerSwimmermElmo:
	generictrainer SWIMMERM, ELMO, EVENT_BEAT_SWIMMERM_ELMO, .SeenText, .BeatenText

	text "Maybe I should go back"
	line "to fishing…"
	done

.SeenText:
	text "I used to be a Fisherman."

	para "I've grown to love swimming"
	line "so much,"

	para "I'm always in my swim trunks!"
	done

.BeatenText: ; text > text
	text "Ulp…"
	done

GenericTrainerPicnickerCheyenne:
	generictrainer PICNICKER, CHEYENNE, EVENT_BEAT_PICNICKER_CHEYENNE, .SeenText, .BeatenText

	text "If I'm with #mon, I don't mind"
	line "losing so much!"
	done

.SeenText:
	text "When I was a kid, I only played"
	line "inside the house."

	para "Now I love playing outside"
	line "with #mon!"
	done

.BeatenText:
	text "Argh!"
	done

GenericTrainerPicnickerAdrian:
	generictrainer PICNICKER, ADRIAN, EVENT_BEAT_PICNICKER_ADRIAN, .SeenText, .BeatenText

	text "Even though I lost, I had fun!"
	done

.SeenText:
	text "Are you in a hurry?"

	para "How about a quick battle break?"
	done

.BeatenText:
	text "Aaahh… that's it."
	done

GenericTrainerCamperPedro:
	generictrainer CAMPER, PEDRO, EVENT_BEAT_CAMPER_PEDRO, .SeenText, .BeatenText

	text "If you forget your blanket,"

	para "you can snuggle up to a"
	line "warm #mon!"
	done

.SeenText:
	text "Have you ever gone camping"
	line "with #mon?"
	done

.BeatenText:
	text "You're strong!"
	done

GenericTrainerBird_keeperBert:
	generictrainer BIRD_KEEPER, BERT, EVENT_BEAT_BIRD_KEEPER_BERT, .SeenText, .BeatenText

	text "That was an incredible battle!"

	para "I've got goose bumps!"
	done

.SeenText:
	text "Found it! A tamer that I can"
	line "enjoy fighting!"
	done

.BeatenText:
	text "I lost with all my strength!"
	done

GenericTrainerBird_keeperErnie:
	generictrainer BIRD_KEEPER, ERNIE, EVENT_BEAT_BIRD_KEEPER_ERNIE, .SeenText, .BeatenText

	text "You're something special!"
	done

.SeenText:
	text "Hey, hey. Will you battle me?"
	done

.BeatenText:
	text "That was pretty incredible."
	done

CinnabarGymSignText:
	text "Seafoam Islands"

	para "…What does this notice say?"

	para "Cinnabar Gym"
	line "Chosen Child: Matt"
	done

SeafoamIslandsSignText:
	text "Seafoam Islands"
	done
