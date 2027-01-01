Route45_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7,  3, DARK_CAVE_BLACKTHORN_ENTRANCE, 1
	warp_event 16, 26, HIDDEN_CAVE_GROTTO, 1

	def_coord_events

	def_bg_events
	bg_event 17,  3, BGEVENT_JUMPTEXT, Route45SignText
	bg_event  6,  4, BGEVENT_JUMPTEXT, Route45DarkCaveSignText
	bg_event 17, 82, BGEVENT_ITEM + PP_UP, EVENT_ROUTE_45_HIDDEN_PP_UP
	bg_event 16, 25, BGEVENT_JUMPSTD, cavegrotto, HIDDENGROTTO_ROUTE_45

	def_object_events
	object_event 19, 79, SPRITE_DRAGON_TAMER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_SCRIPT, 0, Route45Dragon_tamerScript, -1
	object_event  5, 63, SPRITE_BATTLE_GIRL, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerBattleGirlNozomi, -1
	object_event 12, 20, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerHikerErik, -1
	object_event 19, 69, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerHikerMichael, -1
	object_event  7, 32, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerHikerParry, -1
	object_event 13, 69, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerHikerTimothy, -1
	object_event 16, 54, SPRITE_BLACK_BELT, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerBlackbeltKenji, -1
	object_event 21, 22, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerCooltrainermRyan, -1
	object_event  6, 37, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerCooltrainerfKelly, -1
	fruittree_event 20, 84, FRUITTREE_ROUTE_45, LEPPA_BERRY, PAL_NPC_RED
	itemball_event  8, 55, NUGGET, 1, EVENT_ROUTE_45_NUGGET
	itemball_event  5, 70, REVIVE, 1, EVENT_ROUTE_45_REVIVE
	itemball_event  7, 24, ELIXIR, 1, EVENT_ROUTE_45_ELIXIR
	itemball_event 15, 36, MAX_POTION, 1, EVENT_ROUTE_45_MAX_POTION
	object_event  4, 74, SPRITE_CAMPER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerCamperQuentin, -1
	object_event -5, 91, SPRITE_HIKER, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, -1

	object_const_def
	const ROUTE45_DRAGON_TAMER

Route45Dragon_tamerScript:
	checkevent EVENT_GOT_FOCUS_SASH_FROM_ROUTE_45_LEADER
	iftrue_jumptextfaceplayer .AfterText2
	faceplayer
	checkevent EVENT_BEAT_DRAGON_TAMER_AEGON
	iftruefwd .Beaten
	checkevent EVENT_BEAT_BATTLE_GIRL_NOZOMI
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_BLACKBELT_KENJI
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_HIKER_ERIK
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_HIKER_MICHAEL
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_HIKER_PARRY
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_HIKER_TIMOTHY
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_COOLTRAINERM_RYAN
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_COOLTRAINERF_KELLY
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_CAMPER_QUENTIN
	iffalse_jumptext .IntroText
	opentext
	writetext .QuestionText
	yesorno
	iffalse_jumpopenedtext .RefusedText
	writetext .SeenText
	waitbutton
	closetext
	winlosstext .BeatenText, 0
	setlasttalked ROUTE45_DRAGON_TAMER
	loadtrainer DRAGON_TAMER, AEGON
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_DRAGON_TAMER_AEGON
.Beaten:
	opentext
	writetext .AfterText1
	promptbutton
	verbosegiveitem FOCUS_SASH, iffalse_endtext
	setevent EVENT_GOT_FOCUS_SASH_FROM_ROUTE_45_LEADER
	jumpthisopenedtext

.AfterText2:
	text "The art of training Dragon-type"
	line "#mon is just amazing."

	para "You should become a Dragon"
	line "Tamer too."
	done

.IntroText:
	text "I'm training my dragons here."

	para "Huh? A battle?"

	para "I want a good one, so prove to"
	line "me that you're strong."

	para "Win against every trainer on"
	line "this route and I'll battle you."
	done

.QuestionText:
	text "Oh, you're ready. It's time for a"
	line "duel: your #mon versus"
	cont "my dragons."

	para "Should we start now?"
	done

.RefusedText:
	text "No problem."
	line "I'll keep on training."
	done

.SeenText:
	text "Let's see if you can handle my"
	line "dragons' unyielding focus."

	para "Go, Kimeramon!"
	done

.BeatenText:
	text "How powerful!"
	line "My #mon were no match"
	cont "for you."
	done

.AfterText1:
	text "Your strength rivals my own!"

	para "Take this. You deserve it."
	done

GenericTrainerBattleGirlNozomi:
	generictrainer BATTLE_GIRL, NOZOMI, EVENT_BEAT_BATTLE_GIRL_NOZOMI, BattleGirlNozomiSeenText, BattleGirlNozomiBeatenText

	text "Thanks for the workout,"
	line "<PLAYER>!"
	done

TrainerBlackbeltKenji:
	trainer BLACKBELT_T, KENJI1, EVENT_BEAT_BLACKBELT_KENJI, BlackbeltKenji1SeenText, BlackbeltKenji1BeatenText, 0, BlackbeltKenji1Script

BlackbeltKenji1Script:
	loadvar VAR_CALLERID, PHONE_BLACKBELT_KENJI
	opentext
	checkcellnum PHONE_BLACKBELT_KENJI
	iftruefwd .Registered
	checkevent EVENT_KENJI_ASKED_FOR_PHONE_NUMBER
	iftruefwd .AskedAlready
	special Special_SampleKenjiBreakCountdown
	writetext BlackbeltKenjiAfterBattleText
	waitbutton
	setevent EVENT_KENJI_ASKED_FOR_PHONE_NUMBER
	scall Route45AskNumber1M
	sjumpfwd .AskForNumber

.AskedAlready:
	scall Route45AskNumber2M
.AskForNumber:
	askforphonenumber PHONE_BLACKBELT_KENJI
	ifequalfwd $1, Route45PhoneFullM
	ifequalfwd $2, Route45NumberDeclinedM
	gettrainername BLACKBELT_T, KENJI1, STRING_BUFFER_3
	scall Route45RegisteredNumberM
	sjumpfwd Route45NumberAcceptedM

.Registered:
	readvar VAR_KENJI_BREAK
	ifnotequal $1, Route45NumberAcceptedM
	checktime 1 << MORN
	iftruefwd .Morning
	checktime (1 << EVE) | (1 << NITE)
	iftruefwd .Night
	checkevent EVENT_KENJI_ON_BREAK
	iffalsefwd Route45NumberAcceptedM
	scall Route45GiftM
	verbosegiveitem PP_UP, iffalsefwd .NoRoom
	clearevent EVENT_KENJI_ON_BREAK
	special Special_SampleKenjiBreakCountdown
	sjumpfwd Route45NumberAcceptedM

.Morning:
	jumpthisopenedtext

	text "I'm going to train a bit more"
	line "before I break for lunch."
	done

.Night:
	jumpthisopenedtext

	text "We had plenty of rest at lunch,"

	para "so now we're all ready to"
	line "go again!"

	para "We're going to train again!"
	done

.NoRoom:
	sjumpfwd Route45PackFullM

Route45AskNumber1M:
	jumpstd asknumber1m

Route45AskNumber2M:
	jumpstd asknumber2m

Route45RegisteredNumberM:
	jumpstd registerednumberm

Route45NumberAcceptedM:
	jumpstd numberacceptedm

Route45NumberDeclinedM:
	jumpstd numberdeclinedm

Route45PhoneFullM:
	jumpstd phonefullm

Route45RematchM:
	jumpstd rematchm

Route45GiftM:
	jumpstd giftm

Route45PackFullM:
	jumpstd packfullm

HikerParryHasIron:
	setevent EVENT_PARRY_IRON
	jumpstd packfullm
	end

Route45RematchGiftM:
	jumpstd rematchgiftm

GenericTrainerHikerErik:
	generictrainer HIKER, ERIK, EVENT_BEAT_HIKER_ERIK, HikerErikSeenText, HikerErikBeatenText

	text "I'll head back to Blackthorn's Ice"
	line "Path and train some more."
	done

GenericTrainerHikerMichael:
	generictrainer HIKER, MICHAEL, EVENT_BEAT_HIKER_MICHAEL, HikerMichaelSeenText, HikerMichaelBeatenText

	text "Boy, do I love HP Up! Mmmm,"
	line "yum!"

	para "I keep drinking my #mon's!"

	para "I can't help it!"
	done

TrainerHikerParry:
	trainer HIKER, PARRY1, EVENT_BEAT_HIKER_PARRY, HikerParry1SeenText, HikerParry1BeatenText, 0, HikerParry1Script

HikerParry1Script:
	loadvar VAR_CALLERID, PHONE_HIKER_PARRY
	opentext
	checkflag ENGINE_PARRY_READY_FOR_REMATCH
	iftruefwd .WantsBattle
	checkcellnum PHONE_HIKER_PARRY
	iftrue Route45NumberAcceptedM
	checkevent EVENT_PARRY_ASKED_FOR_PHONE_NUMBER
	iftruefwd .AskedAlready
	writetext HikerParryAfterBattleText
	promptbutton
	setevent EVENT_PARRY_ASKED_FOR_PHONE_NUMBER
	scall Route45AskNumber1M
	sjumpfwd .AskForNumber

.AskedAlready:
	scall Route45AskNumber2M
.AskForNumber:
	askforphonenumber PHONE_HIKER_PARRY
	ifequal $1, Route45PhoneFullM
	ifequal $2, Route45NumberDeclinedM
	gettrainername HIKER, PARRY1, STRING_BUFFER_3
	scall Route45RegisteredNumberM
	sjump Route45NumberAcceptedM

.WantsBattle:
	scall Route45RematchM
	winlosstext HikerParry1BeatenText, 0
	readmem wParryFightCount
	ifequalfwd 2, .Fight2
	ifequalfwd 1, .Fight1
	ifequalfwd 0, .LoadFight0
.Fight2:
	checkevent EVENT_RESTORED_POWER_TO_KANTO
	iftruefwd .LoadFight2
.Fight1:
	checkevent EVENT_BEAT_ELITE_FOUR
	iftruefwd .LoadFight1
.LoadFight0:
	loadtrainer HIKER, PARRY1
	startbattle
	reloadmapafterbattle
	loadmem wParryFightCount, 1
	clearflag ENGINE_PARRY_READY_FOR_REMATCH
	end

.LoadFight1:
	loadtrainer HIKER, PARRY2
	startbattle
	reloadmapafterbattle
	loadmem wParryFightCount, 2
	clearflag ENGINE_PARRY_READY_FOR_REMATCH
	end

.LoadFight2:
	loadtrainer HIKER, PARRY3
	startbattle
	reloadmapafterbattle
	clearflag ENGINE_PARRY_READY_FOR_REMATCH
	checkevent EVENT_PARRY_IRON
	iftruefwd .HasIron
	checkevent EVENT_GOT_IRON_FROM_PARRY
	iftruefwd .GotIron
	scall Route45RematchGiftM
	verbosegiveitem IRON, iffalse HikerParryHasIron
	setevent EVENT_GOT_IRON_FROM_PARRY
	sjump Route45NumberAcceptedM

.GotIron:
	end

.HasIron:
	opentext
	writetext HikerParryGivesIronText
	waitbutton
	verbosegiveitem IRON, iffalse HikerParryHasIron
	clearevent EVENT_PARRY_IRON
	setevent EVENT_GOT_IRON_FROM_PARRY
	sjump Route45NumberAcceptedM

GenericTrainerHikerTimothy:
	generictrainer HIKER, TIMOTHY, EVENT_BEAT_HIKER_TIMOTHY, HikerTimothySeenText, HikerTimothyBeatenText

	text "The best thing to ever happen"
	line "to me was discovering #mon."
	done

GenericTrainerCooltrainermRyan:
	generictrainer COOLTRAINERM, RYAN, EVENT_BEAT_COOLTRAINERM_RYAN, CooltrainermRyanSeenText, CooltrainermRyanBeatenText

	text "I see you're raising your"
	line "#mon with care."

	para "The bond you build will save"
	line "you in tough situations."
	done

GenericTrainerCooltrainerfKelly:
	generictrainer COOLTRAINERF, KELLY, EVENT_BEAT_COOLTRAINERF_KELLY, CooltrainerfKellySeenText, CooltrainerfKellyBeatenText

	text "I'm not in favor of overly"
	line "powerful moves."

	para "I want to win, but I also don't"
	line "want to harm #mon."
	done

GenericTrainerCamperQuentin:
	generictrainer CAMPER, QUENTIN, EVENT_BEAT_CAMPER_QUENTIN, CamperQuentinSeenText, CamperQuentinBeatenText

	text "Have you been to the Battle"
	line "Tower?"

	para "I never, ever lose there, but…"
	done

BattleGirlNozomiSeenText:
	text "This is no place for weak"
	line "#mon!"
	done

BattleGirlNozomiBeatenText:
	text "What a fight!"
	done

HikerErikSeenText:
	text "Be prepared for anything!"

	para "Let me see if your #mon have"
	line "been raised properly!"
	done

HikerErikBeatenText:
	text "Oh, I lost that!"
	done

HikerMichaelSeenText:
	text "Yo! You're spunky! But you"
	line "know what?"

	para "When it comes to sheer"
	line "spunkiness, I'm the man!"
	done

HikerMichaelBeatenText:
	text "My #mon weren't spunky"
	line "enough!"
	done

HikerParry1SeenText:
	text "My #mon are power packed!"
	done

HikerParry1BeatenText:
	text "Wahahah! I'm the big loser!"
	done

HikerParryAfterBattleText:
	text "I'm not much good at thinking,"
	line "see?"

	para "So, I just plow ahead with"
	line "power!"
	done

HikerTimothySeenText:
	text "Why do I climb mountains?"

	para "Because they're there."

	para "Why do I train #mon?"

	para "Because they're there!"
	done

HikerTimothyBeatenText:
	text "Losses…"
	line "They're there too!"
	done

HikerParryGivesIronText:
	text "I just can't find a way to win!"

	para "Keep it up!"

	para "Oh,"

	para "and take this--it's the gift you"
	line "couldn't take when we last met."
	done

BlackbeltKenji1SeenText:
	text "I was training here alone."

	para "Behold the fruits of my labor!"
	done

BlackbeltKenji1BeatenText:
	text "Waaaargh!"
	done

BlackbeltKenjiAfterBattleText:
	text "This calls for extreme measures."

	para "I must take to the hills and"
	line "train in solitude."
	done

CooltrainermRyanSeenText:
	text "What are your thoughts on"
	line "raising #mon?"
	done

CooltrainermRyanBeatenText:
	text "You've won my respect."
	done

CooltrainerfKellySeenText:
	text "What is your battle strategy?"

	para "It is foolish to use strong"
	line "moves indiscriminately."
	done

CooltrainerfKellyBeatenText:
	text "Fine. I lost."
	done

CamperQuentinSeenText:
	text "I'm really, really tough!"

	para "Is there anywhere I can prove"
	line "how tough I really am?"
	done

CamperQuentinBeatenText:
	text "I was tough at the Battle"
	line "Tower…"
	done

Route45SignText:
	text "Route 45"
	line "Mountain Rd. Ahead"
	done

Route45DarkCaveSignText:
	text "Dark Cave"
	done
