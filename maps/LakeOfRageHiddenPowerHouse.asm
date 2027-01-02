LakeOfRageHiddenPowerHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, LAKE_OF_RAGE, 1
	warp_event  3,  7, LAKE_OF_RAGE, 1

	def_coord_events

	def_bg_events
	bg_event  5,  1, BGEVENT_JUMPSTD, radio2
	bg_event  6,  1, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  7,  1, BGEVENT_JUMPSTD, difficultbookshelf

	def_object_events
	object_event  2,  3, SPRITE_FAT_GUY, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, HiddenPowerGuy, -1

HiddenPowerGuy:
	faceplayer
	opentext
	checkevent EVENT_GOT_TM10_HIDDEN_POWER
	iftruefwd .AlreadyGotItem
	writetext .Text1
	promptbutton
	verbosegivetmhm TM_HIDDEN_POWER
	setevent EVENT_GOT_TM10_HIDDEN_POWER
	writetext .Text2
	waitbutton
	sjumpfwd .CheckHiddenPower
.AlreadyGotItem:
	writetext .Text4
	waitbutton
.CheckHiddenPower
	writetext .Text3
	yesorno
	iffalse_jumpopenedtext .Text7
	writetext .Text5
	promptbutton
	special Special_HiddenPowerGuru
	iffalse_jumpopenedtext .Text4
	ifequalfwd $1, .Egg
	jumpthisopenedtext

	text "I can sense it…"

	para "Your "
	text_ram wStringBuffer3
	text " has a"
	line "Hidden Power of"
	cont ""
	text_ram wStringBuffer1
	text "!"
	done

.Egg:
	jumpthisopenedtext

	text "A Digi-egg has not yet"
	line "developed a Hidden Power…"
	done

.Text1:
	text "…You have strayed far…"

	para "Here I have meditated."

	para "Inside me, a new power has"
	line "been awakened."

	para "Let me share my power with"
	line "your #mon."

	para "Take this, child."
	done

.Text2:
	text "Do you see it? It is Hidden"
	line "Power!"

	para "It draws out the power of"
	line "#mon for attacking."

	para "Remember this: its type depends"
	line "on the #mon using it."
	done

.Text3:
	text "Shall I divine the Hidden Power"
	line "of your #mon?"
	done

.Text4:
	text "I am meditating…"
	done

.Text5:
	text "Which #mon's Hidden Power"
	line "should I find?"
	done

.Text7:
	text "…Very well…"
	done
