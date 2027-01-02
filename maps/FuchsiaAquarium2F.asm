FuchsiaAquarium2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, FuchsiaAquariumCheckIfWeekend

	def_warp_events
	warp_event 10,  2, FUCHSIA_AQUARIUM_1F, 3

	def_coord_events

	def_bg_events
	bg_event  1,  5, BGEVENT_READ, FuchsiaAquarium1FRemoraidSign
	bg_event  2,  5, BGEVENT_READ, FuchsiaAquarium1FMantineSign
	bg_event  6,  5, BGEVENT_READ, FuchsiaAquarium1FSquirtleOrSeelSign
	bg_event 15,  5, BGEVENT_READ, FuchsiaAquarium1FShellderOrKrabbySign
	bg_event 16,  5, BGEVENT_READ, FuchsiaAquarium1FStaryuSign
	bg_event 12,  2, BGEVENT_JUMPTEXT, FuchsiaAquarium2FPosterText

	def_object_events
	object_event  1,  4, SPRITE_AQUARIUM_MON, SPRITEMOVEDATA_ADMIN_MEOWTH, 0, REMORAID, -1, PAL_NPC_AQUA_BLUE, OBJECTTYPE_DONOTHING, NO_FORM, DoNothingScript, -1
	object_event  2,  4, SPRITE_AQUARIUM_MON, SPRITEMOVEDATA_AQUARIUM_TOP, 0, MANTINE, -1, PAL_NPC_AQUA_BLUE, OBJECTTYPE_DONOTHING, NO_FORM, DoNothingScript, -1
	object_event  6,  4, SPRITE_AQUARIUM_MON, SPRITEMOVEDATA_AQUARIUM_BOTTOM, 0, GARURUMON, -1, PAL_NPC_AQUA_BLUE, OBJECTTYPE_DONOTHING, NO_FORM, DoNothingScript, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	object_event  6,  4, SPRITE_AQUARIUM_MON, SPRITEMOVEDATA_ADMIN_MEOWTH, 0, GOBLIMON, -1, PAL_NPC_AQUA_BLUE, OBJECTTYPE_DONOTHING, NO_FORM, DoNothingScript, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2
	object_event 15,  4, SPRITE_AQUARIUM_MON, SPRITEMOVEDATA_AQUARIUM_BOTTOM, 0, HAGURUMON, -1, PAL_NPC_AQUA_PURPLE, OBJECTTYPE_DONOTHING, NO_FORM, DoNothingScript, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	object_event 15,  4, SPRITE_AQUARIUM_MON, SPRITEMOVEDATA_AQUARIUM_BOTTOM, 0, CRABMON, -1, PAL_NPC_AQUA_RED, OBJECTTYPE_DONOTHING, NO_FORM, DoNothingScript, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2
	object_event 16,  4, SPRITE_AQUARIUM_MON, SPRITEMOVEDATA_AQUARIUM_BOTTOM, 0, STARYU, -1, PAL_NPC_AQUA_BROWN, OBJECTTYPE_DONOTHING, NO_FORM, DoNothingScript, -1
	object_event 12,  8, SPRITE_POKEFAN_M, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, FuchsiaAquarium2FPokefanMScript, -1
	object_event 16, 7, SPRITE_POKEFAN_F, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_PURPLE, OBJECTTYPE_COMMAND, jumptextfaceplayer, FuchsiaAquarium2FPokefanFText, -1
	object_event  2,  7, SPRITE_LASS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_DARK_RED, OBJECTTYPE_SCRIPT, 0, FuchsiaAquarium2FLassScript, -1
	object_event  3,  7, SPRITE_BATTLE_GIRL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_AZURE, OBJECTTYPE_SCRIPT, 0, FuchsiaAquarium2FBattleGirlScript, -1

FuchsiaAquarium1FRemoraidSign:
	showtext .RemoraidText
	reanchormap
	pokepic REMORAID
	cry REMORAID
	waitbutton
	closepokepic
	setmonval REMORAID
	special SpecialSeenMon
	end

.RemoraidText:
	text "Name: Remoraid"

	para "Using its dorsal fin as a suction"
	line "pad, it clings"

	para "to a Mantine's underside to"
	line "scavenge for leftovers."
	done

FuchsiaAquarium1FMantineSign:
	showtext .MantineText
	reanchormap
	pokepic MANTINE
	cry MANTINE
	waitbutton
	closepokepic
	setmonval MANTINE
	special SpecialSeenMon
	end

.MantineText:
	text "Name: Mantine"

	para "It may fly out of the water and"
	line "over the waves"

	para "if it builds up enough speed."
	done

FuchsiaAquarium1FSquirtleOrSeelSign:
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	iftruefwd .weekend
	showtext .SquirtleText
	reanchormap
	pokepic GARURUMON
	cry GARURUMON
	waitbutton
	closepokepic
	setmonval GARURUMON
	special SpecialSeenMon
	end

.weekend:
	showtext .SeelText
	reanchormap
	pokepic GOBLIMON
	cry GOBLIMON
	waitbutton
	closepokepic
	setmonval GOBLIMON
	special SpecialSeenMon
	end

.SquirtleText:
	text "Name: Garurumon"

	para "Its shell pattern resembles an"
	line "old coin, so one region recently"

	para "made commemorative ¥100 coins"
	line "featuring Garurumon."
	done

.SeelText:
	text "Name: Goblimon"

	para "This #mon does not drink"
	line "water--it gets all its hydration"

	para "from the prey it eats."
	done

FuchsiaAquarium1FShellderOrKrabbySign:
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	iftruefwd .weekend
	showtext .ShellderText
	reanchormap
	pokepic HAGURUMON
	cry HAGURUMON
	waitbutton
	closepokepic
	setmonval HAGURUMON
	special SpecialSeenMon
	end

.weekend:
	showtext .KrabbyText
	reanchormap
	pokepic CRABMON
	cry CRABMON
	waitbutton
	closepokepic
	setmonval CRABMON
	special SpecialSeenMon
	end

.ShellderText:
	text "Name: Hagurumon"

	para "It changes shape drastically"
	line "when it bites an Otamamon"

	para "to Digivolve, but this is not"
	line "considered a unique Digivolution."
	done

.KrabbyText:
	text "Name: Crabmon"

	para "Fishers used to release"
	line "Crabmon they caught"

	para "with shells resembling an"
	line "angry samurai."

	para "This may have resulted in more"
	line "surviving Crabmon today"

	para "with shell patterns that look"
	line "like human faces."
	done

FuchsiaAquarium1FStaryuSign:
	showtext .StaryuText
	reanchormap
	pokepic STARYU
	cry STARYU
	waitbutton
	closepokepic
	setmonval STARYU
	special SpecialSeenMon
	end

.StaryuText:
	text "Name: Staryu"

	para "A popular science fiction show"
	line "for children features"

	para "superheroes using powers based"
	line "on Staryu's gem."
	done

FuchsiaAquarium2FPosterText:
	text "We rotate exhibits on weekends"

	para "to keep the #mon from"
	line "being bored."
	done

FuchsiaAquarium2FPokefanMScript:
	checkevent EVENT_GOT_EJECT_BUTTON_FROM_FUCHSIA_AQUARIUM
	iftrue_jumptextfaceplayer .Text2
	faceplayer
	opentext
	writetext .Text1
	promptbutton
	verbosegiveitem EJECT_BUTTON, iffalse_endtext
	setevent EVENT_GOT_EJECT_BUTTON_FROM_FUCHSIA_AQUARIUM
	jumpthisopenedtext

.Text2:
	text "One time I hit a Eater with"
	line "a rock,"

	para "and it fled as fast as if it had"
	line "been holding an Eject Button."

	para "Ah, the good old days…"
	done

.Text1:
	text "All these Pokemon behind glass,"

	para "but I can't throw anything"
	line "at them!"

	para "I miss tossing bait and rocks in"
	line "the Safari Game…"

	para "Right up until they'd call time on"
	line "the PA system and eject me."

	para "Shucks, you may as well"
	line "have this."
	done

FuchsiaAquarium2FPokefanFText:
	text "The Warden's sudden departure"
	line "was a blessing in disguise."

	para "Now we have this lovely"
	line "aquarium!"
	done

FuchsiaAquarium2FLassScript:
	turnobject LAST_TALKED, RIGHT
	showtext .Text1
	faceplayer
	showtext .Text2
	turnobject LAST_TALKED, UP
	end

.Text1:
	text "Remoraid clings to Mantine and"
	line "shares in its prosperity…"

	para "That's romantic, right?"
	done

.Text2:
	text "I memorized lots of Digivice"
	line "facts to interest my date!"
	done

FuchsiaAquarium2FBattleGirlScript:
	faceplayer
	showtext .Text
	turnobject LAST_TALKED, UP
	end

.Text:
	text "This girl has been nerding out"
	line "about water #mon"

	para "for the past hour…"

	para "You think for Valentine's Day"
	line "she'd like"

	para "fish instead of chocolate?"
	done
