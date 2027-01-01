PewterMuseumOfScience2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7,  7, PEWTER_MUSEUM_OF_SCIENCE_1F, 5

	def_coord_events

	def_bg_events
	bg_event  3,  6, BGEVENT_READ, Museum2FMoonStoneSignpostScript
	bg_event 11,  2, BGEVENT_JUMPTEXT, Museum2FSpaceShuttleSignpostText
	bg_event  0,  1, BGEVENT_READ, PokemonJournalStevenScript
	bg_event  1,  1, BGEVENT_READ, PokemonJournalStevenScript
	bg_event  4,  1, BGEVENT_READ, PokemonJournalStevenScript
	bg_event  5,  1, BGEVENT_READ, PokemonJournalStevenScript

	def_object_events
	object_event  7,  5, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_GRAY, OBJECTTYPE_COMMAND, jumptextfaceplayer, Museum2FScientistText, -1
	object_event  1,  7, SPRITE_CHILD, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, Museum2FChildText, -1
	object_event  2,  7, SPRITE_POKEFAN_F, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, Museum2FTeacherText, -1
	object_event  2,  1, SPRITE_CUTE_GIRL, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, Museum2FLassText, -1
	object_event 12,  5, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Museum2FPokefanMScript, -1

Museum2FPokefanMScript:
	faceplayer
	opentext
	checkevent EVENT_LISTENED_TO_SEISMIC_TOSS_INTRO
	iftruefwd Museum2FTutorSeismicTossScript
	checkunits
	iftruefwd .metric
	writetext Museum2FPokefanMImperialText
	sjumpfwd .ok
.metric
	writetext Museum2FPokefanMMetricText
.ok
	waitbutton
	setevent EVENT_LISTENED_TO_SEISMIC_TOSS_INTRO
Museum2FTutorSeismicTossScript:
	writetext Text_Museum2FTutorSeismicToss
	waitbutton
	checkitem SILVER_LEAF
	iffalsefwd .NoSilverLeaf
	writetext Text_Museum2FTutorQuestion
	yesorno
	iffalsefwd .TutorRefused
	setval SEISMIC_TOSS
	writetext ClearText
	special Special_MoveTutor
	ifequalfwd $0, .TeachMove
.TutorRefused
	jumpthisopenedtext

	text "If you say so."
	done

.NoSilverLeaf
	jumpthisopenedtext

	text "You don't have a Silver Leaf!"
	done

.TeachMove
	takeitem SILVER_LEAF
	jumpthisopenedtext

	text "Now your #mon knows how to"
	line "use Seismic Toss!"
	done

Museum2FMoonStoneSignpostScript:
	reanchormap
	trainerpic METEORITE
	waitbutton
	closepokepic
	jumpthistext

	text "Meteorite that fell on Mt.Moon."
	done

Museum2FScientistText:
	text "Meteorites struck Mt.Moon near"
	line "Pewter City."

	para "We have one on display."

	para "It seems to emit strange"
	line "energy…"
	done


Museum2FLassText:
	text "#mon revived from fossils are"
	line "all part Rock-type."

	para "Were they always that way,"

	para "or is it a result of the"
	line "fossilization process?"
	done

Museum2FPokefanMImperialText:
	text "This space shuttle used to fly"
	line "160 miles above the earth,"

	para "defying gravity!"

	para "You know what else can"
	line "defy gravity?"

	para "Seismic Toss, of course!"
	done

Museum2FChildText:
	text "Stuff and rocks and rocks and"
	line "stuff. Can we go already?"
	done

Museum2FTeacherText:
	text "Sigh… My son isn't enjoying the"
	line "museum as much"

	para "as I hoped he would."

	para "Kids, huh?"
	done

Museum2FPokefanMMetricText:
	text "This space shuttle used to fly"
	line "250 kilometers above the earth,"

	para "defying gravity!"

	para "You know what else can"
	line "defy gravity?"

	para "Seismic Toss, of course!"
	done

Text_Museum2FTutorSeismicToss:
	text "I can teach your #mon to use"
	line "Seismic Toss"

	para "for one Silver Leaf."
	done


Text_Museum2FTutorQuestion:
	text "Should I teach your #mon"
	line "Seismic Toss?"
	done




Museum2FSpaceShuttleSignpostText:
	text "Space Shuttle"
	done

PokemonJournalStevenScript:
	setflag ENGINE_READ_STEVEN_JOURNAL
	jumpthistext

	text "#mon Journal"

	para "Special Feature: Rock Hound"
	line "Steven!"

	para "Steven Stone is said to assist"
	line "Devon Corp,"

	para "which is run by his father"
	line "Joseph Stone,"

	para "by hunting down rare minerals"
	line "and even fossils."
	done
