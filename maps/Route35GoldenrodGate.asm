Route35GoldenrodGate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  0, ROUTE_35, 1
	warp_event  5,  0, ROUTE_35, 2
	warp_event  4,  7, GOLDENROD_CITY, 12
	warp_event  5,  7, GOLDENROD_CITY, 12

	def_coord_events

	def_bg_events

	def_object_events
	object_event  0,  4, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, RandyScript, -1
	object_event  6,  4, SPRITE_BREEDER, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route35GoldenrodGatePokefanFScript, -1
	object_event  3,  2, SPRITE_FAT_GUY, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, PAL_NPC_PURPLE, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route35GoldenrodGateFisherText, -1

RandyScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_HP_UP_FROM_RANDY
	iftruefwd .gothpup
	checkevent EVENT_GAVE_KENYA
	iftruefwd .questcomplete
	checkevent EVENT_GOT_KENYA
	iftruefwd .alreadyhavekenya
	writetext Route35GoldenrodGateRandyAskTakeThisMonToMyFriendText
	yesorno
	iffalsefwd .refused
	readvar VAR_PARTYCOUNT
	ifequalfwd PARTY_LENGTH, .partyfull
	writetext Route35GoldenrodGateRandyThanksText
	promptbutton
	waitsfx
	writetext Route35GoldenrodGatePlayerReceivedAMonWithMailText
	playsound SFX_KEY_ITEM
	waitsfx
	givepoke TOKOMON, FEMALE | PLAIN_FORM, 10, NO_ITEM, NET_BALL, NO_MOVE, GiftSpearowName, GiftSpearowOTName, 01001
	givepokemail GiftSpearowMail
	setevent EVENT_GOT_KENYA
.alreadyhavekenya
	jumpthisopenedtext

	text "You can read it, but don't lose"
	line "it! Route 31!"

	para "Oh, yeah. There was a weird"
	line "tree blocking the road."

	para "I wonder if it's been cleared?"
	done

.partyfull
	jumpthisopenedtext

	text "You can't carry another #mon…"
	done

.refused
	jumpthisopenedtext

	text "Oh… Never mind, then…"
	done

.questcomplete
	writetext Route35GoldenrodGateRandySomethingForYourTroubleText
	promptbutton
	verbosegiveitem HP_UP, iffalsefwd .bagfull
	setevent EVENT_GOT_HP_UP_FROM_RANDY
.gothpup
	writetext Route35GoldenrodGateRandyMyPalWasSnoozingRightText
	waitbutton
.bagfull
	endtext

GiftSpearowMail:
	db   FLOWER_MAIL
	setcharmap no_ngrams
	db   "Dark Cave leads"
	next "to another road@"
	setcharmap default

GiftSpearowName:
	rawchar "Kenya@"

GiftSpearowOTName:
	rawchar "Randy@"

Route35GoldenrodGatePokefanFScript:
	faceplayer
	opentext
	checkevent EVENT_FOUGHT_SUDOWOODO
	iftruefwd .aftersudowoodo
	jumpthisopenedtext

	text "A strange tree is blocking"
	line "the road."

	para "It wriggles around if you talk"
	line "to it."

	para "I heard it became wild"

	para "when someone watered it with"
	line "a SquirtBottle."
	done

.aftersudowoodo
	jumpthisopenedtext

	text "I like the #mon Lullaby they"
	line "play on the radio."
	done

Route35GoldenrodGateRandyAskTakeThisMonToMyFriendText:
	text "Excuse me, kid! Can you do a"
	line "guy a favor?"

	para "Can you take this #mon with"
	line "Mail to my friend?"

	para "He's on Route 31."
	done

Route35GoldenrodGateRandyThanksText:
	text "You will? Perfect! Thanks, kid!"

	para "My pal's a chubby guy who"
	line "snoozes all the time."

	para "You'll recognize him right away!"
	done

Route35GoldenrodGatePlayerReceivedAMonWithMailText:
	text "<PLAYER> received a #mon"
	line "with Mail."
	done




Route35GoldenrodGateRandySomethingForYourTroubleText:
	text "Thanks, kid! You made the"
	line "delivery for me!"

	para "Here's something for your"
	line "trouble!"
	done

Route35GoldenrodGateRandyMyPalWasSnoozingRightText:
	text "My pal was snoozing, right?"
	line "Heh, what'd I say?"
	done



Route35GoldenrodGateFisherText:
	text "I wonder how many kinds of"
	line "#mon there are in the world."

	para "Three years ago,"

	para "Prof.Oak said that there were"
	line "150 different kinds."
	done
