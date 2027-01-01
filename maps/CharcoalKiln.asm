CharcoalKiln_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, AZALEA_TOWN, 2
	warp_event  4,  7, AZALEA_TOWN, 2

	def_coord_events

	def_bg_events
	bg_event  9,  1, BGEVENT_JUMPTEXT, CharcoalKilnBucketText

	def_object_events
	object_event  1,  4, SPRITE_BLACK_BELT, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CharcoalKilnBoss, EVENT_CHARCOAL_KILN_BOSS
	object_event  4,  3, SPRITE_SCHOOLBOY, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_SCRIPT, 0, CharcoalKilnApprentice, EVENT_CHARCOAL_KILN_APPRENTICE
	object_event  8,  6, SPRITE_FARFETCH_D, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_SCRIPT, 0, CharcoalKilnFarfetchdScript, EVENT_CHARCOAL_KILN_FARFETCH_D

CharcoalKilnBoss:
	checkevent EVENT_GOT_HM01_CUT
	iftrue_jumptextfaceplayer .Text3
	checkevent EVENT_CLEARED_SLOWPOKE_WELL
	iftrue_jumptextfaceplayer .Text2
	jumpthistextfaceplayer

	text "All the Otamamon have"
	line "disappeared from the town."

	para "The forest's protector may be"
	line "angry with us…"

	para "It may be a bad omen. We should"
	line "stay in."
	done

.Text2:
	text "The Otamamon have returned…"

	para "But my Apprentice hasn't come"
	line "back from Ilex Forest."

	para "Where in the world is that"
	line "lazy guy?"
	done

.Text3:
	text "You chased off Team Rocket and"
	line "went to Ilex Forest alone?"

	para "That takes guts!"
	line "I like that. Come train with us."
	done

CharcoalKilnApprentice:
	checkevent EVENT_GOT_CHARCOAL_IN_CHARCOAL_KILN
	iftrue_jumptextfaceplayer .Text3
	checkevent EVENT_GOT_HM01_CUT
	iffalse_jumptextfaceplayer .Text1
	faceplayer
	opentext
	writetext .Text2
	promptbutton
	verbosegiveitem CHARCOAL, iffalse_endtext
	setevent EVENT_GOT_CHARCOAL_IN_CHARCOAL_KILN
	endtext

.Text1:
	text "Where have all the Otamamon"
	line "gone?"

	para "Are they out playing"
	line "somewhere?"
	done

.Text2:
	text "I'm sorry--I forgot to thank you."

	para "This is Charcoal that I made."

	para "Fire-type #mon would be"
	line "happy to hold that."
	done

.Text3:
	text "The Otamamon came back, and"
	line "you even found Hagurumon."

	para "You're the coolest, man!"
	done

CharcoalKilnFarfetchdScript:
	faceplayer
	showcrytext .Text, HAGURUMON
	end

.Text:
	text "Hagurumon: Kwaa!"
	done

CharcoalKilnBucketText:
	text "It's a bucket."
	done
