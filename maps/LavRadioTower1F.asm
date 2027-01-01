LavRadioTower1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, LavRadioTower1FUpstairsScript

	def_warp_events
	warp_event  2,  7, LAVENDER_TOWN, 7
	warp_event  3,  7, LAVENDER_TOWN, 7
	warp_event 15,  0, LAV_RADIO_TOWER_2F, 255

	def_coord_events

	def_bg_events
	bg_event 11,  0, BGEVENT_JUMPTEXT, LavRadioTower1FDirectoryText
	bg_event  5,  0, BGEVENT_JUMPTEXT, LavRadioTower1FPokeFluteSignText

	def_object_events
	object_event  6,  6, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, LavRadioTower1FReceptionistText, -1
	object_event 15,  1, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, LavRadioTower1FOfficerText, -1
	object_event  1,  3, SPRITE_POKEMANIAC, SPRITEMOVEDATA_WANDER, 1, 1, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, LavRadioTower1FSuperNerd1Text, -1
	object_event  9,  1, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, LavRadioTower1FGentlemanScript, -1
	object_event 14,  6, SPRITE_POKEMANIAC, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, LavRadioTower1FSuperNerd2Script, -1

LavRadioTower1FUpstairsScript:
	checkevent EVENT_EXORCISED_LAV_RADIO_TOWER
	iftruefwd .Exorcised
	warpmod 1, HAUNTED_RADIO_TOWER_2F
	endcallback

.Exorcised:
	warpmod 1, LAV_RADIO_TOWER_2F
	endcallback

LavRadioTower1FGentlemanScript:
	faceplayer
	opentext
	checkflag ENGINE_EXPN_CARD
	iftrue_jumpopenedtext .GotExpnCardText
	checkevent EVENT_RESTORED_POWER_TO_KANTO
	iffalse_jumpopenedtext .OffTheAirText
	writetext .ReturnedMachinePartText
	promptbutton
	givespecialitem EXPN_CARD
	setflag ENGINE_EXPN_CARD
	jumpthisopenedtext

.GotExpnCardText:
	text "With that thing,"

	para "you can tune into the radio"
	line "programs here in Kanto."

	para "Gahahahaha!"
	done

.OffTheAirText:
	text "Oh, no, no, no!"

	para "We've been off the air"
	line "ever since"

	para "the Power Plant shut down."

	para "All my efforts to start this"
	line "station would be wasted"

	para "if I can't broadcast."

	para "I'll be ruined!"
	done

.ReturnedMachinePartText:
	text "Ah! So you're the <PLAYER>"

	para "who solved the Power Plant's"
	line "problem?"

	para "Thanks to you, I never lost"
	line "my job."

	para "I tell you, you're a real"
	line "lifesaver!"

	para "Please take this as my thanks."
	done

LavRadioTower1FSuperNerd2Script:
	checkflag ENGINE_EXPN_CARD
	iftrue_jumptextfaceplayer LavRadioTower1FSuperNerd2Text_GotExpnCard
	jumpthistextfaceplayer

	text "Hey there!"

	para "I am the super Music Director!"

	para "Huh? Your D-Terminal can't tune"
	line "into my music programs."

	para "How unfortunate!"

	para "If you get a Expn. Card"
	line "upgrade, you can tune in."

	para "You'd better get one!"
	done

LavRadioTower1FReceptionistText:
	text "Welcome!"

	para "Feel free to look around"
	line "anywhere on this floor."
	done

LavRadioTower1FOfficerText:
	text "Sorry, but you can only tour the"
	line "ground floor."

	para "Ever since Johto's Radio Tower"
	line "was taken over"

	para "by a criminal gang, we have had"
	line "to step up our security."
	done

LavRadioTower1FSuperNerd1Text:
	text "Many people are hard at work"
	line "here in the Radio Tower."

	para "They must be doing their best"
	line "to put on good shows."
	done

LavRadioTower1FSuperNerd2Text_GotExpnCard:
	text "Hey there!"

	para "I am the super Music Director!"

	para "I'm responsible for the"
	line "gorgeous melodies"

	para "that go out over the air."

	para "Don't be square. Grab your music"
	line "off the air!"
	done

LavRadioTower1FDirectoryText:
	text "1F Reception"
	line "2F Sales"

	para "3F Personnel"
	line "4F Production"

	para "5F Director's Office"
	done

LavRadioTower1FPokeFluteSignText:
	text "Perk Up #mon with Mellow"
	line "Sounds"

	para "of the # Flute on Channel 20"
	done

; TODO: use this text
LavRadioTower1FReferenceLibraryText:
	text "Wow! A full rack of #mon CDs"
	line "and videos."

	para "This must be the reference"
	line "library."
	done
