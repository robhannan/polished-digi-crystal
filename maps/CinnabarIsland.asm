CinnabarIsland_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, CinnabarIslandFlyPoint

	def_warp_events
	warp_event 11, 15, CINNABAR_POKECENTER_1F, 1
	warp_event 18,  9, CINNABAR_VOLCANO_1F, 1
	warp_event  7,  7, POKEMON_MANSION_1F, 1

	def_coord_events

	def_bg_events
	bg_event  9, 15, BGEVENT_JUMPTEXT, CinnabarIslandGymSignText
	bg_event  9, 11, BGEVENT_JUMPTEXT, CinnabarIslandSignText
	bg_event 21, 11, BGEVENT_JUMPTEXT, CinnabarIslandVolcanoWarningSignText
	bg_event 11, 12, BGEVENT_ITEM + RARE_CANDY, EVENT_CINNABAR_ISLAND_HIDDEN_RARE_CANDY

	def_object_events
	object_event 20, 14, SPRITE_BLUE, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CinnabarIslandBlue, EVENT_BLUE_IN_CINNABAR
	itemball_event 22,  2, MAGMARIZER, 1, EVENT_CINNABAR_ISLAND_MAGMARIZER

	object_const_def
	const CINNABARISLAND_BLUE

CinnabarIslandFlyPoint:
	setflag ENGINE_FLYPOINT_CINNABAR
	endcallback

CinnabarIslandBlue:
	faceplayer
	opentext
	checkevent EVENT_LISTENED_TO_BLUE_INTRO
	iftruefwd .HeardIntro
	writetext CinnabarIslandBlueText
	waitbutton
	setevent EVENT_LISTENED_TO_BLUE_INTRO
.HeardIntro
	writetext CinnabarIslandBlueBattleText
	waitbutton
	readvar VAR_BADGES
	ifgreater 14, .Ready
	jumpthisopenedtext

	text "If you want to battle me,"

	para "show me how many Crests"
	line "you've got."

	para "Less than seven… You're not"
	line "ready to battle me."
	done

.Ready
	writetext CinnabarIslandBlueReadyText
	waitbutton
	closetext
	playsound SFX_WARP_TO
	applyonemovement CINNABARISLAND_BLUE, teleport_from
	disappear CINNABARISLAND_BLUE
	clearevent EVENT_VIRIDIAN_GYM_BLUE
	end

CinnabarIslandBlueText:
	text "Hey there!"

if !DEF(DEBUG)
	para "You're a trainer, right? I can"
	line "tell."

	para "I'm Tai. I lead the Viridian Gym."

	para "I came to see my friend Matt,"
	line "but his Gym is under all that"

	para "rock…"

	para "A volcano erupts, and just like"
	line "that, a whole town disappears."

	para "When I was a kid, I thought I"
	line "could beat anything if I just"

	para "charged in."

	para "I pushed Agumon too hard once."
	line "He turned into SkullGreymon,"

	para "and I got scared."

	para "That wasn't courage. That was"
	line "just me being reckless."

	para "…"

	para "Sorry! That got heavy. I'm not in"
	line "the mood for a battle right now."

	para "But, anyway, I'm still a trainer."
endc
	done

CinnabarIslandBlueBattleText:
	text "When I see a strong opponent, I"
	line "can't help wanting to battle!"
	done

CinnabarIslandBlueReadyText:
	text "If you want to battle me, come"
	line "to the Viridian Gym."

	para "Agumon and I will take you on"
	line "there!"
	done


CinnabarIslandGymSignText:
	text "There's a notice here…"

	para "“Cinnabar Gym has relocated to"
	line "Seafoam Islands.”"

	para "-- Matt"
	done

CinnabarIslandSignText:
	text "Cinnabar Island"

	para "The Fiery Town of"
	line "Burning Desire"
	done

CinnabarIslandVolcanoWarningSignText:
	text "CAUTION"

	para "Cinnabar Volcano is dormant,"
	line "but still active!"

	para "Do not enter the volcano"
	line "without a means of escape!"
	done
