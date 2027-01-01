PokemonFanClub_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  7, VERMILION_CITY, 3
	warp_event  5,  7, VERMILION_CITY, 3

	def_coord_events

	def_bg_events
	bg_event  7,  0, BGEVENT_JUMPTEXT, PokemonFanClubListenSignText
	bg_event  9,  0, BGEVENT_JUMPTEXT, PokemonFanClubBraggingSignText
	bg_event  0,  1, BGEVENT_READ, PokemonJournalGreenScript

	def_object_events
	object_event  2,  3, SPRITE_MON_ICON, SPRITEMOVEDATA_STILL, 0, VEEMON, -1, PAL_MON_TAN_PINK, OBJECTTYPE_SCRIPT, NO_FORM, ClefairyDollScript, EVENT_VERMILION_FAN_CLUB_DOLL
	object_event  4,  1, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, PokemonFanClubChairmanScript, -1
	object_event  6,  1, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, PokemonFanClubReceptionistText, -1
	object_event  2,  4, SPRITE_FAT_GUY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, PokemonFanClubClefairyGuyScript, -1
	object_event  7,  2, SPRITE_POKEFAN_F, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PokemonFanClubTeacherText, -1
	pokemon_event  7,  3, GOBLIMON, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_WHITE_GREEN, FanClubOddishText, -1

	object_const_def
	const POKEMONFANCLUB_CLEFAIRY_DOLL

PokemonFanClubChairmanScript:
	checkevent EVENT_LISTENED_TO_FAN_CLUB_PRESIDENT
	iftrue_jumptextfaceplayer PokemonFanClubChairmanMoreTalesToTellText
	faceplayer
	opentext
	checkevent EVENT_LISTENED_TO_FAN_CLUB_PRESIDENT_BUT_BAG_WAS_FULL
	iftruefwd .HeardSpeech
	writetext PokemonFanClubChairmanDidYouVisitToHearAboutMyMonText
	yesorno
	iffalse_jumpopenedtext PokemonFanClubChairmanHowDisappointingText
	writetext PokemonFanClubChairmanRapidashText
	promptbutton
.HeardSpeech:
	writetext PokemonFanClubChairmanIWantYouToHaveThisText
	promptbutton
	verbosegiveitem RARE_CANDY, iffalse_endtext
	setevent EVENT_LISTENED_TO_FAN_CLUB_PRESIDENT
	jumpthisopenedtext

	text "It's a Rare Candy that makes"
	line "#mon stronger."

	para "I prefer making my #mon"
	line "stronger by battling,"

	para "so you can have it."
	done

PokemonFanClubClefairyGuyScript:
	checkevent EVENT_GOT_LOST_ITEM_FROM_FAN_CLUB
	iftrue_jumptextfaceplayer PokemonFanClubClefairyGuyGoingToGetARealClefairyText
	checkevent EVENT_RESTORED_POWER_TO_KANTO
	iffalse_jumptextfaceplayer PokemonFanClubClefairyGuyClefairyIsSoAdorableText
	faceplayer
	opentext
	writetext PokemonFanClubClefairyGuyMakingDoWithADollIFoundText
	checkevent EVENT_MET_COPYCAT_FOUND_OUT_ABOUT_LOST_ITEM
	iftruefwd .FoundClefairyDoll
	waitendtext
.FoundClefairyDoll:
	promptbutton
	writetext PokemonFanClubClefairyGuyTakeThisDollBackToGirlText
	promptbutton
	waitsfx
	disappear POKEMONFANCLUB_CLEFAIRY_DOLL
	verbosegivekeyitem LOST_ITEM
	setevent EVENT_GOT_LOST_ITEM_FROM_FAN_CLUB
	endtext

PokemonJournalGreenScript:
	setflag ENGINE_READ_GREEN_JOURNAL
	jumpthistext

	text "#mon Journal"

	para "Special Feature: <PK><MN> Trainer"
	line "Leaf!"

	para "In addition to being a"
	line "powerful trainer,"

	para "Leaf is said to be fascinated by"
	line "legendary #mon."
	done

ClefairyDollScript:
	jumpthistext

	text "It's a Veemon!"
	line "Huh?"

	para "Oh, right. It's a Veemon"
	line "# Doll."
	done

PokemonFanClubChairmanDidYouVisitToHearAboutMyMonText:
	text "I'm the Chairman of the #mon"
	line "Fan Club."

	para "I've raised over 150 #mon."

	para "I'm very fussy when it comes"
	line "to #mon."

	para "Did you visit just to hear about"
	line "my #mon?"
	done

PokemonFanClubChairmanRapidashText:
	text "Good!"
	line "Then listen up!"

	para "So… my favorite SklGreymon…"

	para "It… cute… lovely… smart…"
	line "unbearably… plus… amazing…"
	cont "oh… you think so?…"
	cont "Too much… wild… beautiful…"
	cont "kindly… love it!"

	para "Hug it… when… sleeping… warm"
	line "and cuddly… Oh, and…"
	cont "spectacular… ravishing…"
	cont "simply divine…"
	cont "Oops! Look at the time! I've"
	cont "kept you too long!"
	done

PokemonFanClubChairmanIWantYouToHaveThisText:
	text "Thanks for hearing me out. I"
	line "want you to have this!"
	done


PokemonFanClubChairmanMoreTalesToTellText:
	text "Hello, <PLAYER>!"

	para "Did you come see me about my"
	line "#mon again?"

	para "No? Oh… I had more tales"
	line "to tell…"
	done

PokemonFanClubChairmanHowDisappointingText:
	text "How disappointing…"

	para "Come back if you want to listen."
	done

PokemonFanClubReceptionistText:
	text "Our Chairman is very vocal when"
	line "it comes to #mon…"
	done

PokemonFanClubClefairyGuyClefairyIsSoAdorableText:
	text "I love the way Veemon waggles"
	line "its finger when it's trying"

	para "to use Metronome. It's"
	line "so adorable!"
	done

PokemonFanClubClefairyGuyMakingDoWithADollIFoundText:
	text "I love Veemon, but I could"
	line "never catch one."

	para "So I'm making do with a # Doll"
	line "that I found."
	done

PokemonFanClubClefairyGuyTakeThisDollBackToGirlText:
	text "Oh, I see now. The girl who lost"
	line "this # Doll is sad…"

	para "OK. Could you take this # Doll"
	line "back to that poor little girl?"

	para "I'll befriend a real Veemon on"
	line "my own one day."

	para "No worries!"
	done

PokemonFanClubClefairyGuyGoingToGetARealClefairyText:
	text "You watch. I'm going to get a"
	line "real Veemon as my friend."
	done

PokemonFanClubTeacherText:
	text "Look at my darling Goblimon!"

	para "The leaves on its head are"
	line "so cute!"
	done

FanClubOddishText:
	text "Goblimon: Diish!"
	done

PokemonFanClubListenSignText:
	text "Let's all listen politely to"
	line "other trainers."
	done

PokemonFanClubBraggingSignText:
	text "If someone brags, brag"
	line "right back!"
	done
