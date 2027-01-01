OlivineGym_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 15, OLIVINE_CITY, 2
	warp_event  5, 15, OLIVINE_CITY, 2

	def_coord_events

	def_bg_events
	bg_event  3, 13, BGEVENT_READ, OlivineGymStatue
	bg_event  6, 13, BGEVENT_READ, OlivineGymStatue

	def_object_events
	object_event  5,  3, SPRITE_JASMINE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, OlivineGymJasmineScript, EVENT_OLIVINE_GYM_JASMINE
	object_event  7, 13, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, OlivineGymGuyScript, -1
	object_event  3, 10, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_TRAINER, 2, OlivineGymGentlemanPreston, EVENT_OLIVINE_GYM_JASMINE
	object_event  6,  7, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_TRAINER, 2, OlivineGymLassConnie, EVENT_OLIVINE_GYM_JASMINE

OlivineGymJasmineScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_JASMINE
	iftruefwd .FightDone
	writetext Jasmine_SteelTypeIntro
	waitbutton
	closetext
	winlosstext Jasmine_BetterTrainer, 0
	loadtrainer JASMINE, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_JASMINE
	opentext
	givebadge MINERALBADGE, JOHTO_REGION
	clearevent EVENT_GOLDENROD_CITY_ROCKET_TAKEOVER
	setmapscene ROUTE_42, SCENE_ROUTE42_LYRA
.FightDone:
	checkevent EVENT_GOT_TM23_IRON_TAIL
	iftrue_jumpopenedtext Jasmine_GoodLuck
	writetext Jasmine_BadgeSpeech
	promptbutton
	verbosegivetmhm TM_IRON_TAIL
	setevent EVENT_GOT_TM23_IRON_TAIL
	jumpthisopenedtext

	text "…You could use that TM to"
	line "teach Iron Tail."
	done

OlivineGymGuyScript:
	checkevent EVENT_BEAT_JASMINE
	iftrue_jumptextfaceplayer OlivineGymGuyWinText
	checkevent EVENT_JASMINE_RETURNED_TO_GYM
	iffalse_jumptextfaceplayer OlivineGymGuyPreText
	jumpthistextfaceplayer

	text "Jasmine uses the newly"
	line "discovered Steel-type."

	para "I don't know very much about it."
	done

OlivineGymLassConnie:
	trainer 0, 0, EVENT_SPOKE_TO_LASS_CONNIE, .SeenText, 0, 0, .Script

.Script:
	endifjustbattled
	checkevent EVENT_BEAT_JASMINE
	iftrue_jumptextfaceplayer .AfterText
	jumpthistextfaceplayer

.SeenText:
	text "Giggle… I know how capable you"
	line "are from the Lighthouse."

	para "It's time you showed that"
	line "to Jasmine!"

	para "Good luck!"
	done

.AfterText:
	text "You are amazing…"

	para "You should aim even higher,"
	line "with such potential."

	para "Have you been to Mahogany"
	line "Town?"
	done

OlivineGymGentlemanPreston:
	trainer 0, 0, EVENT_SPOKE_TO_GENTLEMAN_PRESTON, .SeenText, 0, 0, .Script

.Script:
	endifjustbattled
	checkevent EVENT_BEAT_JASMINE
	iftrue_jumptextfaceplayer .AfterText
	jumpthistextfaceplayer

.SeenText:
	text "I knew you'd come here."

	para "Thank you for helping the"
	line "Gym Leader,"

	para "but battle is a separate matter."

	para "Go for it!"
	done

.AfterText:
	text "Impressive!"

	para "You should earn more Badges"
	line "with that much skill."
	done

OlivineGymStatue:
	gettrainername JASMINE, 1, STRING_BUFFER_4
	checkevent EVENT_JASMINE_RETURNED_TO_GYM
	iftruefwd .Returned
	jumpstd gymstatue0
.Returned
	checkflag ENGINE_MINERALBADGE
	iftruefwd .Beaten
	jumpstd gymstatue1
.Beaten
	readvar VAR_BADGES
	ifgreater 13, .LyraToo
	jumpstd gymstatue2
.LyraToo
	jumpstd gymstatue3

Jasmine_SteelTypeIntro:
	text "…Thank you for your help at"
	line "the Lighthouse…"

	para "But this is different. Please"
	line "allow me to introduce myself."

	para "I am Jasmine, a Gym Leader. I"
	line "use the Steel-type."

	para "…Do you know about the"
	line "Steel-type?"

	para "They are very hard, cold, sharp,"
	line "and really strong."

	para "…Um… May I begin?"
	done

Jasmine_BetterTrainer:
	text "…You are a better trainer than"
	line "me, in both skill and kindness."

	para "In accordance with League rules,"
	line "I confer upon you this Badge."
	done

Jasmine_BadgeSpeech:
	text "With that Badge, all #mon up"
	line "to <LV>70, even traded ones,"

	para "will obey you without question."

	para "…Um… Please take this too…"
	done

Jasmine_GoodLuck:
	text "Um… I don't know how to say"
	line "this, but good luck…"
	done

OlivineGymGuyWinText:
	text "That was awesome."

	para "The Steel-type, huh?"

	para "That was a close encounter of"
	line "an unknown kind!"
	done

OlivineGymGuyPreText:
	text "Jasmine, the Gym Leader, is at"
	line "the Lighthouse."

	para "She's been tending to a"
	line "sick #mon."

	para "A strong trainer has to"
	line "be compassionate."
	done
