ViridianCity_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, ViridianCityFlyPoint

	def_warp_events
	warp_event 30,  7, VIRIDIAN_GYM, 1
	warp_event 21,  5, VIRIDIAN_NICKNAME_SPEECH_HOUSE, 1
	warp_event 21, 15, TRAINER_HOUSE_1F, 1
	warp_event 29, 19, VIRIDIAN_MART, 2
	warp_event 23, 25, VIRIDIAN_POKECENTER_1F, 1
	warp_event 20, 33, ROUTE_1_VIRIDIAN_GATE, 1
	warp_event 21, 33, ROUTE_1_VIRIDIAN_GATE, 2
	warp_event 21,  9, VIRIDIAN_SCHOOL_HOUSE, 1

	def_coord_events

	def_bg_events
	bg_event 17, 17, BGEVENT_JUMPTEXT, ViridianCitySignText
	bg_event 31,  7, BGEVENT_JUMPTEXT, ViridianGymSignText
	bg_event 19,  1, BGEVENT_JUMPTEXT, ViridianCityTrainerTips1Text
	bg_event 21, 29, BGEVENT_JUMPTEXT, ViridianCityTrainerTips2Text
	bg_event 24, 16, BGEVENT_JUMPTEXT, TrainerHouseSignText

	def_object_events
	object_event 18,  5, SPRITE_GRAMPS, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianCityCoffeeGramps, -1
	object_event 30,  8, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ViridianCityGrampsNearGym, EVENT_BLUE_IN_CINNABAR
	object_event 33,  8, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ViridianCityGrampsNearGym, EVENT_VIRIDIAN_GYM_BLUE
	object_event  6, 23, SPRITE_FAT_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ViridianCityDreamEaterFisher, -1
	object_event 17, 21, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_WANDER, 3, 3, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianCityYoungsterText, -1
	object_event 31, 23, SPRITE_SCHOOLBOY, SPRITEMOVEDATA_WANDER, 1, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianCityYoungster2Text, -1
	cuttree_event 14,  4, EVENT_VIRIDIAN_CITY_CUT_TREE_1
	cuttree_event  8, 22, EVENT_VIRIDIAN_CITY_CUT_TREE_2

ViridianCityFlyPoint:
	setflag ENGINE_FLYPOINT_VIRIDIAN
	endcallback

ViridianCityCoffeeGramps:
	faceplayer
	opentext
	writetext ViridianCityCoffeeGrampsQuestionText
	yesorno
	iffalse_jumpopenedtext ViridianCityCoffeeGrampsDoubtedText
	jumpthisopenedtext

	text "Good, good."

	para "Yes, I was something out of the"
	line "ordinary, let me tell you!"
	done

ViridianCityGrampsNearGym:
	checkevent EVENT_BLUE_IN_CINNABAR
	iftrue_jumptextfaceplayer ViridianCityGrampsNearGymBlueReturnedText
	jumpthistextfaceplayer

	text "This Gym didn't have a"
	line "Chosen Child until recently."

	para "A young man from Pallet became"
	line "the Chosen Child,"

	para "but he's often away."
	done

ViridianCityDreamEaterFisher:
	faceplayer
	opentext
	checkevent EVENT_LISTENED_TO_DREAM_EATER_INTRO
	iftruefwd ViridianCityTutorDreamEaterScript
	writetext ViridianCityDreamEaterFisherText
	waitbutton
	setevent EVENT_LISTENED_TO_DREAM_EATER_INTRO
ViridianCityTutorDreamEaterScript:
	writetext Text_ViridianCityTutorDreamEater
	waitbutton
	checkitem SILVER_LEAF
	iffalsefwd .NoSilverLeaf
	writetext Text_ViridianCityTutorQuestion
	yesorno
	iffalsefwd .TutorRefused
	setval DREAM_EATER
	writetext ClearText
	special Special_MoveTutor
	ifequalfwd $0, .TeachMove
.TutorRefused
	jumpopenedtext Text_ViridianCityTutorRefused

.NoSilverLeaf
	jumpthisopenedtext

	text "You don't have any Silver"
	line "Leaves…"
	done

.TeachMove
	takeitem SILVER_LEAF
	jumpthisopenedtext

	text "Now your #mon knows how to"
	line "use Dream Eater…"

	para "…Zzzzz…"
	done

ViridianCityCoffeeGrampsQuestionText:
	text "Hey, kid!"

	para "I just had a double shot of"
	line "espresso, and I am wired!"

	para "I need to talk to someone, so"
	line "you'll have to do!"

	para "I might not look like much now,"

	para "but I was an expert at"
	line "catching #mon."

	para "Do you believe me?"
	done


ViridianCityCoffeeGrampsDoubtedText:
	text "What? You little whelp!"

	para "If I were just a bit younger, I'd"
	line "show you a thing or two. Humph!"
	done


ViridianCityGrampsNearGymBlueReturnedText:
	text "Are you going to battle"
	line "the Chosen Child?"

	para "Good luck to you. You'll need it."
	done

ViridianCityDreamEaterFisherText:
	text "Yawn!"

	para "I must have dozed off in"
	line "the sun."

	para "…I had this dream about a"
	line "Tapirmon eating my dream. And…"

	para "I learned how to eat dreams…"

	para "Ooh, this is too spooky!"
	line "But now…"
	done

Text_ViridianCityTutorDreamEater:
	text "I can teach your #mon to"
	line "eat dreams."

	para "I just want a Silver Leaf"
	line "in exchange."
	done


Text_ViridianCityTutorQuestion:
	text "Should I teach your #mon"
	line "Dream Eater?"
	done

Text_ViridianCityTutorRefused: ; text > text
	text "OK…"
	done


ViridianCityYoungsterText:
	text "I heard that there are"
	line "many items"

	para "on the ground in Viridian"
	line "Forest."
	done

ViridianCityYoungster2Text:
	text "The leader of Team Rocket was"
	line "in charge here for a time,"

	para "but one day three years ago"
	line "he vanished."

	para "He wasn't usually at the"
	line "Gym anyway…"
	done

ViridianCitySignText:
	text "Viridian City"

	para "The Eternally Green Paradise"
	done

ViridianGymSignText:
	text "Viridian City #mon Gym"
	line "Chosen Child: …"

	para "The rest of the text is"
	line "illegible…"
	done

ViridianCityTrainerTips1Text:
	text "Tamer Tips"

	para "Catch #mon and expand"
	line "your collection!"

	para "The more you have, the easier"
	line "it is to fight!"
	done

ViridianCityTrainerTips2Text:
	text "Tamer Tips"

	para "The world is a big place!"

	para "Don't just run or Fly"
	line "everywhere--look around you!"

	para "You'll find new and exciting"
	line "things!"
	done

TrainerHouseSignText:
	text "Tamer House"

	para "The Club for Top"
	line "Tamer Battles"
	done
