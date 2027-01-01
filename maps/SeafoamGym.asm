SeafoamGym_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 12, 20, SEAFOAM_ISLANDS_1F, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event 10, 20, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, SeafoamGymGuyScript, EVENT_SEAFOAM_GYM_GYM_GUY
	object_event  7, 16, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerScientistLowell, -1
	object_event 14, 14, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerScientistDennett, -1
	object_event 19, 12, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerSupernerdCary, -1
	object_event 12,  7, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_DARK_BLUE, OBJECTTYPE_TRAINER, 1, TrainerScientistLinden, -1
	object_event 10,  5, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerSupernerdWaldo, -1
	object_event  6, 14, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerSupernerdMerle, -1
	object_event 12, 11, SPRITE_BLAINE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, SeafoamGymBlaineScript, -1

	object_const_def
	const SEAFOAMGYM_GYM_GUY

GenericTrainerScientistLowell:
	generictrainer SCIENTIST, LOWELL, EVENT_BEAT_SCIENTIST_LOWELL, ScientistLowellSeenText, ScientistLowellBeatenText

	text "We may be in a cave, but we"
	line "always do the laundry."
	done

GenericTrainerScientistDennett:
	generictrainer SCIENTIST, DENNETT, EVENT_BEAT_SCIENTIST_DENNETT, ScientistDennettSeenText, ScientistDennettBeatenText

	text "Together with Blaine, we will"
	line "rebuild our Gym!"
	done

GenericTrainerSupernerdCary:
	generictrainer SUPER_NERD, CARY, EVENT_BEAT_SUPER_NERD_CARY, SupernerdCarySeenText, SupernerdCaryBeatenText

	text "Bitterness leads to improvement."
	done

TrainerScientistLinden:
	trainer SCIENTIST, LINDEN, EVENT_BEAT_SCIENTIST_LINDEN, ScientistLindenSeenText, ScientistLindenBeatenText, 0, .Script, TRAINERPAL_DARK_SCIENTIST

.Script:
	endifjustbattled
	jumpthistextfaceplayer

	text "Not all scientists help the"
	line "bad guys."
	done

GenericTrainerSupernerdWaldo:
	generictrainer SUPER_NERD, WALDO, EVENT_BEAT_SUPER_NERD_WALDO, SupernerdWaldoSeenText, SupernerdWaldoBeatenText

	text "Who in the world are you?"
	done

GenericTrainerSupernerdMerle:
	generictrainer SUPER_NERD, MERLE, EVENT_BEAT_SUPER_NERD_MERLE, SupernerdMerleSeenText, SupernerdMerleBeatenText

	text "I failed to sense how strong"
	line "you are."
	done

SeafoamGymBlaineScript:
	faceplayer
	opentext
	checkflag ENGINE_VOLCANOBADGE
	iftruefwd .FightDone
	writetext BlaineIntroText
	waitbutton
	closetext
	winlosstext BlaineWinLossText, 0
	loadtrainer BLAINE, 1
	startbattle
	reloadmapafterbattle
	iftruefwd .ReturnAfterBattle
	appear SEAFOAMGYM_GYM_GUY
.ReturnAfterBattle:
	setevent EVENT_BEAT_BLAINE
	setevent EVENT_BEAT_SCIENTIST_LOWELL
	setevent EVENT_BEAT_SCIENTIST_DENNETT
	setevent EVENT_BEAT_SUPER_NERD_CARY
	setevent EVENT_BEAT_SCIENTIST_LINDEN
	setevent EVENT_BEAT_SUPER_NERD_WALDO
	setevent EVENT_BEAT_SUPER_NERD_MERLE
	opentext
	setflag ENGINE_VOLCANOBADGE
	verbosegivekeyitem CREST_FRIENDSHIP
	callstd kantopostgymevents
.FightDone:
	checkevent EVENT_GOT_TM61_WILL_O_WISP
	iftrue_jumpopenedtext BlaineFightDoneText
	writetext BlaineAfterBattleText
	promptbutton
	verbosegivetmhm TM_WILL_O_WISP
	setevent EVENT_GOT_TM61_WILL_O_WISP
	jumpthisopenedtext

	text "It's called Will-O-Wisp!"

	para "It weakens your foe by"
	line "inflicting a burn."

	para "I did lose this time, but I'm"
	line "going to win next time."

	para "When I rebuild my Cinnabar Gym,"
	line "we'll have to have a rematch."
	done

SeafoamGymGuyScript:
	checkevent EVENT_TALKED_TO_SEAFOAM_GYM_GUY_ONCE
	iftrue_jumptextfaceplayer SeafoamGymGuyWinText2
	setevent EVENT_TALKED_TO_SEAFOAM_GYM_GUY_ONCE
	jumpthistextfaceplayer

	text "Yo!"

	para "…Huh? It's over already?"

	para "Sorry, sorry!"

	para "Cinnabar Gym was gone, so I"
	line "didn't know where to find you."

	para "But, hey, you're plenty strong"
	line "even without my advice."

	para "I knew you'd win!"
	done

ScientistLowellSeenText:
	text "This lab coat makes me feel"
	line "smarter for some reason."
	done

ScientistLowellBeatenText:
	text "A white lab coat is a"
	line "researcher's life."
	done

ScientistDennettSeenText:
	text "Blaine may have lost his Gym,"
	line "but he never gives up!"
	done

ScientistDennettBeatenText:
	text "Blaine's perseverance motivates"
	line "me!"
	done

SupernerdCarySeenText:
	text "Wow, a Gym in a cave like this?"

	para "I'd love to explore it."
	done

SupernerdCaryBeatenText:
	text "A bitter defeat…"
	done

ScientistLindenSeenText:
	text "We lost the Gym on Cinnabar"
	line "Island, but we came here."
	done

ScientistLindenBeatenText:
	text "We accept defeat gracefully…"
	done

SupernerdWaldoSeenText:
	text "I am collecting battle records."

	para "Can you help me?"
	done

SupernerdWaldoBeatenText:
	text "I didn't expect you to be"
	line "so good!"
	done

SupernerdMerleSeenText:
	text "Ooh!"
	line "You look easily defeated!"
	done

SupernerdMerleBeatenText:
	text "Pardon me!"
	done

BlaineIntroText:
	text "Blaine: Waaah!"

	para "My Gym in Cinnabar burned"
	line "down."

	para "My fire-breathing #mon and I"
	line "are homeless"

	para "because of the volcano."

	para "Waaah!"

	para "But I'm back in business as a"
	line "Gym Leader here in this cave."

	para "If you can beat me, I'll give you"
	line "a Crest."

	para "Ha! You'd better have Burn Heal!"
	done

BlaineWinLossText:
	text "Blaine: Awesome. I've burned"
	line "out…"

	para "You've earned the Crest of"
	line "Friendship!"
	done

BlaineAfterBattleText:
	text "Here, I'll give you this, too."
	done

BlaineFightDoneText:
	text "Blaine: My fire #mon will be"
	line "even stronger. Just you watch!"
	done

SeafoamGymGuyWinText2:
	text "A #mon Gym can be anywhere"
	line "as long"

	para "as the Gym Leader is there."

	para "There's no need for a building."
	done
