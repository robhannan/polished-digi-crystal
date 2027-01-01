IvysLab_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 11, VALENCIA_ISLAND, 1
	warp_event  5, 11, VALENCIA_ISLAND, 1

	def_coord_events

	def_bg_events
	bg_event  5,  0, BGEVENT_JUMPTEXT, IvysLabWindowText
	bg_event  2,  1, BGEVENT_READ, IvysLabHealingMachine
	bg_event  6,  1, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  7,  1, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  8,  1, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  9,  1, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  0,  7, BGEVENT_READ, PokemonJournalProfIvyScript
	bg_event  1,  7, BGEVENT_READ, PokemonJournalProfIvyScript
	bg_event  2,  7, BGEVENT_READ, PokemonJournalProfIvyScript
	bg_event  3,  7, BGEVENT_READ, PokemonJournalProfIvyScript
	bg_event  6,  7, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  7,  7, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  8,  7, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  9,  7, BGEVENT_JUMPSTD, difficultbookshelf

	def_object_events
	object_event  4,  3, SPRITE_IVY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ProfIvyScript, -1
	object_event  5,  3, SPRITE_MON_ICON, SPRITEMOVEDATA_POKEMON, 0, TENTOMON, -1, PAL_MON_WHITE_PURPLE, OBJECTTYPE_SCRIPT, NO_FORM, IvysLabNidorinoScript, -1
	object_event  2,  9, SPRITE_BATTLE_GIRL, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, PAL_NPC_PURPLE, OBJECTTYPE_SCRIPT, 0, IvysLabHopeScript, -1

	object_const_def
	const IVYSLAB_IVY
	const IVYSLAB_NIDORINO

ProfIvyScript:
	faceplayer
	opentext
	checkevent EVENT_HEALED_NIDORINO
	iftruefwd .GetItem
	writetext .RequestText
	yesorno
	iffalse_jumpopenedtext .NoBerryText
	checkitem LIECHI_BERRY
	iffalse_jumpopenedtext .NoBerryText
	takeitem LIECHI_BERRY
	checkitem LIECHI_BERRY
	iffalsefwd .Return1
	takeitem LIECHI_BERRY
	checkitem LIECHI_BERRY
	iffalsefwd .Return2
	takeitem LIECHI_BERRY
	writetext .OkayText
	waitbutton
	closetext
	turnobject IVYSLAB_IVY, RIGHT
	pause 15
	playmusic MUSIC_HEAL
	pause 60
	special RestartMapMusic
	pause 15
	showcrytext IvysLabNidorinoText, TENTOMON
	showemote EMOTE_HAPPY, IVYSLAB_NIDORINO, 15
	setevent EVENT_HEALED_NIDORINO
	setlasttalked IVYSLAB_IVY
	faceplayer
	opentext
.GetItem
	checkevent EVENT_GOT_MOON_STONE_FROM_IVY
	iftruefwd .GotItem
	writetext .ThanksText
	promptbutton
	verbosegiveitem DIGIMENTAL_LOVE, iffalse_endtext
	setevent EVENT_GOT_MOON_STONE_FROM_IVY
.GotItem:
	checkevent EVENT_BEAT_PROF_IVY
	iftrue_jumpopenedtext .AfterText
	writetext .ChallengeText
	yesorno
	iffalse_jumpopenedtext .NoText
	writetext .SeenText
	waitbutton
	closetext
	winlosstext .BeatenText, 0
	setlasttalked IVYSLAB_IVY
	loadtrainer PROF_IVY, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_PROF_IVY
	jumptext .AfterText

.Return2:
	; Refund a berry just removed from the Bag.
	giveitem_unsafe LIECHI_BERRY
.Return1:
	; Refund a berry just removed from the Bag.
	giveitem_unsafe LIECHI_BERRY
	jumpthisopenedtext

.NoBerryText:
	text "Ivy: I understand…"

	para "You don't have three Liechi"
	line "Berries to spare."
	done

.RequestText:
	text "Ivy: Hello again, <PLAYER>!"

	para "Can I ask you to do me"
	line "a favor?"

	para "This Tentomon is sick, and my"
	line "Lum Berries aren't helping it."

	para "Can you please find three Liechi"
	line "Berries for it?"
	done

.OkayText:
	text "Ivy: Perfect! Thanks, <PLAYER>!"

	para "Let's see if this helps"
	line "Tentomon…"
	done

.ThanksText:
	text "Ivy: Thank you, <PLAYER>!"

	para "Tentomon looks much healthier!"

	para "Please take this for your"
	line "trouble."
	done

.ChallengeText:
	text "Ivy: I could use a break"
	line "from work."

	para "How about a quick battle?"
	done

.NoText:
	text "Ah well, I'll just keep on with"
	line "my research."
	done

.SeenText:
	text "Professor versus Champion--"
	line "let's go!"
	done

.BeatenText:
	text "No surprises here!"
	done

.AfterText:
	text "Ivy: That was an exhilarating"
	line "battle!"
	done

IvysLabHopeScript:
	checkevent EVENT_HEALED_NIDORINO
	iftrue_jumptextfaceplayer .Text2
	jumpthistextfaceplayer

	text "Hope: Prof.Ivy takes care of the"
	line "#mon on this island."

	para "Right now she's tending to a"
	line "sick Tentomon."
	done

.Text2:
	text "Hope: Thanks for helping out"
	line "with that Tentomon!"
	done

IvysLabNidorinoScript:
	checkevent EVENT_HEALED_NIDORINO
	iftruefwd .Healed
	opentext
	writetext .WeakCry
	setmonval TENTOMON
	special PlaySlowCry
	promptbutton
	jumpthisopenedtext

	text "Its cry is weak…"
	done

.WeakCry:
	text "Tentomon: Gyun…"
	done

.Healed:
	showcrytext IvysLabNidorinoText, TENTOMON
	end

IvysLabNidorinoText:
	text "Tentomon: Gyun!"
	done

IvysLabWindowText:
	text "The window's open."

	para "An ocean breeze is blowing in."
	done

IvysLabHealingMachine:
	opentext
	writetext .Text
	yesorno
	iftruefwd .HealParty
	endtext

.HealParty:
	special HealParty
	special SaveMusic
	playmusic MUSIC_NONE
	setval 1 ; Machine is in Elm's Lab
	special HealMachineAnim
	pause 30
	special RestoreMusic
	endtext

.Text:
	text "Would you like to heal"
	line "your #mon?"
	done

PokemonJournalProfIvyScript:
	setflag ENGINE_READ_PROF_IVY_JOURNAL
	jumpthistext

	text "#mon Journal"

	para "Special Feature: #mon"
	line "Prof.Ivy!"

	para "Philena Ivy worked with Brock"
	line "of Pewter City"

	para "to study a shiny Armdilomon's"
	line "crystalline body."
	done
