AzaleaMart_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, AZALEA_TOWN, 3
	warp_event  3,  7, AZALEA_TOWN, 3

	def_coord_events

	def_bg_events

	def_object_events
	mart_clerk_event  1,  3, MARTTYPE_STANDARD, MART_AZALEA
	object_event  2,  5, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, AzaleaMartCooltrainermText, -1
	object_event  7,  2, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, AzaleaMartBugCatcherText, -1
	object_event  8,  6, SPRITE_LADY, SPRITEMOVEDATA_STANDING_UP, 0, 0, (1 << MORN) | (1 << DAY), PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, AzaleaMartLadyText, -1
	object_event  8,  6, SPRITE_ROCKER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, (1 << EVE) | (1 << NITE), PAL_NPC_PURPLE, OBJECTTYPE_COMMAND, jumptextfaceplayer, AzaleaMartRockerText, -1

AzaleaMartCooltrainermText:
	text "There's no Great Ball here. #"
	line "Balls will have to do."

	para "I wish Kurt would make me some"
	line "of his custom Balls."
	done

AzaleaMartBugCatcherText:
	text "A Great Ball is better for"
	line "catching #mon than a"
	cont "# Ball."

	para "But Kurt's might be better"
	line "sometimes."
	done

AzaleaMartLadyText:
	text "I can buy many items at home in"
	line "Goldenrod City, but for boosting"

	para "Fire-type moves, nothing beats"
	line "Azalea's Charcoal!"
	done

AzaleaMartRockerText:
	text "The prototype versions of Kurt's"
	line "balls had some problems."

	para "Love Balls used to catch"
	line "same-gender #mon,"

	para "and Fast Balls only worked for"
	line "three different #mon species."

	para "Thank goodness those problems"
	line "were fixed!"
	done
