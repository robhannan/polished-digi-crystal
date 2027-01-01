VermilionHouseFishingSpeechHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, VERMILION_CITY, 1
	warp_event  3,  7, VERMILION_CITY, 1

	def_coord_events

	def_bg_events
	bg_event  5,  0, BGEVENT_JUMPTEXT, FishingGurusHousePhotoText

	def_object_events
	object_event  2,  4, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, FishingGuruText, -1

FishingGuruText:
	text "I am the Fishing Guru,"

	para "the middle child of the three"
	line "Fishing Bros."

	para "Have you met my friend the"
	line "Fishing Dude at Lake of Rage?"

	para "He dreams about seeing the"
	line "world's greatest Swimmon."

	para "If you don't mind,"

	para "could you show him any Swimmon"
	line "you catch?"

	para "Who knows, you may catch the"
	line "Swimmon of his dreams."
	done

FishingGurusHousePhotoText:
	text "It's a photo of people fishing…"

	para "They're having a great time…"
	done
