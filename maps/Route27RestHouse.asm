Route27RestHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, ROUTE_27, 1
	warp_event  3,  7, ROUTE_27, 1

	def_coord_events

	def_bg_events
	bg_event  7,  1, BGEVENT_JUMPSTD, difficultbookshelf

	def_object_events
	object_event  2,  4, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route27RestHouseGranny, -1

Route27RestHouseGranny:
	faceplayer
	opentext
	checkevent EVENT_LISTENED_TO_SKILL_SWAP_INTRO
	iftruefwd .HeardIntro
	writetext .IntroText
	setevent EVENT_LISTENED_TO_SKILL_SWAP_INTRO
	sjumpfwd .Continue
.HeardIntro
	writetext .HeardIntroText
.Continue
	promptbutton
	special GetFirstPokemonHappiness
	ifgreater FRIEND_BALL_HAPPINESS - 1, .Loyal
	jumpthisopenedtext

	text "If it doesn't come to trust you"
	line "some more,"

	para "it could be tough going."

	para "Trust is the tie that binds"
	line "#mon and trainers."
	done

.Loyal:
	writetext .QuestionText
	checkitem SILVER_LEAF
	iffalsefwd .NoSilverLeaf
	yesorno
	iffalsefwd .TutorRefused
	setval SKILL_SWAP
	writetext ClearText
	special Special_MoveTutor
	ifequalfwd $0, .TeachMove
.TutorRefused
	jumpopenedtext .RefusedText

.NoSilverLeaf
	waitbutton
	jumpthisopenedtext

	text "You've not found any Silver"
	line "Leaves…"
	done

.TeachMove
	takeitem SILVER_LEAF
	jumpthisopenedtext

	text "Skill Swap is a move that swaps"
	line "your ability"

	para "with that of your opponent."

	para "It's for advanced trainers only."

	para "Use it if you dare. Good luck!"
	done

.IntroText:
	text "Where are you off to with"
	line "#mon?"

	para "The #mon League?"

	para "Are your #mon loyal enough"
	line "for you to win?"

	para "Let me see…"
	done

.HeardIntroText:
	text "Let me see your #mon…"
	done

.QuestionText:
	text "Ah! Your #mon trusts you"
	line "very much."

	para "It's nice to see a good trainer."

	para "I can teach it my secret"
	line "technique,"

	para "Skill Swap, if you'd like."
	done

.RefusedText:
	text "Good luck on your journey."
	done
