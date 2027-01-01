Route39_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_CMDQUEUE, Route39SetUpPaletteSwap

	def_warp_events
	warp_event  2, 19, ROUTE_39_BARN, 1
	warp_event  7, 19, ROUTE_39_FARMHOUSE, 1
	warp_event  9,  5, ROUTE_39_RUGGED_ROAD_GATE, 3
	warp_event  3, 19, ROUTE_39_BARN, 2

	def_coord_events

	def_bg_events
	bg_event  5, 47, BGEVENT_JUMPTEXT, Route39TrainerTipsText
	bg_event  8, 21, BGEVENT_JUMPTEXT, MoomooFarmSignText
	bg_event 11,  7, BGEVENT_JUMPTEXT, RuggedRoadAheadSignText
	bg_event 15, 25, BGEVENT_JUMPTEXT, Route39SignText
	bg_event  8,  9, BGEVENT_JUMPTEXT, Route39AdvancedTips1Text
	bg_event 14, 31, BGEVENT_JUMPTEXT, Route39AdvancedTips2Text
	bg_event  5, 29, BGEVENT_ITEM + NUGGET, EVENT_ROUTE_39_HIDDEN_NUGGET

	def_object_events
	object_event  7, 30, SPRITE_COWGIRL, SPRITEMOVEDATA_WANDER, 1, 2, -1, 0, OBJECTTYPE_SCRIPT, 0, Route39CowgirlAnnieScript, -1
	object_event 13, 45, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 5, GenericTrainerSailorEugene, -1
	object_event 10, 38, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_TRAINER, 4, TrainerPokefanmDerek1, -1
	object_event 11, 35, SPRITE_POKEFAN_F, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerPokefanfRuth, -1
	pokemon_event  3, 28, MILTANK, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_WHITE_PINK, Route39MiltankText, -1
	pokemon_event  6, 27, MILTANK, SPRITEMOVEDATA_POKEMON, (1 << MORN) | (1 << DAY), PAL_MON_WHITE_PINK, Route39MiltankText, -1
	pokemon_event  4, 31, MILTANK, SPRITEMOVEDATA_POKEMON, (1 << MORN) | (1 << DAY), PAL_MON_WHITE_AZURE, Route39MiltankText, -1
	pokemon_event  8, 29, MILTANK, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_WHITE_PINK, Route39MiltankText, -1
	object_event 13, 23, SPRITE_PSYCHIC, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerPsychicNorman, -1
	fruittree_event  9, 26, FRUITTREE_ROUTE_39, CHESTO_BERRY, PAL_NPC_PURPLE
	object_event  4, 38, SPRITE_POKEFAN_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_DARK_PURPLE, OBJECTTYPE_SCRIPT, 0, TrainerPokefanfJaime, -1
	object_event  4, 46, SPRITE_BEAUTY, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route39BeautyText, -1
	object_event 15, 12, SPRITE_HIKER, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route39HikerText, -1
	object_event 25, 25, SPRITE_BEAUTY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerBeautyOlivia, -1
	tmhmball_event  1, 23, TM_BULLDOZE, EVENT_ROUTE_39_TM_BULLDOZE
	smashrock_event 12, 10
	smashrock_event 15,  8

	object_const_def
	const ROUTE39_COWGIRL

Route39SetUpPaletteSwap:
	usepaletteswap .PaletteSwap
	endcallback

.PaletteSwap:
	paletteswap 0, 255, 0, 34, PAL_BG_WATER, OlivineCityFlagPalettes, Route39BarnRoofRoofPalettes
	db -1 ; end

TrainerPokefanmDerek1:
	trainer POKEFANM, DEREK1, EVENT_BEAT_POKEFANM_DEREK, PokefanmDerek1SeenText, PokefanmDerek1BeatenText, 0, .Script

.Script:
	loadvar VAR_CALLERID, PHONE_POKEFANM_DEREK
	opentext
	checkflag ENGINE_DEREK_HAS_NUGGET
	iftruefwd .HasNugget
	checkcellnum PHONE_POKEFANM_DEREK
	iftruefwd .NumberAccepted
	checkpoke GATOMON
	iffalsefwd .WantsPikachu
	checkevent EVENT_DEREK_ASKED_FOR_PHONE_NUMBER
	iftruefwd .AskedAlready
	writetext PokefanMDerekText_NotBragging
	promptbutton
	setevent EVENT_DEREK_ASKED_FOR_PHONE_NUMBER
	scall .AskNumber1
	sjumpfwd .AskForNumber

.AskedAlready:
	scall .AskNumber2
.AskForNumber:
	askforphonenumber PHONE_POKEFANM_DEREK
	ifequalfwd $1, .PhoneFull
	ifequalfwd $2, .NumberDeclined
	gettrainername POKEFANM, DEREK1, STRING_BUFFER_3
	scall .RegisteredNumber
	sjumpfwd .NumberAccepted

.HasNugget:
	scall .Gift
	verbosegiveitem NUGGET, iffalsefwd .NoRoom
	clearflag ENGINE_DEREK_HAS_NUGGET
	sjumpfwd .NumberAccepted

.NoRoom:
	sjumpfwd .PackFull

.WantsPikachu:
	jumpthisopenedtext

	text "Gatomon is it! Don't you agree?"
	done

.AskNumber1:
	jumpstd asknumber1m

.AskNumber2:
	jumpstd asknumber2m

.RegisteredNumber:
	jumpstd registerednumberm

.NumberAccepted:
	jumpstd numberacceptedm

.NumberDeclined:
	jumpstd numberdeclinedm

.PhoneFull:
	jumpstd phonefullm

.Gift:
	jumpstd giftm

.PackFull:
	jumpstd packfullm

GenericTrainerPokefanfRuth:
	generictrainer POKEFANF, RUTH, EVENT_BEAT_POKEFANF_RUTH, PokefanfRuthSeenText, PokefanfRuthBeatenText

	text "Do you know about baby"
	line "#mon?"

	para "I bet they're just adorable!"
	done

Route39CowgirlAnnieScript:
	checkevent EVENT_GOT_PP_MAX_FROM_ROUTE_39_LEADER
	iftrue_jumptextfaceplayer .AfterText2
	faceplayer
	checkevent EVENT_BEAT_COWGIRL_ANNIE
	iftruefwd .Beaten
	checkevent EVENT_BEAT_BIRD_KEEPER_TOBY
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_SAILOR_HARRY
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_LASS_DANA
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_SCHOOLBOY_CHAD
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_BEAUTY_VALENCIA
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_BEAUTY_OLIVIA
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_POKEFANM_DEREK
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_POKEFANF_RUTH
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_SAILOR_EUGENE
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_PSYCHIC_NORMAN
	iffalse_jumptext .IntroText
	checkevent EVENT_BEAT_POKEFANF_JAIME
	iffalse_jumptext .IntroText
	opentext
	writetext .QuestionText
	yesorno
	iffalse_jumpopenedtext .RefusedText
	writetext .SeenText
	waitbutton
	closetext
	winlosstext .BeatenText, 0
	setlasttalked ROUTE39_COWGIRL
	loadtrainer COWGIRL, ANNIE
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_COWGIRL_ANNIE
.Beaten:
	opentext
	writetext .AfterText1
	promptbutton
	verbosegiveitem PP_MAX, iffalse_endtext
	setevent EVENT_GOT_PP_MAX_FROM_ROUTE_39_LEADER
	jumpthisopenedtext

.AfterText2:
	text "We make cheese and yogurt out"
	line "of Miltank milk."
	done

.IntroText:
	text "Hey! Don't scare the Miltank!"

	para "…Oh, you want to battle?"

	para "I'm doing farm work right now…"

	para "Tell ya what--beat everyone"
	line "else from Ecruteak to Olivine"

	para "and I'll fight ya."

	para "Some o' them might only want to"
	line "battle ya when it's dark out."
	done

.QuestionText:
	text "I'm done with my chores,"

	para "and you're done clearing"
	line "these routes."

	para "Now then, my team beat Morty,"
	line "and I reckon we can beat you."

	para "What do you say?"
	done

.RefusedText:
	text "Shucks. Back to tending the"
	line "Miltank, then."
	done

.SeenText:
	text "I'll show ya what a Cowgirl"
	line "can do!"
	done

.BeatenText:
	text "I spilled some milk…"
	done

.AfterText1:
	text "Whew! That was an intense"
	line "break!"

	para "Thanks for the fun, partner."

	para "Take this with ya!"
	done

GenericTrainerSailorEugene:
	generictrainer SAILOR, EUGENE, EVENT_BEAT_SAILOR_EUGENE, SailorEugeneSeenText, SailorEugeneBeatenText

	text "My #mon were caught and"
	line "raised overseas."

	para "They're my companions on those"
	line "long voyages."
	done

GenericTrainerPsychicNorman:
	generictrainer PSYCHIC_T, NORMAN, EVENT_BEAT_PSYCHIC_NORMAN, PsychicNormanSeenText, PsychicNormanBeatenText

	text "You know how #mon have"
	line "different abilities?"

	para "People are like that too."
	line "Everyone has different"
	cont "potential."
	done

TrainerPokefanfJaime:
	faceplayer
	opentext
	checktime 1 << NITE
	iffalsefwd .NotNight
	checkevent EVENT_BEAT_POKEFANF_JAIME
	iftruefwd .Beaten
	writetext PokefanfJaimeSeenText
	waitbutton
	closetext
	winlosstext PokefanfJaimeBeatenText, 0
	loadtrainerwithpal POKEFANF, JAIME, TRAINERPAL_DARK_POKEFANF
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_POKEFANF_JAIME
	endtext

.Beaten:
	jumpthisopenedtext

	text "I met my Gabumon at night,"
	line "right here on Route 39."

	para "I'm not sure why, but it seems"
	line "to like it when I train here."

	para "It seems to become friendlier"

	para "by training here than anywhere"
	line "else."
	done

.NotNight:
	jumpthisopenedtext

	text "Ufufufu… I hope it gets"
	line "dark soon."
	done

Route39MiltankText:
	text "Miltank: Mooo!"
	done

SailorEugeneSeenText:
	text "I just got back to Olivine."

	para "So how about a #mon battle?"
	done

SailorEugeneBeatenText:
	text "Awaaargh!"
	done

PokefanmDerek1SeenText:
	text "This is a good time to brag"
	line "about my Gatomon!"
	done

PokefanmDerek1BeatenText:
	text "I had no time to show"
	line "off Gatomon…"
	done

PokefanMDerekText_NotBragging:
	text "I'm not listening to your"
	line "bragging!"

	para "We # Fans have a policy of"
	line "not listening"

	para "to other people brag!"
	done

PokefanfRuthSeenText:
	text "Such darling #mon."

	para "Let's show our #mon together"
	line "at the same time."
	done

PokefanfRuthBeatenText:
	text "I don't mind losing."
	done


PsychicNormanSeenText:
	text "Let me see what your #mon"
	line "are capable of."
	done

PsychicNormanBeatenText:
	text "Ooh, your #mon have"
	line "potential."
	done


PokefanfJaimeSeenText:
	text "You came at just the right time."

	para "Let's battle."
	done

PokefanfJaimeBeatenText:
	text "Oh, how disappointing…"
	done


Route39BeautyText:
	text "Which is taller: the Bell Tower"
	line "in Ecruteak City,"

	para "or the Lighthouse in Olivine"
	line "City?"

	para "The Bell Tower, no doubt!"
	done

Route39HikerText:
	text "North of Olivine is the frontier"
	line "of Johto!"

	para "An intense hike through"
	line "rugged terrain,"

	para "then scaling an icy mountain…"

	para "I've heard that some #mon"
	line "have adapted"

	para "to survive the harsh climate."

	para "…But without a pair of"
	line "Go-Goggles for safety,"

	para "I can't even start on the hike…"
	done

Route39SignText:
	text "Route 39"

	para "Olivine City - Ecruteak City"
	done

Route39AdvancedTips1Text:
	text "Advanced Tips!"

	para "Sandstorms boost Special"
	line "Defense of Rock-type #mon!"

	para "And, Hail boosts the Defense of"
	line "Ice-type #mon!"
	done

Route39AdvancedTips2Text:
	text "Advanced Tips!"

	para "A #mon with the Compound"
	line "Eyes ability,"

	para "or one holding an Amulet Coin,"

	para "is more likely to encounter a"
	line "wild #mon holding an item!"
	done

RuggedRoadAheadSignText:
	text "Rugged Road ahead"

	para "North to"
	line "Snowtop Mountain"
	done

MoomooFarmSignText:
	text "Moomoo Farm"

	para "Enjoy Our Fresh and Tasty Milk"
	done

Route39TrainerTipsText:
	text "Trainer Tips"

	para "Use Headbutt on trees to shake"
	line "#mon out."

	para "Different kinds of #mon drop"
	line "out of trees."

	para "Use Headbutt on any tree"
	line "you see!"
	done
