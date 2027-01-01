Route14_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events

	def_coord_events

	def_bg_events
	bg_event 15, 12, BGEVENT_JUMPTEXT, Route14SignText

	def_object_events
	object_event 13,  8, SPRITE_POKEFAN_M, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerPokefanmTrevor, -1
	object_event 11, 22, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerPokefanmCarter, -1
	object_event 11, 29, SPRITE_BIRD_KEEPER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerBird_keeperRoy, -1
	object_event 15, 15, SPRITE_BIRD_KEEPER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerBird_keeperJosh, -1
	object_event  4, 19, SPRITE_SCHOOLBOY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerSchoolboyConnor, -1
	object_event  4, 17, SPRITE_SCHOOLBOY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerSchoolboyTorin, -1
	object_event  4, 15, SPRITE_SCHOOLBOY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerSchoolboyTravis, -1
	object_event  9, 17, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerTeacherClarice, -1
	object_event  7,  7, SPRITE_TEACHER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, trade, NPC_TRADE_KIM, -1
	cuttree_event  4,  9, EVENT_ROUTE_14_CUT_TREE_1
	cuttree_event 10, 18, EVENT_ROUTE_14_CUT_TREE_2
	cuttree_event  3, 25, EVENT_ROUTE_14_CUT_TREE_3
	fruittree_event  5, 12, FRUITTREE_ROUTE_14, CUSTAP_BERRY, PAL_NPC_RED

GenericTrainerPokefanmTrevor:
	generictrainer POKEFANM, TREVOR, EVENT_BEAT_POKEFANM_TREVOR, PokefanmTrevorSeenText, PokefanmTrevorBeatenText

	text "If only there were an easy way"
	line "to identify"

	para "where I got my #mon…"

	para "Oh! I can just check its stats!"
	done

PokefanmTrevorSeenText:
	text "Hi. Did you know…?"

	para "#mon get more friendly"

	para "if you train them in a place that"
	line "they remember."
	done

PokefanmTrevorBeatenText:
	text "Where did I meet this Patamon?"
	done

GenericTrainerPokefanmCarter:
	generictrainer POKEFANM, CARTER, EVENT_BEAT_POKEFANM_CARTER, PokefanmCarterSeenText, PokefanmCarterBeatenText

	text "Garurumon, Guilmon and"
	line "Nyokomon…"

	para "I think that's a well-balanced"
	line "mix."
	done

PokefanmCarterSeenText:
	text "Let me tell you, I had a hard"
	line "time catching my prized #mon."
	done

PokefanmCarterBeatenText:
	text "Awaaah!"
	done

GenericTrainerBird_keeperRoy:
	generictrainer BIRD_KEEPER, ROY, EVENT_BEAT_BIRD_KEEPER_ROY, Bird_keeperRoySeenText, Bird_keeperRoyBeatenText

	text "You have #mon that know the"
	line "HM move Fly,"

	para "don't you? I envy you."
	done

Bird_keeperRoySeenText:
	text "My dream is to fly with my"
	line "beloved bird #mon."
	done

Bird_keeperRoyBeatenText:
	text "I can dream, but I can't"
	line "ever fly…"
	done

GenericTrainerBird_keeperJosh:
	generictrainer BIRD_KEEPER, BIRD_KEEPER_JOSH, EVENT_BEAT_BIRD_KEEPER_JOSH, .SeenText, .BeatenText

	text "Maybe I should lie and say I'm"
	line "in the heavyweight class…"
	done

.SeenText:
	text "My weight puts me in the"
	line "featherweight class!"

	para "…Huh? What do you mean that"
	line "doesn't sound very strong?"
	done

.BeatenText:
	text "I lost as lightly as a feather"
	line "floats!"
	done

GenericTrainerSchoolboyConnor:
	generictrainer SCHOOLBOY, SCHOOLBOY_CONNOR, EVENT_BEAT_SCHOOLBOY_CONNOR, .SeenText, .BeatenText

	text "Don't rush, and take the road"
	line "one step at a time."

	para "Great advice!"
	done

.SeenText:
	text "I can't wait to go home and drop"
	line "off my Bag!"
	done

.BeatenText:
	text "I was in too much of a hurry."
	done

GenericTrainerSchoolboyTorin:
	generictrainer SCHOOLBOY, TORIN, EVENT_BEAT_SCHOOLBOY_TORIN, .SeenText, .BeatenText

	text "All right! Next time, I won't"
	line "make any mistakes!"
	done

.SeenText:
	text "It's good to put what you learn"
	line "to use immediately!"
	done

.BeatenText:
	text "I see. I see."
	done

GenericTrainerSchoolboyTravis:
	generictrainer SCHOOLBOY, TRAVIS, EVENT_BEAT_SCHOOLBOY_TRAVIS, .SeenText, .BeatenText

	text "Maybe I should join your"
	line "study sessions!"
	done

.SeenText:
	text "Do you have after-school"
	line "study sessions?"
	done

.BeatenText:
	text "So strong…"
	done

GenericTrainerTeacherClarice:
	generictrainer TEACHER_F, CLARICE, EVENT_BEAT_TEACHER_CLARICE, .SeenText, .BeatenText

	text "Don't relax just 'cause you won."

	para "Once you get home, you should"
	line "do a full review!"
	done

.SeenText:
	text "All right, let's get this #mon"
	line "battle started!"
	done

.BeatenText:
	text "All right! That concludes"
	line "today's battle."
	done

Route14SignText:
	text "Route 14"

	para "Fuchsia City - Lavender Town"
	done
