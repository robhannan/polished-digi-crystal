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

	text "Hey, you! Trainer from Johto!"
	line "Brock is tough."

	para "He'll punish you if you don't"
	line "take him seriously."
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

	para "Are you battling the Gym"
	line "Leaders of Kanto?"

	para "They're strong and dedicated"
	line "people,"

	para "just like Johto's Gym Leaders."
	done

PewterGymStatue:
	gettrainername BROCK, 1, STRING_BUFFER_4
	checkflag ENGINE_BOULDERBADGE
	iftruefwd .Beaten
	jumpstd gymstatue1
.Beaten:
	jumpstd gymstatue2

BrockIntroText:
	text "Brock: Wow, it's not often that"
	line "we get a challenger from Johto."

	para "I'm Brock, the Pewter Gym"
	line "Leader."

	para "I'm an expert on Rock-type"
	line "#mon."

	para "My #mon are impervious to"
	line "most physical attacks."

	para "You'll have a hard time"
	line "inflicting any damage."

	para "Come on!"
	done

BrockWinLossText:
	text "Brock: Your #mon's powerful"
	line "attacks overcame my rock-hard"
	cont "defense…"

	para "You're stronger than I"
	line "expected…"

	para "Go ahead--take this Crest."
	done

BrockBoulderBadgeText:
	text "Brock: <PLAYER>, thanks."

	para "I enjoyed battling you, even"
	line "though I am a bit upset."

	para "I'll give you the TM for Rock"
	line "Slide, too."
	done

BrockFightDoneText:
	text "Brock: The world is huge."

	para "There are still many strong"
	line "trainers like you."

	para "Just wait and see. I'm going to"
	line "become a lot stronger too."
	done

CamperJerrySeenText:
	text "The trainers of this Gym use"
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
