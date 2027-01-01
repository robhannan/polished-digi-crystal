CeladonMansion1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  6,  9, CELADON_CITY, 2
	warp_event  7,  9, CELADON_CITY, 2
	warp_event  3,  0, CELADON_CITY, 3
	warp_event  0,  0, CELADON_MANSION_2F, 1
	warp_event  7,  0, CELADON_MANSION_2F, 4

	def_coord_events

	def_bg_events
	bg_event  5,  8, BGEVENT_UP, CeladonMansionManagersSuiteSign
	bg_event  0,  3, BGEVENT_JUMPSTD, picturebookshelf
	bg_event  2,  3, BGEVENT_JUMPSTD, picturebookshelf

	def_object_events
	object_event  1,  5, SPRITE_GRANNY, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CeladonMansionManagerScript, -1
	pokemon_event  2,  6, GABUMON, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_TAN_BROWN, CeladonMansion1FMeowthText, -1
	pokemon_event  3,  4, VEEMON, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_TAN_PINK, CeladonMansion1FClefairyText, -1
	pokemon_event  4,  4, VEEMON, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_WHITE_AZURE, CeladonMansion1FNidoranFText, -1

CeladonMansionManagersSuiteSign:
	jumpthistext

	text "Celadon Condo Manager's Suite"
	done

CeladonMansionManagerScript:
	checkitem MINT_LEAF
	iffalse_jumptextfaceplayer .NoMintLeafText
	faceplayer
	opentext
	writetext .QuestionText
	yesorno
	iffalse_jumpopenedtext .RefusedText
	writetext .AcceptedText
	promptbutton
	special Special_MintTeaPickMon
	iffalse_jumpopenedtext .RefusedText
	ifequalfwd $1, .Egg
	writetext .LikedFlavorText
	loadmenu .MenuDataHeader
	verticalmenu
	closewindow
	iffalse_jumpopenedtext .RefusedText
	writemem wMintTeaLikedFlavor
	writetext .DislikedFlavorText
	loadmenu .MenuDataHeader
	verticalmenu
	closewindow
	iffalse_jumpopenedtext .RefusedText
	writemem wMintTeaDislikedFlavor
	special Special_MintTeaChangeNature
	iffalsefwd .Neutral
	writetext .TeaIsReadyText
	sjumpfwd .Done
.Neutral
	writetext .NeutralTeaText
.Done
	waitbutton
	closetext
	takeitem MINT_LEAF
	readmem wCurPartySpecies
	pokepic 0
	cry 0
	waitsfx
	closepokepic
	opentext
	writetext .MonLooksDifferentText
	special PlayCurMonCry
	waitbutton
	jumpthisopenedtext

	text "There's nothing like hot"
	line "mint tea."

	para "It can change a #mon's"
	line "very nature!"
	done

.Egg:
	jumpthisopenedtext

	text "Do you expect me to make that"
	line "into a tea egg?"
	done

.NoMintLeafText:
	text "Oh, hello, dearie."

	para "I'm having tea with my"
	line "dear #mon."

	para "If you had a"
	line "Mint Leaf,"

	para "I'd invite you to join me."

	para "#mon love mint in their tea."

	para "It has a lasting effect on their"
	line "very nature!"
	done

.QuestionText:
	text "Oh, hello, dearie."

	para "I see you have a Mint Leaf."

	para "Would you like me to steep it in"
	line "some tea for your #mon?"
	done

.RefusedText:
	text "Don't go filling up on Lemonade"
	line "and Soda Pop, now!"
	done

.AcceptedText:
	text "Which one of your #mon"
	line "wants tea?"
	done

.LikedFlavorText:
	text "Now, what flavor does"
	line ""
	text_ram wStringBuffer1
	text " like?"
	done

.DislikedFlavorText:
	text "And what flavor does it dislike?"
	done

.NeutralTeaText:
	text "That's an unusual preference,"
	line "but I can brew it!"

	para "One cup for you, and one cup"
	line "for "
	text_ram wStringBuffer1
	text "!"
	done

.TeaIsReadyText:
	text "Okay! Here's your tea."

	para "One cup for you, and one cup"
	line "for "
	text_ram wStringBuffer1
	text "!"
	done

.MonLooksDifferentText:
	text_ram wStringBuffer1
	text " looks"
	line "different somehow!"
	done

.MenuDataHeader:
	db MENU_BACKUP_TILES
	menu_coords 0, 0, 9, 11
	dw .MenuData2
	db 1 ; default option

.MenuData2:
	db $80 ; flags
	db 5 ; items
	; this order is meaningful to calculate the new nature
	db "Spicy@" ; atk
	db "Sour@" ; def
	db "Sweet@" ; spe
	db "Dry@" ; sat
	db "Bitter@" ; sdf

CeladonMansion1FMeowthText:
	text "Gabumon: Meow!"
	done

CeladonMansion1FClefairyText:
	text "Veemon: Clef cleff!"
	done

CeladonMansion1FNidoranFText:
	text "Veemon: Kya kyaoo!"
	done
