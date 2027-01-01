Route8_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 10, ROUTE_8_SAFFRON_GATE, 3
	warp_event  4, 11, ROUTE_8_SAFFRON_GATE, 4

	def_coord_events

	def_bg_events
	bg_event  8,  8, BGEVENT_JUMPTEXT, Route8UndergroundPathSignText
	bg_event 10,  7, BGEVENT_JUMPTEXT, Route7LockedDoorText

	def_object_events
	object_event 12, 10, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 5, TrainerBikerDwayne, EVENT_ROUTE_8_KANTO_POKEMON_FEDERATION
	object_event 12, 11, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 5, TrainerBikerHarris, EVENT_ROUTE_8_KANTO_POKEMON_FEDERATION
	object_event 12, 12, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_DARK_BLUE, OBJECTTYPE_TRAINER, 5, TrainerBikerZeke, EVENT_ROUTE_8_KANTO_POKEMON_FEDERATION
	object_event 19,  9, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSupernerdSam, -1
	object_event 34,  9, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSupernerdTom, -1
	object_event 43, 14, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerGentlemanMilton, -1
	object_event 23,  4, SPRITE_COOL_DUDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerCoupleMoeandlulu1, -1
	object_event 24,  4, SPRITE_CUTE_GIRL, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerCoupleMoeandlulu2, -1
	object_event 31,  4, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerLassMeadow, -1
	cuttree_event 23, 14, EVENT_ROUTE_8_CUT_TREE_1
	cuttree_event 34, 12, EVENT_ROUTE_8_CUT_TREE_2
	fruittree_event 45,  7, FRUITTREE_ROUTE_8, SALAC_BERRY, PAL_NPC_GREEN
	object_event  8,  9, SPRITE_BIKER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route8BikerDwayneProtestText, EVENT_ROUTE_8_PROTESTORS
	object_event  9, 10, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route8BikerHarrisProtestText, EVENT_ROUTE_8_PROTESTORS
	object_event  8, 11, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_DARK_BLUE, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route8BikerZekeProtestText, EVENT_ROUTE_8_PROTESTORS

TrainerBikerDwayne:
	trainer BIKER, DWAYNE, EVENT_BEAT_BIKER_DWAYNE, BikerDwayneSeenText, BikerDwayneBeatenText, 0, .Script, TRAINERPAL_BIKER_DWAYNE

.Script:
	endifjustbattled
	jumpthistextfaceplayer

	text "The Kanto #mon Federation"
	line "will never fall!"
	done

TrainerBikerHarris:
	trainer BIKER, HARRIS, EVENT_BEAT_BIKER_HARRIS, BikerHarrisSeenText, BikerHarrisBeatenText, 0, .Script, TRAINERPAL_BIKER_HARRIS

.Script:
	endifjustbattled
	jumpthistextfaceplayer

	text "Wiped out by some punk"
	line "from Johto…"
	done

TrainerBikerZeke:
	trainer BIKER, ZEKE, EVENT_BEAT_BIKER_ZEKE, BikerZekeSeenText, BikerZekeBeatenText, 0, .Script, TRAINERPAL_BIKER_ZEKE

.Script:
	endifjustbattled
	jumpthistextfaceplayer

	text "We'll try not to disturb anyone"
	line "from now on…"
	done

GenericTrainerSupernerdSam:
	generictrainer SUPER_NERD, SAM, EVENT_BEAT_SUPER_NERD_SAM, SupernerdSamSeenText, SupernerdSamBeatenText

	text "The power of magnets"
	line "is awesome!"
	done

GenericTrainerSupernerdTom:
	generictrainer SUPER_NERD, TOM, EVENT_BEAT_SUPER_NERD_TOM, SupernerdTomSeenText, SupernerdTomBeatenText

	text "Gym Badges are proof of your"
	line "skill at battles."
	done

GenericTrainerGentlemanMilton:
	generictrainer GENTLEMAN, MILTON, EVENT_BEAT_GENTLEMAN_MILTON, GentlemanMiltonSeenText, GentlemanMiltonBeatenText

	text "Stopping in the road for a"
	line "battle isn't rude."

	para "No matter what, I am a"
	line "gentleman first!"
	done

GenericTrainerCoupleMoeandlulu1:
	generictrainer COUPLE, MOEANDLULU1, EVENT_BEAT_COUPLE_MOE_AND_LULU, CoupleMoeandlulu1SeenText, CoupleMoeandlulu1BeatenText

	text "Moe: In short, you're just"
	line "too strong…"
	done

GenericTrainerCoupleMoeandlulu2:
	generictrainer COUPLE, MOEANDLULU2, EVENT_BEAT_COUPLE_MOE_AND_LULU, CoupleMoeandlulu2SeenText, CoupleMoeandlulu2BeatenText

	text "Lulu: It's not that Moe's weak,"
	line "it's that you're too strong!"
	done

GenericTrainerLassMeadow:
	generictrainer LASS, MEADOW, EVENT_BEAT_LASS_MEADOW, LassMeadowSeenText, LassMeadowBeatenText

	text "Oh well,"

	para "I'm more worried about having"
	line "fun than being competitive."
	done

Route8BikerDwayneProtestText:
	text "We're the Kanto #mon"
	line "Federation trainer group."

	para "We're holding a protest!"
	done

Route8BikerZekeProtestText:
	text "We're the Kanto #mon"
	line "Federation!"

	para "The cops can't stop us from"
	line "using the Underground Path!"
	done

BikerDwayneSeenText:
	text "We're the Kanto #mon"
	line "Federation trainer group."

	para "We'll drive you under our"
	line "wheels!"
	done

BikerDwayneBeatenText:
	text "S-sorry!"
	done

Route8BikerHarrisProtestText:
BikerHarrisSeenText:
	text "The cops shut down our"
	line "Underground Path!"

	para "That really fries me!"
	done

BikerHarrisBeatenText:
	text "F-forgive me!"
	done

BikerZekeSeenText:
	text "We're the Kanto #mon"
	line "Federation!"
	cont "Right on!"
	done

BikerZekeBeatenText:
	text "Yikes! Sorry!"
	done

SupernerdSamSeenText:
	text "How does the Magnet Train"
	line "work?"
	done

SupernerdSamBeatenText:
	text "I just want to see the"
	line "Magnet Train…"
	done

SupernerdTomSeenText:
	text "Hm… You've got many Gym"
	line "Badges."
	done

SupernerdTomBeatenText:
	text "Just as I thought… You're"
	line "tough!"
	done

GentlemanMiltonSeenText:
	text "Would you care to join me in a"
	line "quick contest?"
	done

GentlemanMiltonBeatenText:
	text "You were very skillful."
	done

CoupleMoeandlulu1SeenText:
	text "Moe: Do I look weak? Don't make"
	line "me laugh!"

	para "When I'm with Lulu, I've got a"
	line "hundred times the courage!"
	done

CoupleMoeandlulu1BeatenText:
	text "Moe: Uwaaaahhh…"
	done

CoupleMoeandlulu2SeenText:
	text "Lulu: Moe and I make a"
	line "great pair!"

	para "You should prepare yourself!"
	done

CoupleMoeandlulu2BeatenText:
	text "Lulu: Eeek!"
	done

LassMeadowSeenText:
	text "I like skirts! They're cute and"
	line "comfy to wear!"
	done

LassMeadowBeatenText:
	text "Oh my!"
	done

Route8UndergroundPathSignText:
	text "The flyer's torn."

	para "It's impossible to read…"
	done
