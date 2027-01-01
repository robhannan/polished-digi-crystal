CeladonCity_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, CeladonCityFlyPoint
	callback MAPCALLBACK_CMDQUEUE, CeladonCitySetUpPaletteSwap

	def_warp_events
	warp_event  8,  9, CELADON_DEPT_STORE_1F, 1
	warp_event 22,  9, CELADON_MANSION_1F, 1
	warp_event 22,  3, CELADON_MANSION_1F, 3
	warp_event 23,  3, CELADON_MANSION_1F, 3
	warp_event 35,  9, CELADON_POKECENTER_1F, 1
	warp_event 22, 19, CELADON_GAME_CORNER, 1
	warp_event 27, 19, CELADON_GAME_CORNER_PRIZE_ROOM, 1
	warp_event 12, 29, CELADON_GYM, 1
	warp_event 25, 29, CELADON_CAFE, 1
	warp_event 29, 29, CELADON_CHIEF_HOUSE, 1
	warp_event 35, 29, CELADON_HOTEL_1F, 1
	warp_event 14,  9, CELADON_HOME_DECOR_STORE_1F, 1
	warp_event  5, 29, CELADON_UNIVERSITY_1F, 1
	warp_event 31,  9, EUSINES_HOUSE, 1
	warp_event 33, 19, CELADON_OLD_MAN_SPEECH_HOUSE, 1
	warp_event 37, 19, CELADON_DEVELOPMENT_SPEECH_HOUSE, 1
	warp_event  9,  9, CELADON_DEPT_STORE_1F, 2
	warp_event 23, 19, CELADON_GAME_CORNER, 2
	warp_event  6, 29, CELADON_UNIVERSITY_1F, 2
	warp_event 15,  9, CELADON_HOME_DECOR_STORE_1F, 2

	def_coord_events

	def_bg_events
	bg_event 11, 18, BGEVENT_JUMPTEXT, CeladonCitySignText
	bg_event 13, 29, BGEVENT_JUMPTEXT, CeladonGymSignText
	bg_event  3, 31, BGEVENT_JUMPTEXT, CeladonUniversitySignText
	bg_event 10,  9, BGEVENT_JUMPTEXT, CeladonCityDeptStoreSignText
	bg_event 16,  9, BGEVENT_JUMPTEXT, CeladonCityHomeDecorStoreSignText
	bg_event 19,  9, BGEVENT_JUMPTEXT, CeladonCityMansionSignText
	bg_event 21, 21, BGEVENT_JUMPTEXT, CeladonCityGameCornerSignText
	bg_event 27, 21, BGEVENT_JUMPTEXT, CeladonCityPrizeExchangeSignText
	bg_event 23, 29, BGEVENT_JUMPTEXT, CeladonCityCafeSignText
	bg_event 33, 29, BGEVENT_JUMPTEXT, CeladonCityHotelSignText
	bg_event 33, 21, BGEVENT_JUMPTEXT, CeladonCityTrainerTips1Text
	bg_event 21, 15, BGEVENT_JUMPTEXT, CeladonCityTrainerTips2Text
	bg_event 41, 16, BGEVENT_ITEM + PP_UP, EVENT_CELADON_CITY_HIDDEN_PP_UP

	def_object_events
	object_event  4, 15, SPRITE_RICH_BOY, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, CeladonCityScript, -1
	object_event 28, 11, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonCityFisherText, -1
	pokemon_event 29, 11, SAKUYAMON, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_WHITE_BLUE, CeladonCityPoliwrathText, -1
	object_event 24, 24, SPRITE_POKEFAN_F, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonCityTeacher1Text, -1
	object_event 17, 16, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonCityGramps1Text, -1
	object_event 10, 32, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_UP, 0, 0, (1 << DAY) | (1 << NITE), PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonCityGramps2Text, -1
	object_event  9, 31, SPRITE_PICNICKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, (1 << MORN) | (1 << EVE), PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonCityPicnickerText, -1
	object_event 22, 13, SPRITE_SCHOOLBOY, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonCityYoungster1Text, -1
	object_event 27, 32, SPRITE_CAMPER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonCityYoungster2Text, -1
	object_event 12, 13, SPRITE_TEACHER, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonCityTeacher2Text, -1
	object_event 10, 22, SPRITE_CUTE_GIRL, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonCityLassText_PCC, -1
	object_event 45, 10, SPRITE_BIG_SNORLAX, SPRITEMOVEDATA_SNORLAX, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_ROUTE_7_SNORLAX
	object_event 35, 23, SPRITE_CUTE_GIRL, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, PAL_NPC_BROWN, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonCityLassText, -1
	itemball_event 41,  7, MAX_ETHER, 1, EVENT_CELADON_CITY_MAX_ETHER
	cuttree_event 32, 34, EVENT_CELADON_CITY_CUT_TREE_1
	cuttree_event 40, 20, EVENT_CELADON_CITY_CUT_TREE_2

CeladonCityFlyPoint:
	setflag ENGINE_FLYPOINT_CELADON
	endcallback

CeladonCitySetUpPaletteSwap:
	usepaletteswap .PaletteSwap
	endcallback

.PaletteSwap:
	paletteswap 14, 35, 11, 25, PAL_BG_RED, PAL_BG_RED, GameCornerExteriorPalettes
	paletteswap 26, 255, 1, 15, PAL_BG_WATER, PAL_BG_WATER, PAL_BG_RED
	; The unswapped NULL case will keep whichever palette was chosen by the previous case
	paletteswap 28, 45, 21, 33, PAL_BG_WATER, NULL, CeladonHotelRoofPalettes
	db -1 ; end

CeladonCityScript:
	faceplayer
	opentext
	checkevent EVENT_LISTENED_TO_SWAGGER_INTRO
	iftruefwd CeladonCityTutorSwaggerScript
	writetext CeladonCityRichBoyText
	waitbutton
	setevent EVENT_LISTENED_TO_SWAGGER_INTRO
CeladonCityTutorSwaggerScript:
	writetext Text_CeladonCityTutorSwagger
	waitbutton
	checkitem SILVER_LEAF
	iffalsefwd .NoSilverLeaf
	writetext Text_CeladonCityTutorQuestion
	yesorno
	iffalsefwd .TutorRefused
	setval SWAGGER
	writetext ClearText
	special Special_MoveTutor
	ifequalfwd $0, .TeachMove
.TutorRefused
	jumpthisopenedtext

	text "Then goodbye!"
	done

.NoSilverLeaf
	jumpthisopenedtext

	text "…You have no Silver Leaf?"
	line "What a pity."
	done

.TeachMove
	takeitem SILVER_LEAF
	jumpthisopenedtext

	text "Behold! Your #mon has"
	line "learned to Swagger!"
	done

CeladonCityRichBoyText:
	text "Is my suit not bedazzling?"

	para "It turns heads when I swagger"
	line "down the street!"

	para "The people love me!"

	para "I'm in a generous mood today."
	done

Text_CeladonCityTutorSwagger:
	text "I shall teach your #mon to"
	line "Swagger like me"

	para "for merely a Silver Leaf."
	done


Text_CeladonCityTutorQuestion:
	text "You wish me to teach your"
	line "#mon Swagger?"
	done



CeladonCityFisherText:
	text "This Sakuyamon is my partner."

	para "It used to be Quiet,"

	para "but the manager lady in the"
	line "condo here brewed us some tea"

	para "with a Mint Leaf that made it"
	line "act more Jolly!"
	done

CeladonCityPoliwrathText:
	text "Sakuyamon: Croak!"
	done

CeladonCityTeacher1Text:
	text "I lost at the slot machines"
	line "again…"

	para "We girls also play the"
	line "slots now."

	para "You should check them out too."
	done

CeladonCityGramps1Text:
	text "Numemon have been appearing"
	line "lately."

	para "See that pond out in front of"
	line "the house?"

	para "Numemon live there now."

	para "Where did they come from? This"
	line "is a serious problem…"
	done

CeladonCityGramps2Text:
	text "Nihihi! This Gym is great! Only"
	line "girls are allowed here!"
	done

CeladonCityPicnickerText:
	text "It's our responsibility as"
	line "Gym trainers"

	para "to tend to these flowers."

	para "The University here also counts"
	line "it as practical gardening credit."
	done

CeladonCityYoungster1Text:
	text "Want to know a secret?"

	para "Celadon Condo has a hidden"
	line "back door."
	done

CeladonCityYoungster2Text:
	text "The restaurant there is having"
	line "an eating contest."

	para "There's one contestant from the"
	line "Sinnoh region this year."

	para "Just watching her go at it"
	line "makes me feel bloated…"
	done

CeladonCityTeacher2Text:
	text "Celadon Dept.Store has"
	line "the biggest"

	para "and best selection of"
	line "merchandise."

	para "If you can't get it there, you"
	line "can't get it anywhere."

	para "Gee… I sound like a sales clerk."
	done

CeladonCityLassText_PCC:
	text "I love being surrounded by"
	line "tall buildings!"

	para "Isn't it true that Goldenrod"
	line "#mon Center was made much,"

	para "much bigger?"

	para "That is so neat!"

	para "I wish we had a place like that"
	line "in Kanto…"
	done

CeladonCityLassText:
	text "#mon are offered as prizes at"
	line "the Game Corner."

	para "The poor things…"
	done

CeladonCitySignText:
	text "Celadon City"

	para "The City of Rainbow Dreams"
	done

CeladonGymSignText:
	text "Celadon City #mon Gym"
	line "Leader: Erika"

	para "The Nature-Loving Princess"
	done

CeladonUniversitySignText:
	text "Celadon University"

	para "“Growth Through Studying”"
	done

CeladonCityDeptStoreSignText:
	text "Find What You Need at"
	line "Celadon Dept.Store!"
	done

CeladonCityHomeDecorStoreSignText:
	text "Celadon Dept.Store"
	line "Home Decor Wing"
	done

CeladonCityMansionSignText:
	text "Celadon Condominiums"
	done

CeladonCityGameCornerSignText:
	text "The Playground for Everybody!"

	para "Celadon City"
	line "Game Corner"
	done

CeladonCityPrizeExchangeSignText:
	text "Coins exchanged for prizes!"
	line "Prize Exchange"
	done

CeladonCityCafeSignText:
	text "Celadon Diner"

	para "Eatathon Contest all day today!"
	done

CeladonCityHotelSignText:
	text "Celadon Hotel"

	para "Relax in our swimming pool!"
	done

CeladonCityTrainerTips1Text:
	text "Trainer Tips"

if DEF(FAITHFUL)
	para "Guard Spec."
else
	para "Guard Stats"
endc
	line "protects #mon"

	para "against stat reductions."

	para "Get your items at Celadon"
	line "Dept. Store!"
	done

CeladonCityTrainerTips2Text:
	text "Trainer Tips"

	para "Eevee is a #mon full"
	line "of potential."

	para "Try exposing it to many"
	line "different locations, times of"
	cont "day, and Digimentals."
	done
