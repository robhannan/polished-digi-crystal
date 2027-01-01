RadioTower4F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  0,  0, RADIO_TOWER_5F, 1
	warp_event  9,  0, RADIO_TOWER_3F, 2
	warp_event 12,  0, RADIO_TOWER_5F, 2
	warp_event 17,  0, RADIO_TOWER_3F, 3

	def_coord_events

	def_bg_events
	bg_event  7,  0, BGEVENT_JUMPTEXT, RadioTower4FProductionSignText
	bg_event 15,  0, BGEVENT_JUMPTEXT, RadioTower4FStudio2SignText

	def_object_events
	object_event  5,  6, SPRITE_ROCKET, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerGruntM10, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event  6,  4, SPRITE_FAT_GUY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, RadioTower4FFisherText, EVENT_RADIO_TOWER_CIVILIANS_AFTER
	object_event 14,  6, SPRITE_MARY, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, RadioTower4FDJMaryScript, -1
	pokemon_event 12,  7, GABUMON, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_TAN_BROWN, RadioTowerMeowthText, -1
	object_event 14,  1, SPRITE_PROTON, SPRITEMOVEDATA_STANDING_LEFT, 0, 2, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerProton1, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event 12,  4, SPRITE_ROCKET_GIRL, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerGruntF4, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event  4,  2, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRocketScientistRich, EVENT_RADIO_TOWER_ROCKET_TAKEOVER

	object_const_def
	const RADIOTOWER4F_ROCKET

RadioTower4FDJMaryScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_FAIRYFEATHER_FROM_MARY
	iftrue_jumpopenedtext RadioTower4FDJMaryText_After
	checkevent EVENT_CLEARED_RADIO_TOWER
	iftruefwd .ClearedRockets
	jumpthisopenedtext

	text "Mary: Why? Why do I have to"
	line "suffer through this?"

	para "Gabumon, help me!"
	done

.ClearedRockets:
	writetext RadioTower4FDJMaryText_ClearedRockets
	promptbutton
	verbosegiveitem FAIRYFEATHER, iffalse_endtext
	setevent EVENT_GOT_FAIRYFEATHER_FROM_MARY
	jumpthisopenedtext

	text "Mary: It's just right for #mon"
	line "that know Fairy-type moves."
	done

GenericTrainerGruntM10:
	generictrainer GRUNTM, 10, EVENT_BEAT_ROCKET_GRUNTM_10, GruntM10SeenText, GruntM10BeatenText

	text "I don't believe it! I was beaten!"
	done

GenericTrainerProton1:
	generictrainer PROTON, PROTON1, EVENT_BEAT_PROTON_1, Proton1SeenText, Proton1BeatenText

	text "You've earned my respect, so"
	line "here's some advice."

	para "It's not too late. You can still"
	line "turn back."
	done

GenericTrainerGruntF4:
	generictrainer GRUNTF, 4, EVENT_BEAT_ROCKET_GRUNTF_4, GruntF4SeenText, GruntF4BeatenText

	text "I love my beautiful self!"

	para "Who cares about #mon?"
	done

GenericTrainerRocketScientistRich:
	generictrainer ROCKET_SCIENTIST, RICH, EVENT_BEAT_ROCKET_SCIENTIST_RICH, RocketScientistRichSeenText, RocketScientistRichBeatenText

	text "Do you honestly believe you can"
	line "stop Team Rocket?"
	done

RadioTower4FFisherText:
	text "I listened to the radio while I"
	line "was at the ruins."

	para "I heard a strange broadcast"
	line "there."
	done

RadioTower4FDJMaryText_ClearedRockets:
	text "Mary: Oh! You're my little"
	line "savior!"

	para "Will you take this as my"
	line "thanks?"
	done

RadioTower4FDJMaryText_After:
	text "Mary: Please tune into me on"
	line "Prof. Oak's #mon Talk show."
	done

RadioTowerMeowthText:
	text "Gabumon: Gabumon…"
	done

GruntM10SeenText:
	text "You plan to rescue the"
	line "Director?"

	para "That won't be possible because"
	line "I'm going to beat you!"
	done

GruntM10BeatenText:
	text "No! Unbelievable!"
	done

Proton1SeenText:
	text "Stop! I'm known as the Team"
	line "Rocket fortress!"

	para "You're not taking another step!"
	done

Proton1BeatenText:
	text "The fortress came down!"
	done

GruntF4SeenText:
	text "Don't I think #mon are cute?"

	para "I'll think my #mon are cute--"
	line "after they beat yours!"
	done

GruntF4BeatenText:
	text "Oh, no! They're so useless!"
	done

RocketScientistRichSeenText:
	text "Most excellent."

	para "This Radio Tower will fulfill our"
	line "grand design."
	done

RocketScientistRichBeatenText:
	text "Hmmm…"

	para "All grand plans come with snags."
	done

RadioTower4FProductionSignText:
	text "4F Production"
	done

RadioTower4FStudio2SignText:
	text "4F Studio 2"
	done
