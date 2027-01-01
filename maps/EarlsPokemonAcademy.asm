EarlsPokemonAcademy_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3, 15, VIOLET_CITY, 3
	warp_event  4, 15, VIOLET_CITY, 3

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_READ, PokemonJournalWalkerScript
	bg_event  1,  1, BGEVENT_READ, PokemonJournalWalkerScript
	bg_event  3,  0, BGEVENT_READ, AcademyBlackboard
	bg_event  4,  0, BGEVENT_READ, AcademyBlackboard

	def_object_events
	object_event  4,  2, SPRITE_FAT_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, AcademyEarl, EVENT_EARLS_ACADEMY_EARL
	object_event  2,  4, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, AcademyNotebook, -1
	object_event  2,  5, SPRITE_SCHOOLBOY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, EarlsPokemonAcademyYoungster1Text, -1
	object_event  4,  7, SPRITE_CHILD, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_BROWN, OBJECTTYPE_COMMAND, jumptextfaceplayer, EarlsPokemonAcademyYoungster2Text, -1
	object_event  3, 11, SPRITE_GAMER_GIRL, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, EarlsPokemonAcademyGameboyKid1Script, -1
	object_event  4, 11, SPRITE_GAMEBOY_KID, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, EarlsPokemonAcademyGameboyKid2Script, -1

	object_const_def
	const EARLSPOKEMONACADEMY_EARL

AcademyEarl:
	givekeyitem TYPE_CHART ; failsafe in case Violet City Earl is gone already in a save
	applymovement EARLSPOKEMONACADEMY_EARL, AcademyEarlSpinMovement
	faceplayer
	opentext
	writetext AcademyEarlIntroText
	yesorno
	iffalsefwd .Part1
	writetext AcademyEarlTeachHowToWinText
	yesorno
	iffalse_jumpopenedtext AcademyEarlNoMoreToTeachText
.Part1:
	writetext AcademyEarlTeachMoreText
	yesorno
	iffalse_jumpopenedtext AcademyEarlNoMoreToTeachText
	jumpthisopenedtext

	text "Fine! Teach you, I will!"

	para "If #mon come out in battle"
	line "even briefly,"

	para "some Exp. Points it gets."

	para "At top of list put weak #mon."

	para "Switch in battle quick!"

	para "This way, weak #mon"
	line "strong become!"
	done

EarlsPokemonAcademyGameboyKid1Script:
	showtextfaceplayer EarlsPokemonAcademyGameboyKid1Text
	turnobject LAST_TALKED, DOWN
	end

EarlsPokemonAcademyGameboyKid2Script:
	showtextfaceplayer EarlsPokemonAcademyGameboyKid2Text
	turnobject LAST_TALKED, DOWN
	end

AcademyBlackboard:
	opentext
	writetext AcademyBlackboardText
.Loop:
	loadmenu .MenuHeader
	_2dmenu
	closewindow
	ifequalfwd $1, .Poison
	ifequalfwd $2, .Paralysis
	ifequalfwd $3, .Sleep
	ifequalfwd $4, .Burn
	ifequalfwd $5, .Freeze
	endtext

.Poison:
	writetext AcademyPoisonText
	waitbutton
	sjump .Loop

.Paralysis:
	writetext AcademyParalysisText
	waitbutton
	sjump .Loop

.Sleep:
	writetext AcademySleepText
	waitbutton
	sjump .Loop

.Burn:
	writetext AcademyBurnText
	waitbutton
	sjump .Loop

.Freeze:
	writetext AcademyFreezeText
	waitbutton
	sjump .Loop

.MenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 0, 0, 11, 8
	dw .Data
	db 1 ; default option

.Data:
	db $80 ; flags
	dn 3, 2 ; rows, columns
	db 5 ; spacing
	dba .Text
	dbw BANK(AcademyBlackboard), 0

.Text:
	db "Psn@"
	db "Par@"
	db "Slp@"
	db "Brn@"
	db "Frz@"
	db "Quit@"

AcademyNotebook:
	opentext
	writetext AcademyNotebookText
	yesorno
	iffalsefwd .Done
	writetext AcademyNotebookText1
	yesorno
	iffalsefwd .Done
	writetext AcademyNotebookText2
	yesorno
	iffalsefwd .Done
	writetext AcademyNotebookText3
	waitbutton
.Done:
	endtext

PokemonJournalWalkerScript:
	setflag ENGINE_READ_WALKER_JOURNAL
	jumpthistext

	text "#mon Journal"

	para "Special Feature: Ex-Leader"
	line "Walker!"

	para "Walker left the Violet Gym to"
	line "Yolei."

	para "He is rumored to be wandering"
	line "around Johto as a vagabond."
	done

AcademyEarlSpinMovement:
	turn_head_down
	turn_head_left
	turn_head_up
	turn_head_right
	turn_head_down
	turn_head_left
	turn_head_up
	turn_head_right
	turn_head_down
	turn_head_left
	turn_head_up
	turn_head_right
	turn_head_down
	step_end

AcademyEarlIntroText:
	text "Earl, I am!"

	para "Wonderful are #mon, yes!"

	para "Teach you I will to be a"
	line "better trainer!"

	para "What you want to know? Want to"
	line "be a winner is you?"
	done

AcademyEarlTeachHowToWinText:
	text "Good! Teach you, I will!"

	para "In battle, #mon top on list"
	line "jump out first!"

	para "Change order in list, make"
	line "battle easy, maybe!"

	para "More from me you want to hear?"
	done

AcademyEarlTeachMoreText:
	text "So, want to know how to raise"
	line "#mon well?"
	done


AcademyEarlNoMoreToTeachText:
	text "Oh! Smart student you are!"
	line "Nothing more do I teach!"

	para "Good to #mon you must be!"
	done

EarlsPokemonAcademyYoungster1Text:
	text "I'm taking notes of the"
	line "teacher's lecture."

	para "I'd better copy the stuff on the"
	line "blackboard too."
	done

EarlsPokemonAcademyGameboyKid1Text:
	text "I traded my best #mon to the"
	line "guy beside me."
	done

EarlsPokemonAcademyGameboyKid2Text:
	text "Huh? The #mon I just got is"
	line "holding something!"
	done

EarlsPokemonAcademyYoungster2Text:
	text "A #mon holding a Berry will"
	line "heal itself in battle."

	para "Many other items can be held"
	line "by #mon…"

	para "It sure is tough taking notes…"
	done

AcademyBlackboardText:
	text "The blackboard describes"
	line "#mon"

	para "status changes in battle."
	done

AcademyPoisonText:
	text "If poisoned, a #mon steadily"
	line "loses HP."

	para "Poison lingers after the battle,"
	line "and HP is lost as you walk."

	para "To cure it, use an Antidote."
	done

AcademyParalysisText:
	text "Paralysis reduces speed and"
	line "may prevent movement."

	para "It remains after battle, so use"
	line "a ParalyzeHeal."
	done

AcademySleepText:
	text "If asleep, your #mon can't"
	line "make a move."

	para "A sleeping #mon doesn't wake"
	line "up after battle."

	para "Wake it up with an Awakening."
	done

AcademyBurnText:
	text "A burn steadily consumes HP."

	para "It also reduces attack power."

	para "A burn lingers after battle."

	para "Use a Burn Heal as the cure."
	done

AcademyFreezeText:
	text "If your #mon is frozen, it"
	line "can't do a thing."

	para "It remains frozen after battle."

	para "Thaw it out with an Ice Heal."
	done

AcademyNotebookText:
	text "It's this kid's notebook…"

	para "Catch #mon using # Balls."

	para "Up to six can be in your party."

	para "Keep reading?"
	done

AcademyNotebookText1:
	text "Before throwing a # Ball,"
	line "weaken the target first."

	para "A poisoned or burned #mon is"
	line "easier to catch."

	para "Keep reading?"
	done

AcademyNotebookText2:
	text "Some moves may cause"
	line "confusion."

	para "Confusion may make a #mon"
	line "attack itself."

	para "Leaving battle clears up"
	line "any confusion."

	para "Keep reading?"
	done

AcademyNotebookText3:
	text "People who catch and use"
	line "#mon"

	para "in battle are #mon trainers."

	para "They are expected to visit"
	line "#mon Gyms"

	para "and defeat other trainers."

	para "The next page is… Blank!"

	para "Boy: E-he-he…"

	para "I haven't written any more…"
	done
