EcruteakPokeCenter1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  5,  7, ECRUTEAK_CITY, 6
	warp_event  6,  7, ECRUTEAK_CITY, 6
	warp_event  0,  7, POKECENTER_2F, 1

	def_coord_events

	def_bg_events
	bg_event 10,  1, BGEVENT_READ, PokemonJournalMortyScript

	def_object_events
	object_event  6,  3, SPRITE_BILL, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakPokeCenter1FBillScript, EVENT_ECRUTEAK_POKE_CENTER_BILL
	pc_nurse_event  5, 1
	object_event 11,  6, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, EcruteakPokeCenter1FPokefanMScript, -1
	object_event 11,  5, SPRITE_CUTE_GIRL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, EcruteakPokeCenter1FLassScript, -1
	object_event  1,  4, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, EcruteakPokeCenter1FCooltrainerFText, -1
	object_event  8,  1, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, EcruteakPokeCenter1FGymGuyText, -1

	object_const_def
	const ECRUTEAKPOKECENTER1F_BILL

PokemonJournalMortyScript:
	setflag ENGINE_READ_MORTY_JOURNAL
	jumpthistext

	text "#mon Journal"

	para "Special Feature: Leader Morty!"

	para "Morty claims to have once seen"
	line "Entei. He says:"

	para "“It was amazing. Entei looked"
	line "me in the eyes."

	para "I'll never forget its eyes. It"
	line "was like it could see right"

	para "through me, down into the"
	line "depths of my heart…”"
	done

EcruteakPokeCenter1FBillScript:
	faceplayer
	opentext
	checkevent EVENT_LISTENED_TO_BILL_INTRO
	iftruefwd .heardintro
	writetext .IntroText
	waitbutton
	setevent EVENT_LISTENED_TO_BILL_INTRO
.heardintro
	writetext .QuestionText
	yesorno
	iffalse_jumpopenedtext .NoText
	writetext .YesText
	promptbutton
	waitsfx
	readvar VAR_PARTYCOUNT
	ifequalfwd PARTY_LENGTH, .NoRoom
	givepoke EEVEE, PLAIN_FORM, 5, NO_ITEM, GREAT_BALL
	givepokemail .GiftEeveeMail
	callasm .SetEeveeMailOT
	setevent EVENT_GOT_EEVEE
	writetext .GoodbyeText
	waitbutton
	closetext
	readvar VAR_FACING
	turnobject PLAYER, DOWN
	ifnotequal UP, .noleftstep
	applyonemovement ECRUTEAKPOKECENTER1F_BILL, step_left
.noleftstep
	applymovement ECRUTEAKPOKECENTER1F_BILL, .LeaveMovement
	playsound SFX_EXIT_BUILDING
	disappear ECRUTEAKPOKECENTER1F_BILL
	clearevent EVENT_NEVER_MET_BILL
	waitsfx
	end

.NoRoom:
	jumpthisopenedtext

	text "Whoa, wait. You can't carry any"
	line "more #mon."
	done

.IntroText:
	text "Hi, I'm Bill. And who are you?"

	para "Hmm, <PLAYER>, huh? You've"
	line "come at the right time."

	para "The Time Capsules are totally"
	line "fried, and I could use your help."
	done

.QuestionText:
	text "Bill: This Eevee came over"
	line "just before"

	para "the Time Capsule shut down."

	para "Someone has to take care of it,"
	line "but I don't like being outside."

	para "Can I count on you to play with"
	line "it, <PLAYER>?"
	done

.YesText:
	text "Bill: I knew you'd come through!"

	para "Way to go! You're the real deal!"

	para "OK, I'm counting on you."

	para "Take good care of it!"
	done

.GoodbyeText:
	text "Bill: Prof.Elm claims Eevee may"
	line "evolve in new"

	para "and unknown ways."

	para "I have to hurry on back to"
	line "Goldenrod and see my folks,"

	para "and then it's back to Kanto"
	line "for me."

	para "Buh-bye!"
	done

.NoText:
	text "Oh… Now what to do?"
	done

.LeaveMovement:
	step_down
	step_down
	step_down
	step_down
	step_end

.GiftEeveeMail:
	db   EON_MAIL
	setcharmap no_ngrams
	db   "Please keep this"
	next "Digimon safe!@@"
	setcharmap default

.SetEeveeMailOT:
	ld hl, sPartyMon1MailAuthor
	ld a, [wPartyCount]
	dec a
	ld bc, MAIL_STRUCT_LENGTH
	rst AddNTimes
	push hl
	pop de
	ld hl, .EeveeMailOTID
	ld bc, .EeveeMailOTIDEnd - .EeveeMailOTID
	ld a, BANK(sPartyMail)
	call GetSRAMBank
	rst CopyBytes
	jmp CloseSRAM

.EeveeMailOTID:
	rawchar "Prof.Oak@@"
	bigdw 00001
.EeveeMailOTIDEnd

EcruteakPokeCenter1FPokefanMScript:
	checkevent EVENT_GOT_HM03_SURF
	iftrue_jumptextfaceplayer .SurfText
	jumpthistextfaceplayer

	text "The way the Kimono Girls dance"
	line "is marvelous."

	para "Just like the way they use"
	line "their #mon."
	done

.SurfText:
	text "You must be hoping to battle"
	line "more people, right?"

	para "There's apparently some place"
	line "where trainers gather."

	para "Where, you ask?"

	para "It's a little past Olivine City."
	done

EcruteakPokeCenter1FLassScript:
	faceplayer
	opentext
	writetext .QuestionText
	yesorno
	iffalsefwd .No
	checkevent EVENT_ECRUTEAK_POKE_CENTER_BILL
	iffalse_jumpopenedtext .HereText
	jumpthisopenedtext

	text "I once heard that Bill's mother"
	line "used to be a Kimono Girl."

	para "Maybe that's why he visits here"
	line "so often."
	done

.No:
	checkevent EVENT_ECRUTEAK_POKE_CENTER_BILL
	iffalse_jumpopenedtext .HereText
	jumpthisopenedtext

	text "Oh… Never mind then."
	done

.QuestionText:
	text "Do you know who Bill is?"
	done

.HereText:
	text "Then go talk to him! He's right"
	line "by the counter!"
	done

EcruteakPokeCenter1FCooltrainerFText:
	text "Morty, the Gym Leader, is"
	line "soooo cool."

	para "His #mon are really"
	line "tough too."
	done

EcruteakPokeCenter1FGymGuyText:
	text "Lake of Rage…"

	para "The appearance of a Gyarados"
	line "swarm…"

	para "I smell a conspiracy. I know it!"
	done
