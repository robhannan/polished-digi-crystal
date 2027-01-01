CeladonMansion3F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  0,  0, CELADON_MANSION_ROOF, 1
	warp_event  1,  0, CELADON_MANSION_2F, 2
	warp_event  6,  0, CELADON_MANSION_2F, 3
	warp_event  7,  0, CELADON_MANSION_ROOF, 2

	def_coord_events

	def_bg_events
	bg_event  5,  8, BGEVENT_UP, MapCeladonMansion3FSignpost0Script
	bg_event  4,  3, BGEVENT_UP, MapCeladonMansion3FSignpost1Script
	bg_event  1,  6, BGEVENT_UP, MapCeladonMansion3FSignpost2Script
	bg_event  1,  3, BGEVENT_UP, MapCeladonMansion3FSignpost3Script

	def_object_events
	object_event  3,  6, SPRITE_COOL_DUDE, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, GameFreakGameDesignerScript, -1
	object_event  3,  4, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, GameFreakGraphicArtistScript, -1
	object_event  0,  7, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_COMMAND, jumptextfaceplayer, GameFreakProgrammerText, -1
	object_event  0,  4, SPRITE_FAT_GUY, SPRITEMOVEDATA_STANDING_UP, 0, 2, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, GameFreakCharacterDesignerText, -1

GameFreakGameDesignerScript:
	checkevent EVENT_DECO_POSTER_4
	iftrue_jumptextfaceplayer GameFreakDesignerGaveDiplomaText
	faceplayer
	opentext
	writetext GameFreakGameDesignerText
	setval16 NUM_POKEMON
	special CountCaught
	iftruefwd .CompletedPokedex
	waitendtext

.CompletedPokedex:
	promptbutton
	writetext GameFreakGameDesignerCompletedPokedexText
	playsound SFX_DEX_FANFARE_230_PLUS
	waitsfx
	writetext GameFreakGameDesignerPauseForDiplomaText
	waitbutton
	writetext GameFreakGameDesignerGiveDiplomaText
	setevent EVENT_DECO_POSTER_4
	playsound SFX_KEY_ITEM
	waitsfx
	promptbutton
	callasm Diploma
	writetext GameFreakGameDesignerDiplomaSentText
	waitbutton
	setevent EVENT_ENABLE_DIPLOMA_PRINTING
	jumpthisopenedtext

	text "The Graphic Artist will print out"
	line "a Diploma for you."

	para "You should go show that off!"
	done

GameFreakGraphicArtistScript:
	faceplayer
	opentext
	checkevent EVENT_ENABLE_DIPLOMA_PRINTING
	iftruefwd .CanPrintDiploma
	writetext GameFreakGraphicArtistText
	waitendtext

.CanPrintDiploma:
	writetext GameFreakGraphicArtistPrintDiplomaText
	yesorno
	iffalsefwd .Refused
	special PrintDiploma
	closetext
	end

.Refused:
	writetext GameFreakGraphicArtistRefusedText
	waitendtext

MapCeladonMansion3FSignpost0Script:
	jumpthistext

	text "Game Freak Development Room"
	done

MapCeladonMansion3FSignpost1Script:
	jumpthistext

	text "It's a detailed drawing of a"
	line "pretty girl."
	done

MapCeladonMansion3FSignpost2Script:
	opentext
	writetext CeladonMansion3FGameProgramText
	nooryes
	iffalse_endtext
	writetext CeladonMansion3FAreYouSureText
	nooryes
	iffalse_endtext
	callasm .MessWithGameProgram
	endtext

.MessWithGameProgram:
	ld a, ERR_PEBKAC
	jmp Crash

MapCeladonMansion3FSignpost3Script:
	jumpthistext

	text "It's crammed with reference"
	line "materials. There's even a"
	cont "# Doll."
	done

GameFreakGameDesignerText:
	text "Is that right?"

	para "I'm the Game Designer!"

	para "Filling up your Digivice is tough,"
	line "but don't give up!"
	done

GameFreakGameDesignerCompletedPokedexText:
	text "Wow! Excellent! You completed"
	line "your Digivice!"

	para "Congratulations!"
	done

GameFreakGameDesignerPauseForDiplomaText:
	text "To recognize your achievement…"
	line "here you go!"

	para "A crisp new Diploma!"
	done

GameFreakGameDesignerGiveDiplomaText:
	text "<PLAYER> received Diploma!"
	done

GameFreakGameDesignerDiplomaSentText:
	text "Diploma was sent home."
	done


GameFreakDesignerGaveDiplomaText:
	text "Congratulations for completing"
	line "your Digivice!"

	para "You should show off that"
	line "Diploma!"
	done

GameFreakGraphicArtistText:
	text "I'm the Graphic Artist."

	para "I drew you!"
	done

GameFreakGraphicArtistPrintDiplomaText:
	text "I'm the Graphic Arist."

	para "Oh, you completed your"
	line "Digivice?"

	para "Want me to print out your"
	line "Diploma?"
	done

GameFreakGraphicArtistRefusedText:
	text "Give me a shout if you want"
	line "your Diploma printed."
	done

GameFreakProgrammerText:
	text "Who, me? I'm the Programmer."

	para "Use the Wonder Trade Hub!"
	done

GameFreakCharacterDesignerText:
	text "Isn't Lyra adorable?"

	para "Jasmine's pretty too."

	para "Oh, I love them!"
	done



CeladonMansion3FGameProgramText:
	text "It's the game program."

	para "Messing with it could put a bug"
	line "in the game!"

	para "Want to mess with it anyway?"
	done

CeladonMansion3FAreYouSureText:
	text "Are you sure?"
	line "It could crash!"
	done
