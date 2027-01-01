CinnabarVolcano1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_CMDQUEUE, CinnabarVolcano1FBouldersFall

	def_warp_events
	warp_event 13, 25, CINNABAR_ISLAND, 2
	warp_event  5, 13, CINNABAR_VOLCANO_B1F, 1
	warp_event 14, 20, CINNABAR_VOLCANO_B1F, 2
	warp_event 25, 19, CINNABAR_VOLCANO_B1F, 3
	warp_event 22,  8, CINNABAR_VOLCANO_B1F, 4
	warp_event  8, 21, CINNABAR_VOLCANO_B1F, 8
	warp_event 20, 19, CINNABAR_VOLCANO_B1F, 9
	warp_event 18,  9, CINNABAR_VOLCANO_B1F, 10
	warp_event 10,  7, CINNABAR_VOLCANO_B1F, 11
	warp_event 15,  3, CINNABAR_VOLCANO_B1F, 12

	def_coord_events

	def_bg_events
	bg_event 13,  1, BGEVENT_ITEM + FULL_RESTORE, EVENT_CINNABAR_VOLCANO_1F_HIDDEN_FULL_RESTORE

	def_object_events
	object_event  4,  9, SPRITE_BUCK, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_SCRIPT, 0, CinnabarVolcano1FBuckScript, EVENT_CINNABAR_VOLCANO_BUCK
	strengthboulder_event  6, 16, EVENT_BOULDER_IN_CINNABAR_VOLCANO_1F_1
	strengthboulder_event 15, 22, EVENT_BOULDER_IN_CINNABAR_VOLCANO_1F_2
	strengthboulder_event 19,  4, EVENT_BOULDER_IN_CINNABAR_VOLCANO_1F_3
	strengthboulder_event  5,  4, EVENT_BOULDER_IN_CINNABAR_VOLCANO_1F_4
	object_event  2, 19, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerScientistOskar, -1
	object_event 17, 24, SPRITE_SUPER_NERD, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerSuperNerdLuis, -1
	smashrock_event  5, 18
	smashrock_event 11, 21
	smashrock_event 35, 23
	smashrock_event 19, 11
	smashrock_event 25, 12
	smashrock_event 13, 2
	smashrock_event  8, 4

	object_const_def
	const CINNABARVOLCANO1F_BUCK
	const CINNABARVOLCANO1F_BOULDER1
	const CINNABARVOLCANO1F_BOULDER2
	const CINNABARVOLCANO1F_BOULDER3
	const CINNABARVOLCANO1F_BOULDER4

CinnabarVolcano1FBouldersFall:
	usestonetable .BoulderTable
	endcallback

.BoulderTable:
	stonetable 6, CINNABARVOLCANO1F_BOULDER1, .Disappear1
	stonetable 7, CINNABARVOLCANO1F_BOULDER2, .Disappear2
	stonetable 8, CINNABARVOLCANO1F_BOULDER3, .Disappear3
	stonetable 9, CINNABARVOLCANO1F_BOULDER4, .Disappear4
	db -1 ; end

.Disappear1:
	disappear CINNABARVOLCANO1F_BOULDER1
	sjumpfwd .Fall

.Disappear2:
	disappear CINNABARVOLCANO1F_BOULDER2
	sjumpfwd .Fall

.Disappear3:
	disappear CINNABARVOLCANO1F_BOULDER3
	sjumpfwd .Fall

.Disappear4:
	disappear CINNABARVOLCANO1F_BOULDER4
	; fallthrough

.Fall:
	pause 30
	playsound SFX_STRENGTH
	earthquake 80
	jumpthistext

	text "The boulder fell through!"
	done

CinnabarVolcano1FBuckScript:
	faceplayer
	checkevent EVENT_BEAT_BUCK
	iftruefwd .Beaten
	opentext
	writetext .ChallengeText
	yesorno
	iffalse_jumpopenedtext .NoText
	writetext .YesText
	waitbutton
	closetext
	winlosstext .BeatenText, 0
	setlasttalked CINNABARVOLCANO1F_BUCK
	loadtrainer BUCK, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_BUCK
.Beaten
	opentext
	writetext .ItemText
	promptbutton
	verbosegiveitem POWER_BELT, iffalse_endtext
	writetext .GoodbyeText
	waitbutton
	closetext
	special Special_FadeBlackQuickly
	special Special_ReloadSpritesNoPalettes
	disappear CINNABARVOLCANO1F_BUCK
	pause 15
	special Special_FadeInQuickly
	clearevent EVENT_BATTLE_TOWER_BUCK
	end

.ChallengeText:
	text "Howdy! I'm Buck. And you're…"
	line "<PLAYER>?"

	para "Don't tell me you're hunting for"
	line "treasure too?"

	para "Stark Mountain back home has"
	line "treasure deep inside,"

	para "so I'm sure this volcano"
	line "does too!"

	para "That's why I'm here."

	para "So, <PLAYER>, what do you say"
	line "we battle for it?"
	done

.YesText:
	text "OK! I'm telling you right now. I'm"
	line "seriously tough."
	done

.NoText:
	text "I'll keep asking until you"
	line "say “Yes!”"
	done

.BeatenText:
	text "Heeheehee!"
	line "So hot, you!"
	done

.ItemText:
	text "Fweh! Too much!"

	para "This volcano's treasure isn't"
	line "for me…"

	para "But, hey, <PLAYER>! You're an"
	line "amazing trainer!"

	para "You should like this!"
	done

.GoodbyeText:
	text "I guess I'll better my team at"
	line "the Battle Tower."

	para "Be seeing you, <PLAYER>!"
	line "Bye-bye!"
	done

GenericTrainerScientistOskar:
	generictrainer SCIENTIST, OSKAR, EVENT_BEAT_SCIENTIST_OSKAR, ScientistOskarSeenText, ScientistOskarBeatenText

	text "It's important to study natural"
	line "disasters so we can prepare"

	para "for the next one."
	done

GenericTrainerSuperNerdLuis:
	generictrainer SUPER_NERD, LUIS, EVENT_BEAT_SUPER_NERD_LUIS, SuperNerdLuisSeenText, SuperNerdLuisBeatenText

	text "It's so thrilling to be inside"
	line "a volcano!"

	para "But scary at the same time."
	done

ScientistOskarSeenText:
	text "I'm studying the volcano to"
	line "learn why it erupted."
	done

ScientistOskarBeatenText:
	text "Better luck next time!"
	done

SuperNerdLuisSeenText:
	text "Did you know that magma is only"
	line "called lava once it reaches"

	para "the surface through a"
	line "volcano vent?"
	done

SuperNerdLuisBeatenText:
	text "You just taught me…"
	done
