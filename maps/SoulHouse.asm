SoulHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  9, LAVENDER_TOWN, 6
	warp_event  5,  9, LAVENDER_TOWN, 6
	warp_event  4,  2, SOUL_HOUSE_B1F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  9,  7, SPRITE_AGATHA, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, AgathaScript, -1
	object_event  4,  2, SPRITE_ELDER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, MrFujiScript, -1 ; TODO: EVENT_SOUL_HOUSE_MR_FUJI
	object_event  7,  3, SPRITE_POKEFAN_F, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, PAL_NPC_BLUE, OBJECTTYPE_COMMAND, jumptextfaceplayer, SoulHouseTeacherText, -1
	object_event  2,  7, SPRITE_CUTE_GIRL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_COMMAND, jumptextfaceplayer, SoulHouseLassText, -1
	object_event  1,  5, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_COMMAND, jumptextfaceplayer, SoulHouseGrannyText, -1

	object_const_def
	const SOULHOUSE_AGATHA

AgathaScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_AGATHA
	iftruefwd AgathaAfterScript
	writetext AgathaSeenText
	waitbutton
	closetext
	winlosstext AgathaBeatenText, 0
	setlasttalked SOULHOUSE_AGATHA
	loadtrainer AGATHA, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_AGATHA
	opentext
	writetext AgathaRewardText
	promptbutton
	verbosegivetmhm TM_SHADOW_CLAW
	setevent EVENT_GOT_TM65_SHADOW_CLAW_FROM_AGATHA
AgathaAfterScript:
	jumpthisopenedtext

	text "I expect great things from you,"
	line "if you will them."
	done

MrFujiScript:
	faceplayer
	opentext
	writetext MrFujiText
	waitbutton
	checkevent EVENT_GOT_SILPHSCOPE2_FROM_MR_FUJI
	iftrue_endtext
	writetext MrFujiGiveSilphScopeText
	waitbutton
	verbosegivekeyitem SILPHSCOPE2
	writetext MrFujiUseThisText
	waitbutton
	setevent EVENT_GOT_SILPHSCOPE2_FROM_MR_FUJI
	endtext

MrFujiText:
	text "Mr.Fuji: Welcome."

	para "Hmm… You appear to be raising"
	line "your #mon in a kind"

	para "and loving manner."

	para "#mon lovers come here"

	para "to pay their respects to"
	line "departed #mon."

	para "Please offer condolences for the"
	line "souls of the departed #mon."

	para "I'm sure that will make"
	line "them happy."
	done

MrFujiGiveSilphScopeText:
	text "Here, I have a gift for you."

	para "Please, take it."
	done

MrFujiUseThisText:
	text "You may use that to help ease"
	line "the souls"

	para "of any restless #mon."
	done

SoulHouseTeacherText:
	text "There are other graves of"
	line "#mon here, I think."

	para "There are many chambers that"
	line "only Mr.Fuji may enter."
	done

SoulHouseLassText:
	text "I came with my mom to visit"
	line "#mon graves…"
	done

SoulHouseGrannyText:
	text "The #mon that lived with me…"

	para "I loved them like my"
	line "grandchildren…"
	done

AgathaSeenText:
	text "Agatha: Hello, child."

	para "My name is Agatha."

	para "I fought for years as a member"
	line "of the Elite Four."

	para "…………"

	para "Have you come to mourn"
	line "a #mon?"

	para "It might not be here any longer."

	para "Mr.Fuji kept many of the graves"
	line "elsewhere after"

	para "the radio company took over."

	para "…………"

	para "He could have fought to"
	line "preserve the tower! But he"

	para "wouldn't get involved. Too"
	line "scared of abusing his influence."

	para "That old fool…"

	para "Power is meant to be used!"

	para "You clearly understand me."

	para "I'll show you what a powerful"
	line "trainer can do!"
	done

AgathaBeatenText:
	text "Oh, my!"
	done

AgathaRewardText:
	text "You're quite something, child."

	para "A strong trainer with a deep"
	line "connection to your #mon."

	para "Here, take this TM!"
	done
