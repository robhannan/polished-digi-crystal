LakeOfRageMagikarpHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, LAKE_OF_RAGE, 2
	warp_event  3,  7, LAKE_OF_RAGE, 2

	def_coord_events

	def_bg_events
	bg_event  7,  1, BGEVENT_JUMPSTD, difficultbookshelf

	def_object_events
	object_event  2,  3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, MagikarpLengthRaterScript, -1

MagikarpLengthRaterScript:
	faceplayer
	opentext
	checkevent EVENT_LAKE_OF_RAGE_ELIXIR_ON_STANDBY
	iftruefwd .GetReward
	checkevent EVENT_LAKE_OF_RAGE_ASKED_FOR_MAGIKARP
	iftruefwd .AskedForMagikarp
	checkevent EVENT_CLEARED_ROCKET_HIDEOUT
	iftruefwd .ClearedRocketHideout
	checkevent EVENT_LAKE_OF_RAGE_EXPLAINED_WEIRD_MAGIKARP
	iftrue_jumpopenedtext MagikarpLengthRaterText_MenInBlack
	writetext MagikarpLengthRaterText_LakeOfRageHistory
	waitbutton
	closetext
	setevent EVENT_LAKE_OF_RAGE_EXPLAINED_WEIRD_MAGIKARP
	end

.ClearedRocketHideout:
	writetext MagikarpLengthRaterText_WorldsLargestMagikarp
	waitbutton
	closetext
	setevent EVENT_LAKE_OF_RAGE_ASKED_FOR_MAGIKARP
	end

.AskedForMagikarp:
	setmonval SWIMMON
	special Special_FindThatSpecies
	iffalse .ClearedRocketHideout
	writetext MagikarpLengthRaterText_YouHaveAMagikarp
	waitbutton
	special CheckMagikarpLength
	iffalse_jumpopenedtext MagikarpLengthRaterText_NotMagikarp
	ifequalfwd $1, .Refused
	ifequalfwd $2, .TooShort
.GetReward:
	writetext MagikarpLengthRaterText_Memento
	promptbutton
	verbosegiveitem ELIXIR, iffalsefwd .NoRoom
	writetext MagikarpLengthRaterText_Bonus
	waitbutton
	closetext
	clearevent EVENT_LAKE_OF_RAGE_ELIXIR_ON_STANDBY
	end

.NoRoom:
	closetext
	setevent EVENT_LAKE_OF_RAGE_ELIXIR_ON_STANDBY
	end

.TooShort:
	jumpthisopenedtext

	text "Wow! This one is outstanding!"

	para "…I wish I could say that, but"
	line "I've seen a bigger one before."
	done

.Refused:
	jumpthisopenedtext

	text "Oh… So you didn't get one good"
	line "enough to show me?"

	para "Maybe next time."
	done

MagikarpLengthRaterText_LakeOfRageHistory:
	text "Lake of Rage is actually a"
	line "crater made"

	para "by rampaging Gyarados."

	para "The crater filled up with"
	line "rainwater"

	para "and the lake was formed."

	para "That's the story passed"

	para "on from my Grandpa's"
	line "great-great-grandpa."

	para "It used to be that you could"
	line "catch lively Swimmon there, but…"

	para "I don't understand what's"
	line "happening."
	done

MagikarpLengthRaterText_MenInBlack:
	text "The lake hasn't been normal"
	line "since those"

	para "men wearing black arrived."
	done

MagikarpLengthRaterText_WorldsLargestMagikarp:
	text "Lake of Rage is back to normal."

	para "The Swimmon have returned."

	para "I may yet realize my dream of"
	line "seeing the world's largest"
	cont "Swimmon."

	para "Do you have a Rod? Please help"
	line "me if you do."
	done

MagikarpLengthRaterText_YouHaveAMagikarp:
	text "Ah, you have a Swimmon! Let's"
	line "see how big that baby is."
	done

MagikarpLengthRaterText_Memento:
	text "Wow! This one is outstanding!"

	para "I tip my hat to you!"

	para "Take this as a memento!"
	done

MagikarpLengthRaterText_Bonus:
	text "The record is the important"
	line "thing."

	para "Think of that as a bonus!"
	done

MagikarpLengthRaterText_NotMagikarp:
	text "What? That's not a Swimmon!"
	done
