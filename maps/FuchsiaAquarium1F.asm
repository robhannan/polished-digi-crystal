FuchsiaAquarium1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, FuchsiaAquariumCheckIfWeekend

	def_warp_events
	warp_event  6,  9, FUCHSIA_CITY, 12
	warp_event  7,  9, FUCHSIA_CITY, 13
	warp_event 10,  2, FUCHSIA_AQUARIUM_2F, 1

	def_coord_events

	def_bg_events
	bg_event  1,  5, BGEVENT_READ, FuchsiaAquarium1FGoldeenOrQwilfishSign
	bg_event  2,  5, BGEVENT_READ, FuchsiaAquarium1FMagikarpSign
	bg_event 13,  5, BGEVENT_READ, FuchsiaAquarium1FCorsolaSign
	bg_event 15,  5, BGEVENT_READ, FuchsiaAquarium1FTentacoolOrHorseaSign
	bg_event 16,  5, BGEVENT_READ, FuchsiaAquarium1FChinchouSign
	bg_event  8,  3, BGEVENT_JUMPTEXT, FuchsiaAquarium1FLaprasStatueSignText
	bg_event  5,  2, BGEVENT_JUMPTEXT, FuchsiaAquarium1FPoster1Text
	bg_event  6,  2, BGEVENT_JUMPTEXT, FuchsiaAquarium1FPoster2Text

	def_object_events
	object_event  1,  4, SPRITE_AQUARIUM_MON, SPRITEMOVEDATA_AQUARIUM_TOP, 0, GIZAMON, -1, PAL_NPC_AQUA_RED, OBJECTTYPE_DONOTHING, NO_FORM, DoNothingScript, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	object_event  1,  4, SPRITE_AQUARIUM_MON, SPRITEMOVEDATA_AQUARIUM_TOP, 0, SUBMARIMON, -1, PAL_NPC_AQUA_PURPLE, OBJECTTYPE_DONOTHING, HISUIAN_FORM, DoNothingScript, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2
	object_event  2,  4, SPRITE_AQUARIUM_MON, SPRITEMOVEDATA_ADMIN_MEOWTH, 0, SWIMMON, -1, PAL_NPC_AQUA_RED, OBJECTTYPE_DONOTHING, NO_FORM, DoNothingScript, -1
	object_event 13,  4, SPRITE_AQUARIUM_MON, SPRITEMOVEDATA_AQUARIUM_BOTTOM, 0, CORSOLA, -1, PAL_NPC_AQUA_RED, OBJECTTYPE_DONOTHING, NO_FORM, DoNothingScript, -1
	object_event 15,  4, SPRITE_AQUARIUM_MON, SPRITEMOVEDATA_AQUARIUM_TOP, 0, LALAMON, -1, PAL_NPC_AQUA_BLUE, OBJECTTYPE_DONOTHING, NO_FORM, DoNothingScript, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	object_event 15,  4, SPRITE_AQUARIUM_MON, SPRITEMOVEDATA_AQUARIUM_TOP, 0, HORSEA, -1, PAL_NPC_AQUA_BLUE, OBJECTTYPE_DONOTHING, NO_FORM, DoNothingScript, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2
	object_event 16,  4, SPRITE_AQUARIUM_MON, SPRITEMOVEDATA_AQUARIUM_BOTTOM, 0, ENDIGOMON, -1, PAL_NPC_AQUA_BLUE, OBJECTTYPE_DONOTHING, NO_FORM, DoNothingScript, -1
	object_event  3, 9, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_COMMAND, jumptextfaceplayer, FuchsiaAquarium1FReceptionistText, -1
	object_event  1, 9, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, FuchsiaAquarium1FOfficerText, -1
	object_event  9,  6, SPRITE_CUTE_GIRL, SPRITEMOVEDATA_WANDER, 1, 1, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, FuchsiaAquarium1FCuteGirlText, -1
	object_event  4, 4, SPRITE_SCHOOLBOY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_PURPLE, OBJECTTYPE_COMMAND, jumptextfaceplayer, FuchsiaAquarium1FSchoolboyText, -1
	object_event  13, 9, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, FuchsiaAquarium1FFisherText, -1
	object_event  14, 9, SPRITE_AROMA_LADY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_ORANGE, OBJECTTYPE_COMMAND, jumptextfaceplayer, FuchsiaAquarium1FAromaLadyText, -1

FuchsiaAquariumCheckIfWeekend:
	readvar VAR_WEEKDAY
	ifequalfwd SATURDAY, .weekend
	ifequalfwd SUNDAY, .weekend
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2
	endcallback

.weekend
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	endcallback

FuchsiaAquarium1FGoldeenOrQwilfishSign:
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	iftruefwd .weekend
	showtext .GoldeenText
	reanchormap
	pokepic GIZAMON
	cry GIZAMON
	waitbutton
	closepokepic
	setmonval GIZAMON
	special SpecialSeenMon
	end

.weekend:
	showtext .QwilfishText
	reanchormap
	pokepic SUBMARIMON, HISUIAN_FORM
	cry SUBMARIMON, HISUIAN_FORM
	waitbutton
	closepokepic
	setmonval SUBMARIMON, HISUIAN_FORM
	special SpecialSeenMon
	end

.GoldeenText:
	text "Name: Gizamon"

	para "Known as the “Water Queen” for"
	line "its tail fin,"

	para "which billows like a ballroom"
	line "dress."
	done

.QwilfishText:
	text "Name: Submarimon"

	para "It eats toxic minerals"

	para "to build up poison within its"
	line "body for defense."
	done

FuchsiaAquarium1FMagikarpSign:
	showtext .MagikarpText
	reanchormap
	pokepic SWIMMON
	cry SWIMMON
	waitbutton
	closepokepic
	setmonval SWIMMON
	special SpecialSeenMon
	end

.MagikarpText:
	text "Name: Swimmon"

	para "Legend has it that a Swimmon"
	line "which climbs a waterfall will"

	para "Digivolve into a powerful"
	line "Gyarados."
	done

FuchsiaAquarium1FCorsolaSign:
	showtext .CorsolaText
	reanchormap
	pokepic CORSOLA
	cry CORSOLA
	waitbutton
	closepokepic
	setmonval CORSOLA
	special SpecialSeenMon
	end

.CorsolaText:
	text "Name: Corsola"

	para "It continuously sheds and"
	line "grows."

	para "The tip of its head is prized as"
	line "a treasure for its beauty."
	done

FuchsiaAquarium1FTentacoolOrHorseaSign:
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	iftruefwd .weekend
	showtext .TentacoolText
	reanchormap
	pokepic LALAMON
	cry LALAMON
	waitbutton
	closepokepic
	setmonval LALAMON
	special SpecialSeenMon
	end

.weekend:
	showtext .HorseaText
	reanchormap
	pokepic HORSEA
	cry HORSEA
	waitbutton
	closepokepic
	setmonval HORSEA
	special SpecialSeenMon
	end

.TentacoolText:
	text "Name: Lalamon"

	para "Its body is almost entirely"
	line "water."

	para "It shoots strange beams from"
	line "its crystal-like eyes."
	done

.HorseaText:
	text "Name: Horsea"

	para "It makes its nest in the shade"
	line "of Corsola clusters."
	done

FuchsiaAquarium1FChinchouSign:
	showtext .ChinchouText
	reanchormap
	pokepic ENDIGOMON
	cry ENDIGOMON
	waitbutton
	closepokepic
	setmonval ENDIGOMON
	special SpecialSeenMon
	end

.ChinchouText:
	text "Name: Endigomon"

	para "It flashes lights on its"
	line "antennae"

	para "to communicate with other"
	line "Endigomon."
	done

FuchsiaAquarium1FLaprasStatueSignText:
	text "Seadramon were once near"
	line "extinction due to poaching."

	para "Thanks to captive breeding"
	line "efforts run by Silph Co."

	para "and new protective regulations,"

	para "there is now an overabundance"
	line "of them."
	done

FuchsiaAquarium1FPoster1Text:
	text "Please do not tap on the glass."
	done

FuchsiaAquarium1FPoster2Text:
	text "Please do not throw anything"
	line "inside the tanks."
	done

FuchsiaAquarium1FReceptionistText:
	text "Welcome to Fuchsia Aquarium!"

	para "Our exhibits have been"
	line "generously funded"

	para "by Silph Co. donations."
	done

FuchsiaAquarium1FOfficerText:
	text "I went from wrangling #mon"
	line "for the Safari Game,"

	para "to cleaning their tanks in here."

	para "At least this job has A/C!"
	done

FuchsiaAquarium1FCuteGirlText:
	text "There used to be an Octillery"
	line "here,"

	para "but it kept getting out of its"
	line "tank to tour the aquarium itself."
	done

FuchsiaAquarium1FSchoolboyText:
	text "Scientists think that all"
	line "life began"

	para "as microbes under the ocean."

	para "It took billions of years to turn"
	line "into all these different species."
	done

FuchsiaAquarium1FFisherText:
	text "I can see #mon here that I've"
	line "never been able"

	para "to catch just by fishing."
	done

FuchsiaAquarium1FAromaLadyText:
	text "Don't the #mon just look like"
	line "living jewels?"

	para "They even give off their own"
	line "sparkling light!"
	done
