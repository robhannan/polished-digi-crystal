CeladonHotelRoom2_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  5, CELADON_HOTEL_2F, 3
	warp_event  4,  5, CELADON_HOTEL_2F, 3

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  2, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_PURPLE, OBJECTTYPE_SCRIPT, 0, MrHyperScript, -1

MrHyperScript:
	faceplayer
	opentext
	checkevent EVENT_TALKED_TO_MR_HYPER
	iftruefwd .IntroDone
	writetext .TextIntro
	waitbutton
	setevent EVENT_TALKED_TO_MR_HYPER
	; fallthrough
.IntroDone:
	writetext .TextAskTrain
	yesorno
	iffalse_jumpopenedtext .TextComeBackAnytime
.CheckBottleCaps:
	checkitem BOTTLE_CAP
	iffalse_jumpopenedtext .TextNoBottleCaps
	writetext .TextTrainWho
	waitbutton
	special Special_HyperTrain
	iffalse_jumpopenedtext .TextComeBackAnytime
	takeitem BOTTLE_CAP
	writetext .TextGotStronger
	waitbutton
	writetext .TextTrainSomeMore
	yesorno
	iftrue .CheckBottleCaps
	jumpthisopenedtext

.TextComeBackAnytime:
	text "Come back anytime! Mr. Hyper"
	line "will always be hyped up to"
	cont "see you!"
	done

.TextIntro:
	text "I'm Mr. Hyper!"
	line "Want to know why?"

	para "Because I can help #mon"
	line "perform Hyper Training!"

	para "It lets a #mon that has"
	line "maxed out its effort become"
	cont "even stronger!"

	para "This training will help them"
	line "increase their stats."

	para "If you want me to train up your"
	line "#mon, bring me some"
	cont "Bottle Caps."
	done

.TextAskTrain:
	text "What do you say? Want to try"
	line "my Hyper Training?"
	done

.TextNoBottleCaps:
	text "You don't have any Bottle Caps?"

	para "I know Fishermen snag"
	line "them sometimes…"
	done

.TextTrainWho:
	text "Hyper Train which #mon?"
	done

.TextGotStronger:
	text "All done! My Hyper training"
	line "improved "
	text_ram wStringBuffer1
	text "'s"
	cont "stats!"
	done

.TextTrainSomeMore:
	text "Hyper Train more #mon?"
	done
