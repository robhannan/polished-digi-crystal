GoldenrodHappinessRater_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, GOLDENROD_CITY, 3
	warp_event  3,  7, GOLDENROD_CITY, 3

	def_coord_events

	def_bg_events
	bg_event  7,  1, BGEVENT_JUMPSTD, radio2

	def_object_events
	object_event  2,  4, SPRITE_POKEFAN_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, GoldenrodHappinessRaterTeacherScript, -1
	object_event  5,  3, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_BROWN, OBJECTTYPE_COMMAND, jumptextfaceplayer, GoldenrodHappinessRaterPokefanMText, -1
	object_event  5,  6, SPRITE_SCHOOLGIRL, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, GoldenrodHappinessRaterTwinText, -1

GoldenrodHappinessRaterTeacherScript:
	faceplayer
	opentext
	writetext GoldenrodHappinessRaterAskCheckText
	yesorno
	iffalse_jumpopenedtext .RefusedText
	special Special_MintTeaPickMon
	iffalse_jumpopenedtext .RefusedText
	ifequalfwd 1, .Egg
	special GetSelectedPokemonHappiness
	writetext GoldenrodHappinessRaterTeacherText
	promptbutton
	ifequalfwd 255, .AdoresYou                            ; 255
	ifgreater AFFECTION_THRESHOLD_2 - 1, .LovesYouALot    ; 220-254
	ifgreater AFFECTION_THRESHOLD_1 - 1, .Affectionate    ; 180-219
	ifgreater HAPPINESS_THRESHOLD_2 - 1, .ReallyTrustsYou ; 160-179
		assert HAPPINESS_TO_EVOLVE == HAPPINESS_THRESHOLD_2
		assert MAX_RETURN_HAPPINESS == HAPPINESS_THRESHOLD_2
	ifgreater HAPPINESS_THRESHOLD_1 - 1, .SortOfHappy     ; 100-159
		assert FRIEND_BALL_HAPPINESS >= HAPPINESS_THRESHOLD_1 && FRIEND_BALL_HAPPINESS < HAPPINESS_THRESHOLD_2
		assert HATCHED_HAPPINESS >= HAPPINESS_THRESHOLD_1 && HATCHED_HAPPINESS < HAPPINESS_THRESHOLD_2
	ifgreater 50 - 1, .QuiteCute                          ; 50-99
		assert 50 < BASE_HAPPINESS
	ifgreater 0, .NotUsedToYou                            ; 1-49
	jumpthisopenedtext                                    ; 0

	text "It doesn't seem to like you at"
	line "all. It looks mean."
	done

.Egg:
	jumpthisopenedtext

	text "That's a Digi-egg."
	line "It hasn't formed any feelings"
	cont "yet."
	done

.AdoresYou:
	jumpthisopenedtext

	text "It adores you!"
	line "It can't possibly love you"
	cont "any more."

	para "I even feel happy seeing it! ♥"
	done

.LovesYouALot:
	jumpthisopenedtext

	text "It looks really happy! It must"
	line "love you a lot."
	done

.Affectionate:
	jumpthisopenedtext

	text "It's quite affectionate with you!"

	para "It seems to want to be babied"
	line "a little."
	done

.ReallyTrustsYou:
	jumpthisopenedtext

	text "I get the feeling that it really"
	line "trusts you."
	done

.SortOfHappy:
	jumpthisopenedtext

	text "It's friendly toward you. It"
	line "looks sort of happy."
	done

.QuiteCute:
	jumpthisopenedtext

	text "It's warming up to you."
	line "It's quite cute."
	done

.NotUsedToYou:
	jumpthisopenedtext

	text "You should treat it better. It's"
	line "not used to you."
	done

.RefusedText:
	text "Come back if you change"
	line "your mind."
	done

GoldenrodHappinessRaterAskCheckText:
	text "If you treat your #mon nicely,"
	line "they will love you in return."

	para "Want me to check your"
	line "#mon's happiness?"
	done

GoldenrodHappinessRaterTeacherText:
	text "Oh? Let me see your"
	line ""
	text_ram wStringBuffer3
	text "…"
	done

GoldenrodHappinessRaterPokefanMText:
	text "I keep losing in battles, and my"
	line "#mon end up fainting…"

	para "Maybe that's why my #mon"
	line "don't like me much…"
	done

GoldenrodHappinessRaterTwinText:
	text "When I use an item on my"
	line "#mon, it acts really glad!"
	done
