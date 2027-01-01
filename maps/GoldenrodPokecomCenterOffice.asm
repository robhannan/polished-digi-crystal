GoldenrodPokecomCenterOffice_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  0,  8, GOLDENROD_POKECOM_CENTER_1F, 3
	warp_event  1,  8, GOLDENROD_POKECOM_CENTER_1F, 3

	def_coord_events

	def_bg_events
	bg_event  3,  2, BGEVENT_UP, RangiComputerScript
	bg_event  6,  2, BGEVENT_UP, LunaComputerScript
	bg_event  9,  2, BGEVENT_UP, FredrikComputerScript
	bg_event 12,  2, BGEVENT_UP, EmiComputerScript
	bg_event  6,  5, BGEVENT_UP, AizawaComputerScript
	bg_event  9,  5, BGEVENT_UP, VulcanComputerScript
	bg_event 12,  5, BGEVENT_UP, SourComputerScript

	def_object_events
	object_event  4,  4, SPRITE_SCIENTIST_F, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, PAL_NPC_RANGI, OBJECTTYPE_COMMAND, jumptextfaceplayer, AdminRangiText, -1
	object_event  7,  3, SPRITE_BATTLE_GIRL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_BROWN, OBJECTTYPE_COMMAND, jumptextfaceplayer, AdminLunaText, -1
	object_event 10,  3, SPRITE_COOL_DUDE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_COMMAND, jumptextfaceplayer, AdminFredrikText, -1
	object_event 13,  3, SPRITE_DAISY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_EMI, OBJECTTYPE_COMMAND, jumptextfaceplayer, AdminEmiText, -1
	object_event  7,  6, SPRITE_PHARMACIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_COMMAND, jumptextfaceplayer, AdminAizawaText, -1
	object_event 10,  6, SPRITE_PI, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_AZURE, OBJECTTYPE_COMMAND, jumptextfaceplayer, AdminVulcanText, -1
	object_event 13,  6, SPRITE_FAT_GUY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_PURPLE, OBJECTTYPE_COMMAND, jumptextfaceplayer, AdminSourText, -1
	object_event  4,  1, SPRITE_MON_ICON, SPRITEMOVEDATA_ADMIN_MEOWTH, 0, GABUMON, -1, PAL_MON_TAN_BROWN, OBJECTTYPE_SCRIPT, NO_FORM, AdminEldredScript, -1

AdminRangiText:
	text "Rangi: I hope you're enjoying"
	line "your journey through this game!"

	para "We had trouble fitting all the"
	line "data in for it."

	para "There was barely even enough"
	line "room for my sprite!"
	done

RangiComputerScript:
	jumpthistext

	text "“Optimizing…” is blinking on"
	line "the screen."

	para "It seems to be taking a while."
	done

AdminLunaText:
	text "Luna: When you Wonder Traded"
	line "with someone in another region"

	para "for the first time, weren't"
	line "you impressed?"

	para "I built the original system right"
	line "here in Goldenrod!"
	done

LunaComputerScript:
	jumpthistext

	text "A screen full of dense notes,"
	line "maps of unfamiliar places,"

	para "and a picture of Johto covered"
	line "in snow."
	done

AdminFredrikText:
	text "Fredrik: Bill's PC Storage System"
	line "is open-source, so I was able"

	para "to completely rewrite and"
	line "upgrade his database!"
	done

FredrikComputerScript:
	jumpthistext

	text "A dozen windows are open"
	line "at once,"

	para "each related to its own feature."
	done

AdminEmiText:
	text "Emi: Have you seen the Summary"
	line "of your #mon?"

	para "I'm visiting from the Beria"
	line "region"

	para "to bring UI like that to Johto!"

	para "Come say hello if you're ever in"
	line "Amethyst Town!"
	done

EmiComputerScript:
	jumpthistext

	text "Lots of code is covered up by a"
	line "game of Solitaire."
	done

AdminAizawaText:
	text "Aizawa: Dialog, map designs,"
	line "character sprites, trainer"
	cont "parties…"

	para "Game Freak over in Kanto"
	line "is lucky"

	para "to have a whole company"
	line "for this!"
	done

AizawaComputerScript:
	jumpthistext

	text "A program called Polished Map++"
	line "is displaying"

	para "a half-drawn tropical island."
	done

AdminVulcanText:
	text "Vulcan: How's the weather?"

	para "That's no small talk… I actually"
	line "implemented it!"

	para "We thought it couldn't be done…"

	para "I proved myself wrong!"
	done

VulcanComputerScript:
	jumpthistext

	text "A weather map is displayed on"
	line "the screen."

	para "It's showing rain in Johto."
	done

AdminSourText:
	text "Sour: How do you like the move"
	line "animations in battles?"

	para "I really like to make every move"
	line "a joy to use!"
	done

SourComputerScript:
	jumpthistext

	text "There's a goofy image of an"
	line "egg-shaped man with a"
	cont "moustache."
	done

AdminEldredScript:
	opentext
	writetext AdminMeowthText
	cry GABUMON
	promptbutton
	jumpthisopenedtext

	text "A mischievous Gabumon is"
	line "pawing at the keyboard."
	done

AdminMeowthText:
	text "Eldred: Miaou!"
	done
