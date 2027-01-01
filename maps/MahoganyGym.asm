MahoganyGym_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 17, MAHOGANY_TOWN, 3
	warp_event  5, 17, MAHOGANY_TOWN, 3

	def_coord_events

	def_bg_events
	bg_event  3, 15, BGEVENT_READ, MahoganyGymStatue
	bg_event  6, 15, BGEVENT_READ, MahoganyGymStatue

	def_object_events
	object_event  5,  3, SPRITE_PRYCE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, MahoganyGymPryceScript, -1
	object_event  4,  6, SPRITE_SKIER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerSkierRoxanne, -1
	object_event  0, 17, SPRITE_BOARDER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerBoarderRonald, -1
	object_event  9, 17, SPRITE_SKIER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerSkierClarissa, -1
	object_event  5,  9, SPRITE_BOARDER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerBoarderBrad, -1
	object_event  2,  4, SPRITE_BOARDER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerBoarderDouglas, -1
	object_event  7, 15, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, MahoganyGymGuyScript, -1

MahoganyGymPryceScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_PRYCE
	iftruefwd .FightDone
	writetext PryceText_Intro
	waitbutton
	closetext
	winlosstext PryceText_Impressed, 0
	loadtrainer PRYCE, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_PRYCE
	opentext
	givebadge GLACIERBADGE, JOHTO_REGION
	; Begin Team Rocket takeover of Radio Tower
	setflag ENGINE_ROCKETS_IN_RADIO_TOWER
	setevent EVENT_GOLDENROD_CITY_CIVILIANS
	setevent EVENT_RADIO_TOWER_BLACKBELT_BLOCKS_STAIRS
	clearevent EVENT_GOLDENROD_CITY_ROCKET_SCOUT
	clearevent EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	clearevent EVENT_USED_THE_CARD_KEY_IN_THE_RADIO_TOWER
	specialphonecall SPECIALCALL_WEIRDBROADCAST
	setevent EVENT_MAHOGANY_TOWN_POKEFAN_M_BLOCKS_EAST
	setmapscene MAHOGANY_TOWN, SCENE_MAHOGANYTOWN_NOOP
.FightDone:
	checkevent EVENT_GOT_TM67_AVALANCHE
	iftrue_jumpopenedtext PryceText_CherishYourPokemon
	setevent EVENT_BEAT_SKIER_ROXANNE
	setevent EVENT_BEAT_SKIER_CLARISSA
	setevent EVENT_BEAT_BOARDER_RONALD
	setevent EVENT_BEAT_BOARDER_BRAD
	setevent EVENT_BEAT_BOARDER_DOUGLAS
	writetext PryceText_GlacierBadgeSpeech
	promptbutton
	verbosegiveitem DIGIMENTAL_FATE, iffalse_endtext
	writetext PryceText_GlacierBadgeSpeech2
	promptbutton
	verbosegivetmhm TM_AVALANCHE
	setevent EVENT_GOT_TM67_AVALANCHE
	jumpthisopenedtext

	text "That TM contains Avalanche."

	para "It deals more damage if the"
	line "user was hurt first."

	para "Mahogany winters are rough,"
	line "huh?"
	done

GenericTrainerSkierRoxanne:
	generictrainer SKIER, ROXANNE, EVENT_BEAT_SKIER_ROXANNE, SkierRoxanneSeenText, SkierRoxanneBeatenText

	text "If you don't skate with"
	line "precision,"

	para "you won't get far in this Gym."
	done

GenericTrainerSkierClarissa:
	generictrainer SKIER, CLARISSA, EVENT_BEAT_SKIER_CLARISSA, SkierClarissaSeenText, SkierClarissaBeatenText

	text "I shouldn't have been bragging"
	line "about my skiing…"
	done

GenericTrainerBoarderRonald:
	generictrainer BOARDER, RONALD, EVENT_BEAT_BOARDER_RONALD, BoarderRonaldSeenText, BoarderRonaldBeatenText

	text "I think there's a move a #mon"
	line "can use while it's frozen."
	done

GenericTrainerBoarderBrad:
	generictrainer BOARDER, BRAD, EVENT_BEAT_BOARDER_BRAD, BoarderBradSeenText, BoarderBradBeatenText

	text "This Gym is great. I love"
	line "boarding with my #mon!"
	done

GenericTrainerBoarderDouglas:
	generictrainer BOARDER, DOUGLAS, EVENT_BEAT_BOARDER_DOUGLAS, BoarderDouglasSeenText, BoarderDouglasBeatenText

	text "The secret behind Willis's"
	line "power…"

	para "He raised two partners side by"
	line "side since he was little."

	para "They know each other's moves"
	line "by heart!"
	done

MahoganyGymGuyScript:
	checkevent EVENT_BEAT_PRYCE
	iftrue_jumptextfaceplayer MahoganyGymGuyWinText
	jumpthistextfaceplayer

	text "Willis came here all the way"
	line "from America."

	para "His twin partners cover for each"
	line "other, and Rapidmon is as fast"

	para "as they come."

	para "Fighting-type moves hit"
	line "Rapidmon hard. Bring some!"
	done

MahoganyGymStatue:
	gettrainername PRYCE, 1, STRING_BUFFER_4
	checkflag ENGINE_GLACIERBADGE
	iftruefwd .Beaten
	jumpstd gymstatue1
.Beaten:
	readvar VAR_BADGES
	ifgreater 14, .LyraToo
	jumpstd gymstatue2
.LyraToo
	jumpstd gymstatue3

PryceText_Intro:
	text "Hey, welcome! I'm Willis, from"
	line "Colorado."

	para "I grew up with twin partners,"
	line "Terriermon and Lopmon."

	para "Then one day one of them got"
	line "lost, and for years I kept"

	para "running after the past."

	para "I don't run anymore. We face"
	line "things together now."

	para "So come on! Two partners are"
	line "better than one!"
	done

PryceText_Impressed:
	text "Momentai! That's what"
	line "Terriermon always says."

	para "It means take it easy. I guess I"
	line "took it too easy!"

	para "You deserve this Badge."
	done

PryceText_GlacierBadgeSpeech2:
	text "That's the Digimental of Fate."
	line "It's one of the golden ones!"

	para "It takes a Terriermon straight"
	line "to Rapidmon Armor. No kidding!"

	para "Oh, and you can have this too."
	done

PryceText_GlacierBadgeSpeech:
	text "That Badge will let your #mon"
	line "use Whirlpool to cross"

	para "whirlpools."

	para "And this is a gift from all three"
	line "of us."
	done

PryceText_CherishYourPokemon:
	text "You and your #mon will be"
	line "together for many years to"

	para "come."

	para "Don't ever let go of them!"
	done

BoarderRonaldSeenText:
	text "I'll freeze your #mon, so you"
	line "can't do a thing!"
	done

BoarderRonaldBeatenText:
	text "Darn. I couldn't do a thing."
	done

BoarderBradSeenText:
	text "This Gym has a slippery floor."

	para "It's fun, isn't it?"

	para "But hey--we're not playing"
	line "games here!"
	done

BoarderBradBeatenText:
	text "Do you see how serious we are?"
	done

BoarderDouglasSeenText:
	text "I know Willis's secret."
	done

BoarderDouglasBeatenText:
	text "OK. I'll tell you Willis's secret."
	done

SkierRoxanneSeenText:
	text "To get to Willis, our Gym"
	line "Leader,"

	para "you need to think before"
	line "you skate."
	done

SkierRoxanneBeatenText:
	text "I wouldn't lose to you in skiing!"
	done

SkierClarissaSeenText:
	text "Check out my parallel turn!"
	done

SkierClarissaBeatenText:
	text "No! You made me wipe out!"
	done


MahoganyGymGuyWinText:
	text "Willis is something, but you're"
	line "something else!"

	para "That battle sure warmed this"
	line "place up!"
	done
