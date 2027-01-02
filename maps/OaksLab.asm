OaksLab_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 11, PALLET_TOWN, 3
	warp_event  5, 11, PALLET_TOWN, 3

	def_coord_events

	def_bg_events
	bg_event  6,  1, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  7,  1, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  8,  1, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  9,  1, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  0,  7, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  1,  7, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  2,  7, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  3,  7, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  6,  7, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  7,  7, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  8,  7, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  9,  7, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  4,  0, BGEVENT_JUMPTEXT, OaksLabPoster1Text
	bg_event  5,  0, BGEVENT_JUMPTEXT, OaksLabPoster2Text
	bg_event  0,  1, BGEVENT_JUMPTEXT, OaksLabPCText

	def_object_events
	object_event  4,  2, SPRITE_OAK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Oak, -1
	object_event  7,  3, SPRITE_MON_ICON, SPRITEMOVEDATA_STILL, 0, EEVEE, -1, PAL_MON_WHITE_BROWN, OBJECTTYPE_SCRIPT, NO_FORM, EeveeDollScript, EVENT_DECO_EEVEE_DOLL
	object_event  1,  8, SPRITE_AROMA_LADY, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, OaksAssistant1Text, -1
	object_event  8,  9, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, OaksAssistant2Text, -1
	object_event  1,  4, SPRITE_SCIENTIST, SPRITEMOVEDATA_WANDER, 1, 1, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, OaksAssistant3Text, -1
	object_event  2,  1, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptext, OaksLabPokedexText, -1

	object_const_def
	const OAKSLAB_OAK
	const OAKSLAB_EEVEE_DOLL

Oak:
	faceplayer
	opentext
	checkevent EVENT_OPENED_MT_SILVER
	iftruefwd .GiveStarter
	checkevent EVENT_TALKED_TO_OAK_IN_KANTO
	iftruefwd .GiveStarter
	writetext OakWelcomeKantoText
	promptbutton
	setevent EVENT_TALKED_TO_OAK_IN_KANTO
.GiveStarter:
	checkevent EVENT_GOT_A_POKEMON_FROM_OAK
	iftruefwd .CheckBadges
	checkevent EVENT_GOT_A_POKEMON_FROM_IVY
	iffalsefwd .CheckBadges
	writetext OakLabGiveStarterText
	promptbutton
	waitsfx
	checkevent EVENT_GOT_BULBASAUR_FROM_IVY
	iftruefwd .Charmander
	checkevent EVENT_GOT_CHARMANDER_FROM_IVY
	iftruefwd .Squirtle
	givepoke NYOKOMON, PLAIN_FORM, 10, SITRUS_BERRY
	iffalsefwd .PartyAndBoxFull
	setevent EVENT_GOT_A_POKEMON_FROM_OAK
	sjumpfwd .CheckBadges

.Charmander:
	givepoke GUILMON, PLAIN_FORM, 10, SITRUS_BERRY
	iffalsefwd .PartyAndBoxFull
	setevent EVENT_GOT_A_POKEMON_FROM_OAK
	sjumpfwd .CheckBadges

.Squirtle:
	givepoke GARURUMON, PLAIN_FORM, 10, SITRUS_BERRY
	iffalsefwd .PartyAndBoxFull
	setevent EVENT_GOT_A_POKEMON_FROM_OAK
	sjumpfwd .CheckBadges

.PartyAndBoxFull:
	writetext OakLabPartyAndBoxFullText
	waitbutton
.CheckBadges:
	checkevent EVENT_OPENED_MT_SILVER
	iftruefwd .CheckPokedex
	checkevent EVENT_BEAT_ELITE_FOUR_AGAIN
	iftruefwd .BattleOak
	readvar VAR_BADGES
	ifequalfwd 16, .Complain1
	ifequalfwd  8, .Complain2
	writetext OakYesKantoBadgesText
	promptbutton
.CheckPokedex:
	checkkeyitem CATCH_CHARM
	iftruefwd .GotCatchCharm
	writetext OakLabCatchMoreText
	promptbutton
	verbosegivekeyitem CATCH_CHARM
	writetext OakLabCatchCharmText
	waitbutton
.GotCatchCharm
	writetext OakLabDexCheckText
	waitbutton
	special ProfOaksPCBoot
	checkkeyitem OVAL_CHARM
	iftruefwd .NoOvalCharm
	setval16 NUM_POKEMON
	special CountSeen
	iffalsefwd .NoOvalCharm
	writetext OakLabSeenAllText
	promptbutton
	verbosegivekeyitem OVAL_CHARM
	writetext OakLabOvalCharmText
	waitbutton
.NoOvalCharm
	checkkeyitem SHINY_CHARM
	iftruefwd .NoShinyCharm
	setval16 NUM_POKEMON
	special CountCaught
	iffalsefwd .NoShinyCharm
	writetext OakLabCaughtAllText
	promptbutton
	verbosegivekeyitem SHINY_CHARM
	writetext OakLabShinyCharmText
	waitbutton
.NoShinyCharm
	jumpthisopenedtext

	text "If you're in the area, I hope you"
	line "come visit again."
	done

.BattleOak:
	checkevent EVENT_LISTENED_TO_OAK_INTRO
	iftruefwd .HeardIntro
	writetext OakMightBeReadyText
	waitbutton
	setevent EVENT_LISTENED_TO_OAK_INTRO
.HeardIntro:
	writetext OakChallengeText
	yesorno
	iffalsefwd .NotReady
	writetext OakSeenText
	waitbutton
	closetext
	winlosstext OakWinText, 0
	setlasttalked OAKSLAB_OAK
	loadtrainer PROF_OAK, 1
	startbattle
	reloadmapafterbattle
	opentext
	writetext OakOpenMtSilverText
	promptbutton
	setevent EVENT_BEAT_PROF_OAK
	setevent EVENT_OPENED_MT_SILVER
	sjump .CheckPokedex

.NotReady:
	writetext OakRefusedText
	promptbutton
	sjump .CheckPokedex

.Complain1:
	writetext OakNoEliteFourRematchText
	promptbutton
	sjump .CheckPokedex

.Complain2:
	writetext OakNoKantoBadgesText
	promptbutton
	sjump .CheckPokedex

EeveeDollScript:
	turnobject OAKSLAB_OAK, RIGHT
	opentext
	writetext ProfOakEeveeDollTradeText
	waitbutton
	checkitem EVERSTONE
	iffalse_jumpopenedtext NoEverstoneText
	writetext WantToTradeText
	yesorno
	iffalse_jumpopenedtext NoTradeText
	takeitem EVERSTONE
	disappear OAKSLAB_EEVEE_DOLL
	setevent EVENT_DECO_EEVEE_DOLL
	writetext EeveeDollText
	playsound SFX_ITEM
	pause 60
	waitbutton
	writetext EeveeDollSentText
	waitbutton
	jumpthisopenedtext

	text "Prof.Oak: Set it somewhere you"
	line "can appreciate it!"
	done

OakWelcomeKantoText:
	text "Oak: Ah, <PLAYER>!"

	para "It's good of you to come all this"
	line "way to Kanto."

	para "What do you think of the"
	line "trainers out here?"

	para "Pretty tough, huh?"
	done

OakLabGiveStarterText:
	text "Oak: Oh, so Prof. Ivy says"
	line "hello?"

	para "Thanks for conveying her"
	line "message, <PLAYER>."

	para "She's a good friend of mine."

	para "If she gave you a #mon, let"
	line "me do the same!"

	para "You don't see this #mon very"
	line "often in Kanto or Johto."
	done

OakLabPartyAndBoxFullText:
	text "Hm, you don't have room for it,"
	line "and your Box is full."
	done

OakLabDexCheckText:
	text "How is your Digivice coming?"

	para "Let's see…"
	done

OakLabCatchMoreText:
	text "I want to thank you for being"
	line "of such help"

	para "with filling out the Digivice."

	para "Take this as a reward for your"
	line "hard work!"
	done

OakLabCatchCharmText:
	text "Holding a Catch Charm will"
	line "improve your chances"

	para "of a critical capture."

	para "That's when your # Ball is"
	line "thrown just right"

	para "and is more likely to succeed!"
	done

OakLabSeenAllText:
	text "You've been meeting new #mon"
	line "at a good clip, haven't you?"

	para "Take this as a reward for your"
	line "hard work!"
	done

OakLabOvalCharmText:
	text "Holding an Oval Charm will"
	line "improve your chances of finding"

	para "a Digi-egg at the Day-Care."
	done

OakLabCaughtAllText:
	text "I was completely justified in"
	line "giving you that Digivice."

	para "It is a testament to your"
	line "effort…"

	para "And to the support of the many"
	line "who helped you…"

	para "And to the bonds you have built"
	line "with your #mon!"

	para "Take this as a reward for your"
	line "hard work!"
	done

OakLabShinyCharmText:
	text "Holding a Shiny Charm will"
	line "improve your chances"

	para "of finding a shiny #mon!"
	done


OakMightBeReadyText:
	text "Oak: Incredible, <PLAYER>!"

	para "You won against the Elite Four"
	line "a second time!"

	para "You just might be ready to"
	line "ascend Mt.Silver."
	done

OakChallengeText:
	text "Oak: Mt.Silver is a tall mountain"
	line "that is home"

	para "to many wild #mon."

	para "It's too dangerous for your"
	line "average trainer,"

	para "so it's off limits."

	para "I'll need to see your skills"
	line "for myself."

	para "Are you ready for a battle?"
	done

OakRefusedText:
	text "Oak: Come back when you're"
	line "ready."
	done

OakSeenText:
	text "Oak: Put everything you have"
	line "into this battle!"
	done

OakWinText:
	text "I was right in my assessment"
	line "of you!"
	done

OakOpenMtSilverText:
	text "Oak: Spectacular, <PLAYER>!"

	para "I'll make arrangements so that"
	line "you can go to Mt. Silver."

	para "It's unusual,"

	para "but we can make an exception in"
	line "your case, <PLAYER>."

	para "Go up to Indigo Plateau. You"
	line "can reach Mt.Silver from there."

	para "…"

	para "I let Red train on Mt.Silver"
	line "after his first defeat"

	para "as Champion."

	para "But he hasn't come back…"
	done

OakNoKantoBadgesText:
	text "Oak: Hmm? You're not collecting"
	line "the Crests of Kanto?"

	para "The Gym Leaders in Kanto are"
	line "as tough"

	para "as any you battled in Johto."

	para "I recommend that you challenge"
	line "them."
	done

OakNoEliteFourRematchText:
	text "Oak: Wow! That's excellent!"

	para "You collected the Crests of"
	line "Kanto. Well done!"

	para "Now you can challenge the Elite"
	line "Four with their best #mon."

	para "Keep trying hard, <PLAYER>!"
	done

OakYesKantoBadgesText:
	text "Oak: Ah, you're collecting the"
	line "Crests of Kanto."

	para "I imagine that it's hard, but the"
	line "experience is sure to help you."

	para "After you earn all eight,"

	para "you can challenge the Elite Four"
	line "at their best."

	para "Keep trying hard, <PLAYER>!"
	done

OaksAssistant1Text:
	text "The Prof's #mon Talk radio"
	line "program isn't"

	para "aired here in Kanto."

	para "It's a shame--I'd like to hear it."
	done

OaksAssistant2Text:
	text "Thanks to your work on"
	line "the Digivice,"

	para "the Prof's research is coming"
	line "along great."
	done

OaksAssistant3Text:
	text "Don't tell anyone,"

	para "but Prof.Oak's #mon Talk isn't"
	line "a live broadcast."
	done

OaksLabPoster1Text:
	text "Press Start to open the Menu."
	done

OaksLabPoster2Text:
	text "The Save option is on the Menu."

	para "Use it in a timely manner."
	done

OaksLabPCText:
	text "There's an e-mail message on"
	line "the PC."

	para "…"

	para "Prof.Oak, how is your research"
	line "coming along?"

	para "I'm still plugging away."

	para "I heard rumors that <PLAYER>"
	line "is getting quite a reputation."

	para "I'm delighted to hear that."

	para "Elm in New Bark Town 8-)"
	done

ProfOakEeveeDollTradeText:
	text "Oak: Oh, are you admiring my"
	line "Eevee Doll?"

	para "I'll trade it to you for"
	line "an Everstone."
	done

NoEverstoneText:
	text "But you don't have one"
	line "of those…"
	done

WantToTradeText:
	text "Do you want to trade?"
	done

NoTradeText:
	text "It will still be here if you"
	line "change your mind."
	done

EeveeDollText:
	text "<PLAYER> received Eevee Doll."
	done

EeveeDollSentText:
	text "Eevee Doll was sent home."
	done


OaksLabPokedexText:
	text "It's Prof.Oak's Digivice."
	done
