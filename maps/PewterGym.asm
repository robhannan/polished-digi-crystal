PewterGym_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 13, PEWTER_CITY, 2
	warp_event  5, 13, PEWTER_CITY, 2

	def_coord_events

	def_bg_events
	bg_event  2, 11, BGEVENT_READ, PewterGymStatue
	bg_event  7, 11, BGEVENT_READ, PewterGymStatue

	def_object_events
	object_event  5,  1, SPRITE_BROCK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, PewterGymBrockScript, -1
	object_event  2,  7, SPRITE_CAMPER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerCamperJerry, -1
	object_event  7,  5, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerHikerEdwin, -1
	object_event  6, 11, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 1, PewterGymGuyScript, -1

PewterGymBrockScript:
	faceplayer
	opentext
	checkflag ENGINE_BOULDERBADGE
	iftruefwd .FightDone
	writetext BrockIntroText
	waitbutton
	closetext
	winlosstext BrockWinLossText, 0
	loadtrainer BROCK, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_BROCK
	setevent EVENT_BEAT_CAMPER_JERRY
	setevent EVENT_BEAT_HIKER_EDWIN
	opentext
	setflag ENGINE_BOULDERBADGE
	verbosegivekeyitem CREST_LOVE
	callstd kantopostgymevents
.FightDone:
	checkevent EVENT_GOT_TM48_ROCK_SLIDE
	iftrue_jumpopenedtext BrockFightDoneText
	writetext BrockBoulderBadgeText
	promptbutton
	verbosegivetmhm TM_ROCK_SLIDE
	setevent EVENT_GOT_TM48_ROCK_SLIDE
	jumpthisopenedtext

	text "It can sometimes cause your foe"
	line "to flinch."
	done

GenericTrainerCamperJerry:
	generictrainer CAMPER, JERRY, EVENT_BEAT_CAMPER_JERRY, CamperJerrySeenText, CamperJerryBeatenText

	text "Hey, you! Tamer from Johto!"
	line "Sora is tough."

	para "She's kind to everyone, but she"
	line "won't go easy on you!"
	done

GenericTrainerHikerEdwin:
	generictrainer HIKER, EDWIN, EVENT_BEAT_HIKER_EDWIN, HikerEdwinSeenText, HikerEdwinBeatenText

	text "Phew… Broken in pieces."
	done

PewterGymGuyScript:
	checkevent EVENT_BEAT_BROCK
	iftrue_jumptextfaceplayer PewterGymGuyWinText
	jumpthistextfaceplayer

	text "Yo! Champ in making! You're"
	line "really rocking."

	para "Are you battling the Chosen"
	line "Children of Kanto?"

	para "The tamers here use rocks,"
	line "but Sora took over, and her"

	para "partners fly."

	para "So use the Rock-type against"
	line "them! Electric and Ice work too."
	done

PewterGymStatue:
	gettrainername BROCK, 1, STRING_BUFFER_4
	checkflag ENGINE_BOULDERBADGE
	iftruefwd .Beaten
	jumpstd gymstatue1
.Beaten:
	jumpstd gymstatue2

BrockIntroText:
	text "Sora: Wow, you came all the way"
	line "from Johto? You must be tired!"

	para "Have you eaten? Are your"
	line "#mon OK? …Sorry. I worry"

	para "about everyone."

	para "I'm Sora, the Chosen Child"
	line "of the Pewter Gym."

	para "My partners are all graceful,"
	line "but don't think that means we're"

	para "soft."

	para "We fight for the ones we love."
	line "Let's go, Biyomon!"
	done

BrockWinLossText:
	text "Sora: That was beautiful. I can"
	line "tell how much your partners"

	para "love you."

	para "Go ahead, take the Crest of"
	line "Love."
	done

BrockBoulderBadgeText:
	text "Sora: <PLAYER>, thank you."

	para "With that Crest, Biyomon and its"
	line "kin can Warp Digivolve to"

	para "Phoenixmon."

	para "I'll give you the TM for Rock"
	line "Slide, too. Look out for it if you"

	para "like to fly!"
	done

BrockFightDoneText:
	text "Sora: I used to think I didn't"
	line "know what love was."

	para "It turned out I was giving it to"
	line "everyone all along."

	para "Take care of yourself, OK?"
	done

CamperJerrySeenText:
	text "The tamers of this Gym use"
	line "Rock-type #mon."

	para "The Rock-type has high Defense."

	para "Battles could end up going a"
	line "long time."

	para "Are you ready for this?"
	done

CamperJerryBeatenText:
	text "I have to win these battles…"
	done

HikerEdwinSeenText: ; text > text
	text "R-r-r-R-R--CRASH!"
	done

HikerEdwinBeatenText: ; text > text
	text "BOOM!"
	done


PewterGymGuyWinText:
	text "Yo! Champ in making! That Gym"
	line "didn't give you much trouble."

	para "The way you took charge was"
	line "really inspiring."

	para "I mean that seriously."
	done
