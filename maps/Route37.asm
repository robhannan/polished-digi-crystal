Route37_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, SunnyCallback

	def_warp_events

	def_coord_events

	def_bg_events
	bg_event  5,  3, BGEVENT_JUMPTEXT, Route37SignText
	bg_event  4,  2, BGEVENT_ITEM + ETHER, EVENT_ROUTE_37_HIDDEN_ETHER

	def_object_events
	object_event 16,  8, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_SCRIPT, 0, SunnyScript, EVENT_ROUTE_37_SUNNY_OF_SUNDAY
	object_event  6, 12, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerTwinsToriandtil1, -1
	object_event  7, 12, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerTwinsToriandtil2, -1
	object_event 14, 11, SPRITE_PSYCHIC, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerPsychicGreg, -1
	object_event  4,  6, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerBeautyCallie, -1
	object_event  9,  6, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_DARK_BLUE, OBJECTTYPE_TRAINER, 3, TrainerBeautyCassandra, -1
	object_event 10,  1, SPRITE_CAMPER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, Route37TKScript, -1
	object_event 11,  1, SPRITE_PICNICKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, Route37KariScript, -1
	fruittree_event 13,  5, FRUITTREE_ROUTE_37_1, RED_APRICORN, PAL_NPC_RED
	fruittree_event 16,  5, FRUITTREE_ROUTE_37_2, BLU_APRICORN, PAL_NPC_BLUE
	fruittree_event 15,  7, FRUITTREE_ROUTE_37_3, BLK_APRICORN, PAL_NPC_BLACK
	fruittree_event  1, 24, FRUITTREE_ROUTE_36, RAWST_BERRY, PAL_NPC_TEAL

	object_const_def
	const ROUTE37_SUNNY

SunnyCallback:
	readvar VAR_WEEKDAY
	ifequalfwd SUNDAY, .SunnyAppears
	disappear ROUTE37_SUNNY
	endcallback

.SunnyAppears:
	appear ROUTE37_SUNNY
	endcallback

Route37TKScript:
	checkevent EVENT_GOT_DIGIMENTAL_OF_HOPE
	iftrue_jumptextfaceplayer Route37TKAfterText
	faceplayer
	opentext
	writetext Route37TKText
	promptbutton
	verbosegiveitem DIGIMENTAL_HOPE, iffalse_endtext
	setevent EVENT_GOT_DIGIMENTAL_OF_HOPE
	jumpopenedtext Route37TKAfterText

Route37KariScript:
	checkevent EVENT_GOT_DIGIMENTAL_OF_LIGHT
	iftrue_jumptextfaceplayer Route37KariAfterText
	faceplayer
	opentext
	writetext Route37KariText
	promptbutton
	verbosegiveitem DIGIMENTAL_LIGHT, iffalse_endtext
	setevent EVENT_GOT_DIGIMENTAL_OF_LIGHT
	jumpopenedtext Route37KariAfterText

Route37TKText:
	text "T.K.: Hey! You're the trainer"
	line "who's been beating all the Gyms,"

	para "right?"

	para "I'm T.K., and this is Kari. We're"
	line "visiting our friends in Johto."

	para "I have a spare one of these."
	line "Never lose hope, OK?"
	done

Route37TKAfterText:
	text "T.K.: The Digimental of Hope"
	line "turns a Patamon into"

	para "Pegasusmon."

	para "I run a Gym in Kanto. Come and"
	line "battle me someday!"
	done

Route37KariText:
	text "Kari: Ken's Gym in Ecruteak is so"
	line "dark that you can't see the"

	para "floor."

	para "He isn't scary, though. He's one"
	line "of our friends."

	para "Here, take a little light with"
	line "you."
	done

Route37KariAfterText:
	text "Kari: The Digimental of Light"
	line "turns a Salamon into Nefertimon."

	para "My brother Tai is a Gym Leader"
	line "in Kanto too. I hope you get to"

	para "meet him!"
	done

GenericTrainerTwinsToriandtil1:
	generictrainer TWINS, ANNANDANNE1, EVENT_BEAT_TWINS_ANN_AND_ANNE, TwinsToriandtil1SeenText, TwinsToriandtil1BeatenText

	text "Til: I can tell what my sister"
	line "and my #mon are thinking."
	done

GenericTrainerTwinsToriandtil2:
	generictrainer TWINS, ANNANDANNE2, EVENT_BEAT_TWINS_ANN_AND_ANNE, TwinsToriandtil2SeenText, TwinsToriandtil2BeatenText

	text "Tori: We share the same"
	line "feelings as our #mon."
	done

GenericTrainerPsychicGreg:
	generictrainer PSYCHIC_T, GREG, EVENT_BEAT_PSYCHIC_GREG, PsychicGregSeenText, PsychicGregBeatenText

	text "Putting #mon to sleep or"
	line "paralyzing them are good"
	cont "battle techniques."
	done

SunnyScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_MAGNET_FROM_SUNNY
	iftruefwd SunnySundayScript
	readvar VAR_WEEKDAY
	ifnotequal SUNDAY, SunnyNotSundayScript
	checkevent EVENT_MET_SUNNY_OF_SUNDAY
	iftruefwd .MetSunny
	writetext MeetSunnyText
	promptbutton
	setevent EVENT_MET_SUNNY_OF_SUNDAY
.MetSunny:
	writetext SunnyGivesGiftText
	promptbutton
	verbosegiveitem MAGNET, iffalsefwd SunnyDoneScript
	setevent EVENT_GOT_MAGNET_FROM_SUNNY
	jumpthisopenedtext

	text "Sunny: That thing…"

	para "Um…"

	para "…What was it now…"

	para "…"

	para "Oh! I remember now!"

	para "A #mon that knows Electric"
	line "moves should hold it."

	para "My sis Monica said it powers up"
	line "Electric moves!"
	done

SunnySundayScript:
	writetext SunnySundayText
	waitbutton
SunnyDoneScript:
	endtext

SunnyNotSundayScript:
	jumpthisopenedtext

	text "Sunny: Isn't today Sunday?"
	line "Um… I forgot!"
	done

GenericTrainerBeautyCallie:
	generictrainer BEAUTY, CALLIE, EVENT_BEAT_BEAUTY_CALLIE, BeautyCallieSeenText, BeautyCallieBeatenText

	text "Wow, you're cute and skilled too!"
	done

TrainerBeautyCassandra:
	trainer BEAUTY, CASSANDRA, EVENT_BEAT_BEAUTY_CASSANDRA, BeautyCassandraSeenText, BeautyCassandraBeatenText, 0, .Script, TRAINERPAL_DARK_BEAUTY

.Script:
	endifjustbattled
	jumpthistextfaceplayer

	text "People like you are skilled even"
	line "though they're young…"
	done

TwinsToriandtil1SeenText:
	text "Til: Tori and I are in this"
	line "together!"
	done

TwinsToriandtil1BeatenText:
TwinsToriandtil2BeatenText:
	text "Til & Tori: Nnn… A little"
	line "too strong."
	done

TwinsToriandtil2SeenText:
	text "Tori: Til and I are in this"
	line "together!"
	done

PsychicGregSeenText:
	text "#mon can't do a thing if they"
	line "are asleep."

	para "I'll show you how scary that is!"
	done

PsychicGregBeatenText:
	text "I lost. That's pretty sad…"
	done

MeetSunnyText:
	text "Sunny: Hi!"

	para "I'm Sunny of Sunday, meaning"
	line "it's Sunday today!"
	done

SunnyGivesGiftText:
	text "I was told to give you this if I"
	line "saw you!"
	done


SunnySundayText:
	text "Sunny: My sisters and brothers"
	line "are Monica, Tuscany, Wesley,"
	cont "Arthur, Frieda and Santos."

	para "They're all older than me!"
	done


BeautyCallieSeenText:
	text "Oh, you're a cute little trainer!"

	para "Why don't you battle me?"
	done

BeautyCallieBeatenText:
	text "You're good…"
	done

BeautyCassandraSeenText:
	text "Hey hey there, you young"
	line "trainer!"

	para "Won't you battle with me?"
	done

BeautyCassandraBeatenText:
	text "Wow, you're strong…"
	done

Route37SignText:
	text "Route 37"
	done
