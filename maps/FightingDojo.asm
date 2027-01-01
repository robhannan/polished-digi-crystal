DEF FIGHTINGDOJO_REMATCH_VARSPRITE_1 EQU SPRITE_BIG_DOLL
DEF FIGHTINGDOJO_REMATCH_VARSPRITE_2 EQU SPRITE_COPYCAT
DEF FIGHTINGDOJO_REMATCH_VARSPRITE_3 EQU SPRITE_CONSOLE

FightingDojo_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, FightingDojoSetupRematchesCallback

	def_warp_events
	warp_event  4, 11, SAFFRON_CITY, 1
	warp_event  5, 11, SAFFRON_CITY, 1

	def_coord_events

	def_bg_events
	bg_event  4,  0, BGEVENT_JUMPTEXT, FightingDojoSign1Text
	bg_event  5,  0, BGEVENT_JUMPTEXT, FightingDojoSign2Text
	bg_event  9,  0, BGEVENT_READ, MapFightingDojoSignpost2Script

	def_object_events
	object_event  0,  1, FIGHTINGDOJO_REMATCH_VARSPRITE_1, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, FightingDojoRematch1Script, EVENT_REMATCH_GYM_LEADER_1
	object_event  0,  2, FIGHTINGDOJO_REMATCH_VARSPRITE_2, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, FightingDojoRematch2Script, EVENT_REMATCH_GYM_LEADER_2
	object_event  0,  3, FIGHTINGDOJO_REMATCH_VARSPRITE_3, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, FightingDojoRematch3Script, EVENT_REMATCH_GYM_LEADER_3
	object_event  4,  3, SPRITE_BLACK_BELT, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, FightingDojoBlackBelt, -1

	object_const_def
	const FIGHTINGDOJO_REMATCH_1
	const FIGHTINGDOJO_REMATCH_2
	const FIGHTINGDOJO_REMATCH_3

FightingDojoSetupRematchesCallback:
	disappear FIGHTINGDOJO_REMATCH_1
	disappear FIGHTINGDOJO_REMATCH_2
	disappear FIGHTINGDOJO_REMATCH_3
	checkevent EVENT_BEAT_BLUE
	iftruefwd .SetupDailyRematches
	endcallback

MACRO rematch ; person, sprite, x, y, face, palette
	moveobject FIGHTINGDOJO_REMATCH_\1, \3, \4
	turnobject FIGHTINGDOJO_REMATCH_\1, \5
	setmapobjectpal FIGHTINGDOJO_REMATCH_\1, PAL_NPC_\6
	appear FIGHTINGDOJO_REMATCH_\1
	variablesprite FIGHTINGDOJO_REMATCH_VARSPRITE_\1, SPRITE_\2
ENDM

.SetupDailyRematches:
	readvar VAR_WEEKDAY
	ifequalfwd MONDAY, .Monday
	ifequalfwd TUESDAY, .Tuesday
	ifequalfwd WEDNESDAY, .Wednesday
	ifequal THURSDAY, .Thursday
	ifequal FRIDAY, .Friday
	ifequal SATURDAY, .Saturday

.Sunday
	checktime (1 << EVE) | (1 << NITE)
	iftruefwd .SundayNight
.SundayMorningAndDay
	rematch 1, JASMINE, 3, 6, RIGHT, RED
	rematch 2, ERIKA, 6, 6, LEFT, GREEN
	endcallback
.SundayNight
	rematch 3, SABRINA, 6, 4, DOWN, RED
	endcallback

.Monday
	checktime (1 << EVE) | (1 << NITE)
	iftruefwd .MondayNight
.MondayMorningAndDay
	rematch 1, FALKNER, 3, 5, RIGHT, BLUE
	rematch 2, JANINE, 6, 5, LEFT, PURPLE
	endcallback
.MondayNight
	checkevent EVENT_BEAT_WALKER
	iffalsefwd .NoWalker
	rematch 3, WALKER, 8, 4, DOWN, BLUE
.NoWalker
	endcallback

.Tuesday
	checktime (1 << EVE) | (1 << NITE)
	iftruefwd .TuesdayNight
.TuesdayMorningAndDay
	rematch 1, PRYCE, 3, 6, RIGHT, BROWN
	rematch 2, BLAINE, 6, 6, LEFT, BROWN
	endcallback
.TuesdayNight
	checkevent EVENT_BEAT_LORELEI_AGAIN
	iffalsefwd .NoLorelei
	rematch 3, LORELEI, 6, 4, DOWN, RED
.NoLorelei
	endcallback

.Wednesday
	checktime 1 << MORN
	iftruefwd .WednesdayMorning
	checktime (1 << EVE) | (1 << NITE)
	iftruefwd .WednesdayNight
.WednesdayDay
	rematch 1, BROCK, 3, 7, RIGHT, BROWN
	rematch 2, MISTY, 3, 5, RIGHT, ORANGE
	rematch 3, BLUE, 6, 6, LEFT, BLUE
	endcallback
.WednesdayMorning
	rematch 1, BROCK, 3, 5, RIGHT, BROWN
	rematch 2, MISTY, 6, 5, LEFT, ORANGE
	endcallback
.WednesdayNight
	rematch 3, BLUE, 8, 4, DOWN, BLUE
	endcallback

.Thursday
	checktime 1 << MORN
	iftruefwd .ThursdayMorning
	checktime (1 << EVE) | (1 << NITE)
	iftruefwd .ThursdayNight
.ThursdayDay
	checkevent EVENT_BEAT_PALMER
	iffalsefwd .NoPalmer
	rematch 3, PALMER, 3, 6, DOWN, GREEN
.NoPalmer
	endcallback
.ThursdayMorning
	rematch 1, BUGSY, 1, 6, DOWN, GREEN
	endcallback
.ThursdayNight
	rematch 2, MORTY, 2, 4, DOWN, BROWN
	endcallback

.Friday
	checktime 1 << MORN
	iftruefwd .FridayMorning
	checktime (1 << EVE) | (1 << NITE)
	iftruefwd .FridayNight
.FridayDay
	checkevent EVENT_BEAT_YELLOW
	iffalsefwd .NoYellow
	rematch 3, YELLOW, 6, 6, DOWN, ORANGE
.NoYellow
	endcallback
.FridayMorning
	rematch 1, SURGE, 6, 7, DOWN, BROWN
	endcallback
.FridayNight
	rematch 2, CLAIR, 2, 6, RIGHT, BLUE
	endcallback

.Saturday
	checktime 1 << MORN
	iftruefwd .SaturdayMorning
	checktime (1 << EVE) | (1 << NITE)
	iftruefwd .SaturdayNight
.SaturdayDay
	rematch 1, WHITNEY, 3, 6, RIGHT, RED
	rematch 2, CHUCK, 6, 6, LEFT, BROWN
	endcallback
.SaturdayMorning
	rematch 1, WHITNEY, 3, 6, RIGHT, RED
	endcallback
.SaturdayNight
	checkevent EVENT_BEAT_AGATHA
	iffalsefwd .NoAgatha
	rematch 3, AGATHA, 2, 4, DOWN, BROWN
.NoAgatha
	endcallback

FightingDojoBlackBelt:
	checkevent EVENT_BEAT_BLUE
	iftrue_jumptextfaceplayer BlackBeltText_ExplainsRematches
	jumpthistextfaceplayer

	text "Hello!"

	para "Karate King, the Fighting"
	line "Dojo's master,"

	para "is in a cave in Johto for"
	line "training."
	done

MapFightingDojoSignpost2Script:
	opentext
	writetext FightingDojoScheduleQuestionText
	yesorno
	iffalse_endtext
.sunday
	writetext FightingDojoScheduleSundayText
	waitbutton
.monday
	checkevent EVENT_BEAT_WALKER
	iftruefwd .monday_walker
	writetext FightingDojoScheduleMondayText
	waitbutton
	sjumpfwd .tuesday
.monday_walker
	writetext FightingDojoScheduleMondayWalkerText
	waitbutton
.tuesday
	checkevent EVENT_BEAT_LORELEI_AGAIN
	iftruefwd .tuesday_lorelei
	writetext FightingDojoScheduleTuesdayText
	waitbutton
	sjumpfwd .wednesday
.tuesday_lorelei
	writetext FightingDojoScheduleTuesdayLoreleiText
	waitbutton
.wednesday
	writetext FightingDojoScheduleWednesdayText
	waitbutton
.thursday
	checkevent EVENT_BEAT_PALMER
	iftruefwd .thursday_palmer
	writetext FightingDojoScheduleThursdayText
	waitbutton
	sjumpfwd .friday
.thursday_palmer
	writetext FightingDojoScheduleThursdayPalmerText
	waitbutton
.friday
	checkevent EVENT_BEAT_YELLOW
	iftruefwd .friday_yellow
	writetext FightingDojoScheduleFridayText
	waitbutton
	sjumpfwd .saturday
.friday_yellow
	writetext FightingDojoScheduleFridayYellowText
	waitbutton
.saturday
	checkevent EVENT_BEAT_AGATHA
	iftruefwd .saturday_agatha
	jumpthisopenedtext

	text "Saturday: Catherine,"
	line "Michael, ???"
	done
.saturday_agatha
	jumpthisopenedtext

	text "Saturday: Catherine,"
	line "Michael, Agatha"
	done

BlackBeltText_ExplainsRematches:
	text "Gym Leaders from Kanto and"
	line "Johto come"

	para "to this Fighting Dojo to train."

	para "You should join them!"
	done

FightingDojoSign1Text:
	text "What goes around comes around!"
	done

FightingDojoSign2Text:
	text "Enemies on every side!"
	done

MACRO rematch_script
	; rematch_script name, trainer, flag
	checkflag ENGINE_GYM_LEADER_REMATCH_\3
	iftrue_jumptextfaceplayer \1Text_Done
	faceplayer
	showtext \1Text_Greeting
	winlosstext \1Text_WinLoss, 0
	loadtrainer \2, 2
	startbattle
	reloadmapafterbattle
	setflag ENGINE_GYM_LEADER_REMATCH_\3
	end
ENDM

; Use the sprites chosen on entry, even if the weekday changed since then.
FightingDojoRematch1Script:
	readmem wVariableSprites + FIGHTINGDOJO_REMATCH_VARSPRITE_1 - SPRITE_VARS
	ifequalfwd SPRITE_FALKNER, .Falkner
	ifequalfwd SPRITE_PRYCE, .Pryce
	ifequalfwd SPRITE_BROCK, .Brock
	ifequalfwd SPRITE_BUGSY, .Bugsy
	ifequalfwd SPRITE_SURGE, .Surge
	ifequalfwd SPRITE_WHITNEY, .Whitney

.Jasmine
	rematch_script Jasmine, JASMINE, 1

.Falkner
	rematch_script Falkner, FALKNER, 1

.Pryce
	rematch_script Pryce, PRYCE, 1

.Brock
	rematch_script Brock, BROCK, 1

.Bugsy
	rematch_script Bugsy, BUGSY, 1

.Surge
	rematch_script Surge, LT_SURGE, 1

.Whitney
	rematch_script Whitney, WHITNEY, 1

FightingDojoRematch2Script:
	readmem wVariableSprites + FIGHTINGDOJO_REMATCH_VARSPRITE_2 - SPRITE_VARS
	ifequalfwd SPRITE_JANINE, .Janine
	ifequalfwd SPRITE_BLAINE, .Blaine
	ifequalfwd SPRITE_MISTY, .Misty
	ifequalfwd SPRITE_MORTY, .Morty
	ifequalfwd SPRITE_CLAIR, .Clair
	ifequalfwd SPRITE_CHUCK, .Chuck

.Erika
	rematch_script Erika, ERIKA, 2

.Janine
	rematch_script Janine, JANINE, 2

.Blaine
	rematch_script Blaine, BLAINE, 2

.Misty
	rematch_script Misty, MISTY, 2

.Morty
	rematch_script Morty, MORTY, 2

.Clair
	rematch_script Clair, CLAIR, 2

.Chuck
	rematch_script Chuck, CHUCK, 2

FightingDojoRematch3Script:
	readmem wVariableSprites + FIGHTINGDOJO_REMATCH_VARSPRITE_3 - SPRITE_VARS
	ifequalfwd SPRITE_WALKER, .Walker
	ifequalfwd SPRITE_LORELEI, .Lorelei
	ifequalfwd SPRITE_BLUE, .Blue
	ifequalfwd SPRITE_PALMER, .Palmer
	ifequalfwd SPRITE_YELLOW, .Yellow
	ifequalfwd SPRITE_AGATHA, .Agatha

.Sabrina
	rematch_script Sabrina, SABRINA, 3

.Walker
	rematch_script Walker, WALKER, 3

.Lorelei
	rematch_script Lorelei, LORELEI, 3

.Blue
	rematch_script Blue, BLUE, 3

.Palmer
	rematch_script Palmer, TOWERTYCOON, 3

.Yellow
	rematch_script Yellow, YELLOW, 3

.Agatha
	rematch_script Agatha, AGATHA, 3

BrockText_Greeting:
	text "I like Rock-type #mon best."

	para "They're solid and rough, yet"
	line "brittle at the same time."

	para "You'll see how much stronger my"
	line "rock #mon have become!"
	done

MistyText_Greeting:
	text "I've heard a lot of good things"
	line "about you since our last battle."

	para "Let me test how good you are!"
	done

SurgeText_Greeting:
	text "I can feel great electric"
	line "power around"

	para "the Magnet Train station!"

	para "I'm psyched for an electrifying"
	line "battle!"
	done

ErikaText_Greeting:
	text "Good to see you again!"

	para "How are you?"

	para "This place doesn't really suit"
	line "me, but…"

	para "let's ignore that and battle!"
	done

JanineText_Greeting:
	text "I can't use my ninja technique,"
	line "but I won't let you win!"
	done

SabrinaText_Greeting:
	text "I knew you'd come battle"
	line "me again."

	para "I had a feeling."
	done

BlaineText_Greeting:
	text "My Gym is still gone, so let's"
	line "hold our rematch right here!"
	done

BlueText_Greeting:
	text "Good! You're here too."

	para "Thanks for coming to lose"
	line "to me!"
	done

FalknerText_Greeting:
	text "Hey, <PLAYER>! Hawkmon and I"
	line "have been practicing!"

	para "Ready for round two?"
	done

BugsyText_Greeting:
	text "It is good to see you again."

	para "I have been training every day."
	line "Please do not hold back!"
	done

WhitneyText_Greeting:
	text "Bonjour, <PLAYER>!"

	para "Since we're both here, let's have"
	line "a battle!"

	para "Are you ready?"
	done

MortyText_Greeting:
	text "We meet again, <PLAYER>."

	para "I have built something I'm proud"
	line "of with my partners. Let me"

	para "show you."
	done

ChuckText_Greeting:
	text "There you are!"

	para "Top of the ninth, bases loaded."
	line "Let's go!"
	done

JasmineText_Greeting:
	text "Hey, <PLAYER>. Still standing, I"
	line "see."

	para "So is Cyberdramon, and he"
	line "wants a rematch!"
	done

PryceText_Greeting:
	text "Hey, <PLAYER>! Terriermon and"
	line "Lopmon missed you."

	para "Want to play?"
	done

ClairText_Greeting:
	text "Yo, <PLAYER>! I knew you'd"
	line "show up!"

	para "We've got a brand new trick."
	line "Let's go!"
	done

PalmerText_Greeting:
	text "So, you've come this far!"

	para "As the Tower Tycoon, I'll have"
	line "to give you my best effort."

	para "That's how the best trainers"
	line "show respect to each other."

	para "By battling all-out as dedicated"
	line "students of #mon!"
	done

LoreleiText_Greeting:
	text "Hello again, <PLAYER>."

	para "We're on my home ground now."

	para "I won't lose!"
	done

AgathaText_Greeting:
	text "Hello, child."

	para "You're still filling a Digivice for"
	line "that old duff Oak?"

	para "#mon are for battling!"

	para "Show me your real talent as"
	line "a trainer!"
	done

WalkerText_Greeting:
	text "Hey there, <PLAYER>!"

	para "Seems like I just missed my"
	line "successor Yolei here earlier…"

	para "How about if we battle instead?"
	done

YellowText_Greeting:
	text "Hi, <PLAYER>!"

	para "Let me see…"

	para "Yes! You still take good care of"
	line "your #mon!"

	para "You've gotten stronger, but so"
	line "have I!"
	done

BrockText_WinLoss:
	text "I've lost again…"

	para "You aren't adventuring around"
	line "for nothing!"
	done

MistyText_WinLoss:
	text "Wow! You're getting stronger by"
	line "the battle!"
	done

SurgeText_WinLoss:
	text "You're very strong!"

	para "But I'll repay my debt someday!"
	done

ErikaText_WinLoss:
	text "You have grown even stronger…"
	done

JanineText_WinLoss:
	text "I lost today, but I'll win"
	line "next time!"
	done

SabrinaText_WinLoss:
	text "I know… we will meet again"
	line "sometime."
	done

BlaineText_WinLoss:
	text "Waaah! I've burned out again!"
	done

BlueText_WinLoss:
	text "Just as I expected!"

	para "No wonder you've become"
	line "the Champion…"
	done

FalknerText_WinLoss:
	text "Aww! And I had it all figured"
	line "out!"
	done

BugsyText_WinLoss:
	text "I still have much to learn from"
	line "you."
	done

WhitneyText_WinLoss:
	text "You really are strong!"

	para "But I won't cry this time!"
	done

MortyText_WinLoss:
	text "I lost, and yet I feel glad."

	para "The old me would never"
	line "understand."
	done

ChuckText_WinLoss:
	text "Ha! A battle with you is never"
	line "boring!"
	done

JasmineText_WinLoss:
	text "You live up to your reputation."
	done

PryceText_WinLoss:
	text "Momentai! It was fun."
	done

ClairText_WinLoss:
	text "Man, so close!"

	para "But I never give up. See you"
	line "next time!"
	done

PalmerText_WinLoss:
	text "Bravo! I feel inspired in"
	line "my heart!"
	done

LoreleiText_WinLoss:
	text "How dare you!"
	done

AgathaText_WinLoss:
	text "Woo-hoo!"
	done

WalkerText_WinLoss:
	text "I was no match for you!"
	done

YellowText_WinLoss:
	text "Hahaha!"
	done

BrockText_Done:
MistyText_Done:
SurgeText_Done:
ErikaText_Done:
JanineText_Done:
SabrinaText_Done:
BlaineText_Done:
BlueText_Done:
FalknerText_Done:
BugsyText_Done:
WhitneyText_Done:
MortyText_Done:
ChuckText_Done:
JasmineText_Done:
PryceText_Done:
ClairText_Done:
PalmerText_Done:
LoreleiText_Done:
AgathaText_Done:
WalkerText_Done:
YellowText_Done:
	text "I'm done battling for today."
	done

FightingDojoScheduleQuestionText:
	text "It's a training schedule!"
	line "Read it?"
	done

FightingDojoScheduleSundayText:
	text "Sunday: Ryo, Erika, Sabrina"
	done

FightingDojoScheduleMondayText:
	text "Monday: Yolei, Janine, ???"
	done

FightingDojoScheduleMondayWalkerText:
	text "Monday: Yolei, Janine, Walker"
	done

FightingDojoScheduleTuesdayText:
	text "Tuesday: Willis, Blaine, ???"
	done

FightingDojoScheduleTuesdayLoreleiText:
	text "Tuesday: Willis, Blaine, Lorelei"
	done

FightingDojoScheduleWednesdayText:
	text "Wednesday: Brock, Misty, Blue"
	done

FightingDojoScheduleThursdayText:
	text "Thursday: Cody, ???, Ken"
	done

FightingDojoScheduleThursdayPalmerText:
	text "Thursday: Cody, Palmer, Ken"
	done

FightingDojoScheduleFridayText:
	text "Friday: Lt.Surge, ???, Davis"
	done

FightingDojoScheduleFridayYellowText:
	text "Friday: Lt.Surge, Yellow, Davis"
	done
