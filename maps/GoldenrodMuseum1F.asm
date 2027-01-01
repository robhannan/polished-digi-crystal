GoldenrodMuseum1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  6,  7, GOLDENROD_CITY, 18
	warp_event  7,  7, GOLDENROD_CITY, 25
	warp_event 13,  7, GOLDENROD_MUSEUM_2F, 1

	def_coord_events

	def_bg_events
	bg_event  4,  1, BGEVENT_READ, GoldenrodMuseum1FLodestoneSignpostScript
	bg_event  8,  1, BGEVENT_JUMPTEXT, GoldenrodMuseum1FRadioDishText
	bg_event  9,  1, BGEVENT_JUMPTEXT, GoldenrodMuseum1FRadioDishText
	bg_event 12,  1, BGEVENT_JUMPTEXT, GoldenrodMuseum1FHarborText
	bg_event 13,  1, BGEVENT_JUMPTEXT, GoldenrodMuseum1FHarborText
	bg_event  1,  4, BGEVENT_JUMPTEXT, GoldenrodMuseum1FDrillText
	bg_event  2,  4, BGEVENT_JUMPTEXT, GoldenrodMuseum1FDrillText

	def_object_events
	object_event  1,  2, SPRITE_SLOWPOKETAIL, SPRITEMOVEDATA_MUSEUM_DRILL_DOWN, 0, 0, -1, PAL_NPC_DRILL, OBJECTTYPE_COMMAND, end, NULL, -1
	object_event  2,  2, SPRITE_SLOWPOKETAIL, SPRITEMOVEDATA_MUSEUM_DRILL_UP, 0, 0, -1, PAL_NPC_DRILL, OBJECTTYPE_COMMAND, end, NULL, -1
	object_event  7,  4, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, GoldenrodMuseumReceptionistText, -1
	object_event 13,  6, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_COMMAND, jumptextfaceplayer, GoldenrodMuseumOfficerText, -1
	object_event  1,  5, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, GoldenrodMuseum1FHikerText, -1
	object_event 12,  3, SPRITE_PEARL, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_PEARL, OBJECTTYPE_COMMAND, jumptext, GoldenrodMuseum1FBigPearlText, -1
	object_event 13,  3, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, GoldenrodMuseum1FRocketScoutScript, EVENT_GOLDENROD_CITY_ROCKET_SCOUT


GoldenrodMuseum1FLodestoneSignpostScript:
	reanchormap
	trainerpic METEORITE
	waitbutton
	closepokepic
	jumpthistext

	text "Lodestone from the construction"
	line "of Magnet Tunnel."
	done

GoldenrodMuseum1FRocketScoutScript:
	opentext
	writetext GoldenrodMuseum1FRocketScoutText1
	promptbutton
	faceplayer
	writetext GoldenrodMuseum1FRocketScoutText2
	waitbutton
	closetext
	turnobject LAST_TALKED, LEFT
	end

GoldenrodMuseumReceptionistText:
	text "Welcome to the Goldenrod"
	line "City Museum."

	para "In celebration of our grand"
	line "opening,"

	para "admission is free of charge."

	para "Please, feel free to look"
	line "around,"

	para "and we hope you enjoy"
	line "your visit."
	done

GoldenrodMuseumOfficerText:
	text "I'm keeping my eye on you kid!"

	para "Hahaha! I'm just messing"
	line "with ya!"

	para "I'm keeping an eye on everyone…"
	done


GoldenrodMuseum1FDrillText:
	text "It's a large drill used to tunnel"
	line "through super dense rock."
	done

GoldenrodMuseum1FHikerText:
	text "I heard they had to use"
	line "equipment like this drill"

	para "to excavate the tunnel for the"
	line "Magnet Train."
	done

GoldenrodMuseum1FRadioDishText:
	text "A metallic dish used for"
	line "transmitting radio waves."
	done

GoldenrodMuseum1FHarborText:
	text "An aquarium filled with Swimmon!"
	done

GoldenrodMuseum1FBigPearlText:
	text "It's a huge pearl fished up from"
	line "Goldenrod Harbor."
	done

GoldenrodMuseum1FRocketScoutText1:
	text "Hmm… This would fetch quite a"
	line "heavy price."

	para "Now… how do I get it out of"
	line "here without getting caught?"
	done

GoldenrodMuseum1FRocketScoutText2:
	text "Don't you know it's rude to"
	line "stare? Beat it kid!"
	done
