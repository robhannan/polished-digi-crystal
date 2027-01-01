Route32Coast_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 55, UNION_CAVE_B1F_SOUTH, 4
	warp_event 17, 49, ROUTE_32_COAST_HOUSE, 1
	warp_event  8, 42, HIDDEN_TREE_GROTTO, 1

	def_coord_events

	def_bg_events
	bg_event 15, 27, BGEVENT_JUMPTEXT, Route32CoastTrainerTipsText
	bg_event  5, 57, BGEVENT_JUMPTEXT, Route32CoastUnionCaveSignText
	bg_event 17, 32, BGEVENT_ITEM + LEVEL_BALL, EVENT_ROUTE_32_COAST_HIDDEN_LEVEL_BALL
	bg_event  5, 43, BGEVENT_ITEM + HYPER_POTION, EVENT_ROUTE_32_COAST_HIDDEN_HYPER_POTION
	bg_event 14,  6, BGEVENT_ITEM + ELIXIR, EVENT_ROUTE_32_COAST_HIDDEN_ELIXIR
	bg_event  8, 41, BGEVENT_JUMPSTD, treegrotto, HIDDENGROTTO_ROUTE_32_COAST
	bg_event  9, 41, BGEVENT_JUMPSTD, treegrotto, HIDDENGROTTO_ROUTE_32_COAST

	def_object_events
	object_event  9,  5, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerSwimmermMichel, -1
	object_event 18, 65, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_DARK_RED, OBJECTTYPE_TRAINER, 4, TrainerSwimmermLucas, -1
	object_event 20,  6, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerSwimmerfAlison, -1
	object_event 23, 15, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_SPINCOUNTERCLOCKWISE, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerSwimmerfStephanie, -1
	object_event 17, 21, SPRITE_BIRD_KEEPER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_DARK_BLUE, OBJECTTYPE_TRAINER, 4, TrainerBird_keeperPowell, -1
	object_event 14, 60, SPRITE_COSPLAYER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerCosplayerChloe, -1
	object_event 24, 60, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerFisherKiley, -1
	object_event  6, 20, SPRITE_CAMPER, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerCamperCraig, -1
	object_event 11, 43, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerLassLayla, -1
	object_event 25, 33, SPRITE_COOL_DUDE, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerCoupleFoxandrae1, -1
	object_event 25, 34, SPRITE_CUTE_GIRL, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerCoupleFoxandrae2, -1
	object_event  6, 59, SPRITE_LASS, SPRITEMOVEDATA_WANDER, 1, 1, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route32CoastLassText, -1
	fruittree_event 21, 49, FRUITTREE_ROUTE_32_COAST, ASPEAR_BERRY, PAL_NPC_BROWN
	itemball_event  5, 16, WHITE_HERB, 1, EVENT_ROUTE_32_COAST_WHITE_HERB
	object_event 21, 61, SPRITE_FLOATING_BALL, SPRITEMOVEDATA_POKEMON, 0, 0, -1, 0, OBJECTTYPE_ITEMBALL, PLAYEREVENT_ITEMBALL, SOFT_SAND, 1, EVENT_ROUTE_32_COAST_SOFT_SAND

GenericTrainerSwimmermMichel:
	generictrainer SWIMMERM, MICHEL, EVENT_BEAT_SWIMMERM_MICHEL, .SeenText, .BeatenText

	text "Lesson learned--do warm-up"
	line "exercises."
	done

.SeenText:
	text "I was waiting for you!"

	para "Let's battle!"
	line "Now!"
	done

.BeatenText:
	text "Oh, ouch!"
	line "I got a cramp!"
	done

TrainerSwimmermLucas:
	trainer SWIMMERM, LUCAS, EVENT_BEAT_SWIMMERM_LUCAS, .SeenText, .BeatenText, 0, .Script, TRAINERPAL_DARK_SWIMMERM

.Script:
	endifjustbattled
	jumpthistextfaceplayer

	text "Rainbows caused by sunlight"
	line "appear opposite"

	para "the sun in the sky."

	para "Interesting, huh?"
	done

.SeenText:
	text "Reflecting and refracting light"
	line "through water"

	para "droplets creates a rainbow."
	done

.BeatenText:
	text "That battle was full of color!"
	done

GenericTrainerSwimmerfAlison:
	generictrainer SWIMMERF, ALISON, EVENT_BEAT_SWIMMERF_ALISON, .SeenText, .BeatenText

	text "Inhale…"
	line "Exhale…"

	para "Isn't this refreshing?"
	done

.SeenText:
	text "Before battling you must"
	line "breathe deeply."
	done

.BeatenText:
	text "Glub… I inhaled some seawater…"
	done

GenericTrainerSwimmerfStephanie:
	generictrainer SWIMMERF, STEPHANIE, EVENT_BEAT_SWIMMERF_STEPHANIE, .SeenText, .BeatenText

	text "Sound travels faster in water"
	line "than in air."

	para "Neat, isn't it?"
	done

.SeenText:
	text "Did you hear that?"
	done

.BeatenText:
	text "Boo!"
	done

TrainerBird_keeperPowell:
	trainer BIRD_KEEPER, POWELL, EVENT_BEAT_BIRD_KEEPER_POWELL, .SeenText, .BeatenText, 0, .Script, TRAINERPAL_DARK_BIRD_KEEPER

.Script:
	endifjustbattled
	jumpthistextfaceplayer

	text "My #mon can use Fly even"
	line "while fainted,"

	para "so I can still get home."

	para "Convenient, eh?"
	done

.SeenText:
	text "I can't swim, so I flew here on"
	line "my #mon."
	done

.BeatenText:
	text "Oh no! My #mon!"
	done

GenericTrainerCosplayerChloe:
	generictrainer COSPLAYER, CHLOE, EVENT_BEAT_COSPLAYER_CHLOE, .SeenText, .BeatenText

	text "When I'm dressed like this,"

	para "people say I'm the cutest"
	line "wherever I go."
	done

.SeenText:
	text "Like my costume? It's super"
	line "effective!"
	done

.BeatenText:
	text "Well, that wasn't very effective…"
	done

GenericTrainerFisherKiley:
	generictrainer FISHER, KILEY, EVENT_BEAT_FISHER_KILEY, .SeenText, .BeatenText

	text "You have to have a good Rod if"
	line "you want to catch good #mon."
	done

.SeenText:
	text "Heh, I'm on a roll today. How"
	line "about a battle, kid?"
	done

.BeatenText:
	text "Oof. I wasn't lucky that time."
	done

GenericTrainerCamperCraig:
	generictrainer CAMPER, CRAIG, EVENT_BEAT_CAMPER_CRAIG, .SeenText, .BeatenText

	text "Adventure lives outside"
	line "your tent,"

	para "so get out there and have"
	line "a blast!"
	done

.SeenText:
	text "Nothing beats the great"
	line "outdoors!"
	done

.BeatenText:
	text "I'm one happy Camper."
	done

GenericTrainerLassLayla:
	generictrainer LASS, LAYLA, EVENT_BEAT_LASS_LAYLA, .SeenText, .BeatenText

	text "If you make a wish and tell"
	line "someone what it is, it won't"
	cont "come true!"
	done

.SeenText:
	text "If you had one wish, what would"
	line "it be?"
	done

.BeatenText:
	text "Don't tell me your wish, though!"
	done

GenericTrainerCoupleFoxandrae1:
	generictrainer COUPLE, FOXANDRAE1, EVENT_BEAT_COUPLE_FOX_AND_RAE, .SeenText, .BeatenText

	text "Fox: Our teamwork as a Couple"
	line "wasn't enough this time."
	done

.SeenText:
	text "Fox: Come on, Rae, let's battle!"
	done

.BeatenText:
	text "Fox: You beat Rae and me…"
	done

GenericTrainerCoupleFoxandrae2:
	generictrainer COUPLE, FOXANDRAE2, EVENT_BEAT_COUPLE_FOX_AND_RAE, .SeenText, .BeatenText

	text "Rae: We lost, but we're still a"
	line "happy Couple."
	done

.SeenText:
	text "Rae: Hey Fox, why don't we have"
	line "a battle?"
	done

.BeatenText:
	text "Rae: How could you beat Fox"
	line "and me?"
	done

Route32CoastLassText:
	text "Pant, pant…"

	para "I finally got through that cave."

	para "It was much bigger than"
	line "I'd expected."

	para "I got too tired to explore the"
	line "whole thing, so I came outside."
	done

Route32CoastTrainerTipsText:
	text "Trainer Tips"

	para "A #mon with the Pickup ability"
	line "might hold"

	para "an item after a battle!"
	done

Route32CoastUnionCaveSignText:
	text "Union Cave"
	line "Ahead"
	done
