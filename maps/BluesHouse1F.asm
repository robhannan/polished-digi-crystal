BluesHouse1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, PALLET_TOWN, 2
	warp_event  3,  7, PALLET_TOWN, 2
	warp_event  7,  0, BLUES_HOUSE_2F, 1

	def_coord_events

	def_bg_events
	bg_event  5,  1, BGEVENT_UP, RedsHouse1FTVScript

	def_object_events
	object_event  2,  3, SPRITE_DAISY, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, DaisyScript, -1

DaisyScript:
	readvar VAR_HOUR
	ifequalfwd 15, .Massage
	checkflag ENGINE_TEA_IN_BLUES_HOUSE
	iftruefwd .After
	jumpthistextfaceplayer

	text "Daisy: Hi! My kid brother is the"
	line "Gym Leader in Viridian City."

	para "But he goes out of town"
	line "so often,"

	para "it causes problems for"
	line "the trainers."
	done

.Massage:
	faceplayer
	opentext
	writetext .IntroText
	yesorno
	iffalsefwd .NoMassage
	writetext .QuestionText
	waitbutton
	special Special_DaisyMassage
	ifequalfwd 0, .NoMassage
	ifequalfwd 1, .EggMassage
	setflag ENGINE_TEA_IN_BLUES_HOUSE
	writetext .OkayText
	waitbutton
	closetext
	special FadeOutPalettes
	special LoadMapPalettes
	special SaveMusic
	playmusic MUSIC_HEAL
	pause 60
	special FadeInPalettes_EnableDynNoApply
	special RestoreMusic
	opentext
	writetext .LooksContentText
	special PlayCurMonCry
	promptbutton
	jumpthisopenedtext

	text "Daisy: There you go! All done."

	para "See? Doesn't it look nice?"

	para "It's such a cute #mon."
	done

.IntroText:
	text "Daisy: Hi! Good timing. I'm about"
	line "to have some tea."

	para "Would you like to join me?"

	para "Oh, your #mon are a bit dirty."

	para "Would you like me to groom"
	line "one?"
	done

.After:
	jumpthistextfaceplayer

	text "Daisy: I always have tea around"
	line "this time. Come join me."
	done

.NoMassage:
	jumpthistext

	text "Daisy: You don't want to have"
	line "one groomed?"

	para "OK, we'll just have tea."
	done

.QuestionText:
	text "Daisy: Which one should"
	line "I groom?"
	done

.OkayText:
	text "Daisy: OK, I'll get it looking nice"
	line "in no time."
	done

.LooksContentText:
	text_ram wStringBuffer3
	text " looks"
	line "content."
	done

.EggMassage:
	jumpthistext

	text "Daisy: Oh, sorry. I honestly can't"
	line "groom a Digi-egg."
	done
