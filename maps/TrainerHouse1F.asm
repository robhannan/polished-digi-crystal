TrainerHouse1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 11, VIRIDIAN_CITY, 3
	warp_event  5, 11, VIRIDIAN_CITY, 3
	warp_event  8,  2, TRAINER_HOUSE_B1F, 1

	def_coord_events

	def_bg_events
	bg_event  7,  0, BGEVENT_JUMPTEXT, TrainerHouseSign1Text
	bg_event  9,  0, BGEVENT_JUMPTEXT, TrainerHouseSign2Text
	bg_event  4,  6, BGEVENT_JUMPTEXT, TrainerHouseIllegibleText
	bg_event  8,  5, BGEVENT_READ, PokemonJournalKarenScript
	bg_event  9,  5, BGEVENT_READ, PokemonJournalKarenScript
	bg_event  8,  9, BGEVENT_READ, PokemonJournalKarenScript
	bg_event  9,  9, BGEVENT_READ, PokemonJournalKarenScript

	def_object_events
	object_event  1, 10, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, TrainerHouse1FReceptionistText, -1
	object_event  8, 10, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, TrainerHouse1FCooltrainerMText, -1
	object_event  6,  2, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, TrainerHouse1FCooltrainerFText, -1
	object_event  7,  7, SPRITE_SCHOOLBOY, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, TrainerHouse1FYoungsterText, -1
	object_event  2,  4, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, TrainerHouse1FGentlemanText, -1

PokemonJournalKarenScript:
	setflag ENGINE_READ_KAREN_JOURNAL
	jumpthistext

	text "#mon Journal"

	para "Special Feature: Elite Four"
	line "Karen!"

	para "Karen supposedly began training"
	line "Dark-type #mon"

	para "to help overcome their"
	line "sinister reputation."
	done

TrainerHouse1FReceptionistText:
	text "Welcome to Trainer House,"

	para "the newest and most happening"
	line "place in Viridian."

	para "We're open to trainers only."

	para "You can battle against the best"
	line "of the best right downstairs."
	done

TrainerHouse1FCooltrainerMText:
	text "Viridian is the town closest to"
	line "Indigo Plateau."

	para "It's known as the gateway to"
	line "Indigo Plateau!"

	para "They built this place because so"
	line "many trainers pass"

	para "through on their way up to the"
	line "#mon League."
	done

TrainerHouse1FCooltrainerFText:
	text "They hold practice battles"
	line "downstairs here."

	para "I would love to see how well a"
	line "trainer from Johto battles."
	done

TrainerHouse1FYoungsterText:
	text "I guess you can't become the"
	line "Champ unless you go all over"

	para "the place and battle all kinds"
	line "of people."

	para "The Champion from Pallet"
	line "traveled to all the cities"

	para "and towns in Kanto."
	done

TrainerHouse1FGentlemanText:
	text "Whew… I'm taking a rest from"
	line "#mon battles."
	done

TrainerHouseSign1Text:
	text "Practice battles are held in the"
	line "Training Hall downstairs."

	para "Skilled trainers are invited"
	line "to participate."
	done

TrainerHouseSign2Text:
	text "There are no rules or"
	line "regulations for practice matches."

	para "Just like in field battles,"
	line "anything goes!"
	done

TrainerHouseIllegibleText:
	text "…What's this?"
	line "A strategy memo?"

	para "This writing looks like"
	line "Armdilomon tracks…"

	para "It's completely illegible…"
	done
