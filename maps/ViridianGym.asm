ViridianGym_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  6, 43, VIRIDIAN_CITY, 1
	warp_event  7, 43, VIRIDIAN_CITY, 1

	def_coord_events

	def_bg_events
	bg_event  4, 41, BGEVENT_READ, ViridianGymStatue
	bg_event  9, 41, BGEVENT_READ, ViridianGymStatue

	def_object_events
	object_event  7,  2, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianGymBlueScript, EVENT_VIRIDIAN_GYM_BLUE
	object_event  8, 41, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ViridianGymGuyScript, EVENT_VIRIDIAN_GYM_BLUE
	object_event  7, 33, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerAceDuoAraandbela1, -1
	object_event  6, 33, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerAceDuoAraandbela2, -1
	object_event  3, 32, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerCooltrainerfSalma, -1
	object_event  3, 18, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerCooltrainerfBonita, -1
	object_event  6,  8, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerAceDuoElanandida1, -1
	object_event  7,  8, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerAceDuoElanandida2, -1

ViridianGymBlueScript:
	faceplayer
	opentext
	checkflag ENGINE_EARTHBADGE
	iftruefwd .FightDone
	writetext LeaderBlueBeforeText
	waitbutton
	closetext
	winlosstext LeaderBlueWinText, 0
	loadtrainer BLUE, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_BLUE
	setevent EVENT_BEAT_ACE_DUO_ARA_AND_BELA
	setevent EVENT_BEAT_COOLTRAINERF_SALMA
	setevent EVENT_BEAT_COOLTRAINERF_BONITA
	setevent EVENT_BEAT_ACE_DUO_ELAN_AND_IDA
	opentext
	setflag ENGINE_EARTHBADGE
	verbosegivekeyitem CREST_COURAGE
	setevent EVENT_FINAL_BATTLE_WITH_LYRA
.FightDone:
	checkevent EVENT_GOT_TM71_STONE_EDGE
	iftrue_jumpopenedtext LeaderBlueEpilogueText
	writetext LeaderBlueAfterText
	promptbutton
	verbosegivetmhm TM_STONE_EDGE
	setevent EVENT_GOT_TM71_STONE_EDGE
	jumpthisopenedtext

	text "It contains Stone Edge."

	para "It's not only for Rock-type"
	line "#mon, got it?"

	para "With eight Crests from Kanto,"
	line "you can challenge the Elite Four"

	para "again."

	para "They won't go easy on a tamer"
	line "who beat two regions."

	para "You can practice with me at the"
	line "Fighting Dojo in Saffron City on"

	para "Wednesdays."

	para "All of the Chosen Children"
	line "show up there to train."

	para "We'll be ready for you, so don't"
	line "slack off!"
	done

ViridianGymGuyScript:
	checkevent EVENT_BEAT_BLUE
	iftrue_jumptextfaceplayer ViridianGymGuyWinText
	jumpthistextfaceplayer

	text "Yo, Champ in making!"

	para "How's it going? Looks like"
	line "you're on a roll."

	para "Tai leads this Gym, and he's the"
	line "leader of all his friends, too."

	para "He's no pushover. His partners"
	line "are Dragon, Fire and"

	para "Steel-types."

	para "Water and Ground-type moves"
	line "will serve you well."

	para "Give it everything you've got!"
	done

GenericTrainerAceDuoAraandbela1:
	generictrainer ACE_DUO, ARAANDBELA1, EVENT_BEAT_ACE_DUO_ARA_AND_BELA, AceDuoAraandbela1SeenText, AceDuoAraandbela1BeatenText

	text "Ara: Me, I should be a pretty"
	line "good practice partner…"
	done

GenericTrainerAceDuoAraandbela2:
	generictrainer ACE_DUO, ARAANDBELA2, EVENT_BEAT_ACE_DUO_ARA_AND_BELA, AceDuoAraandbela2SeenText, AceDuoAraandbela2BeatenText

	text "Bela: Our practice battles didn't"
	line "prepare us for this."
	done

GenericTrainerCooltrainerfSalma:
	generictrainer COOLTRAINERF, SALMA, EVENT_BEAT_COOLTRAINERF_SALMA, CooltrainerfSalmaSeenText, CooltrainerfSalmaBeatenText

	text "There are many Gyms in the"
	line "world, but I really like this one!"
	done

GenericTrainerCooltrainerfBonita:
	generictrainer COOLTRAINERF, BONITA, EVENT_BEAT_COOLTRAINERF_BONITA, CooltrainerfBonitaSeenText, CooltrainerfBonitaBeatenText

	text "Looks like you've still got some"
	line "energy left."
	done

GenericTrainerAceDuoElanandida1:
	generictrainer ACE_DUO, ELANANDIDA1, EVENT_BEAT_ACE_DUO_ELAN_AND_IDA, AceDuoElanandida1SeenText, AceDuoElanandida1BeatenText

	text "Elan: You're stronger than"
	line "we anticipated!"
	done

GenericTrainerAceDuoElanandida2:
	generictrainer ACE_DUO, ELANANDIDA2, EVENT_BEAT_ACE_DUO_ELAN_AND_IDA, AceDuoElanandida2SeenText, AceDuoElanandida2BeatenText

	text "Ida: If all you have is strength,"
	line "you won't do well."

	para "Strategy is also important!"
	done

ViridianGymStatue:
	gettrainername BLUE, 1, STRING_BUFFER_4
	checkflag ENGINE_EARTHBADGE
	iftruefwd .Beaten
	jumpstd gymstatue1
.Beaten:
	jumpstd gymstatue2

LeaderBlueBeforeText:
	text "Tai: Hey! You finally made it!"

	para "I wasn't in the mood at"
	line "Cinnabar, but now I'm fired up!"

	para "You beat all of my friends to"
	line "get here. Every single one!"

	para "That means it's up to me and"
	line "Agumon."

	para "I used to think courage meant"
	line "charging in without thinking."

	para "Now I know better. Courage is"
	line "what you do when you're scared,"

	para "because someone needs you to."

	para "Ready, <PLAYER>? Let's go!"
	done

LeaderBlueWinText:
	text "Tai: Whoa! You got us!"

	para "Ha! That was the best battle"
	line "I've had in years!"

	para "Here, you've earned this. It's"
	line "the Crest of Courage."
	done

LeaderBlueAfterText:
	text "Tai: With that Crest, Agumon"
	line "and its kin can Warp Digivolve"

	para "to WarGreymon."

	para "Here! Take this as well!"
	done


LeaderBlueEpilogueText:
	text "Tai: Agumon is hungry again. He"
	line "says battling you is hard work!"

	para "Come and find us at the"
	line "Fighting Dojo. We want a"

	para "rematch!"
	done


ViridianGymGuyWinText:
	text "Man, you are truly tough…"

	para "That was a heck of an"
	line "inspirational battle."

	para "It brought tears to my eyes."
	done

AceDuoAraandbela1SeenText:
	text "Ara: Come on, fight us and see"
	line "how good we are!"
	done

AceDuoAraandbela1BeatenText:
	text "Ara: We were deceived!"
	done

AceDuoAraandbela2SeenText:
	text "Bela: Come on, fight us and see"
	line "how good we are!"
	done

AceDuoAraandbela2BeatenText:
	text "Bela: We were deceived!"
	done

CooltrainerfSalmaSeenText:
	text "What do you think?"

	para "You've never seen such a"
	line "wonderful Gym, have you?"
	done

CooltrainerfSalmaBeatenText:
	text "Whatever!"
	done

CooltrainerfBonitaSeenText:
	text "Looking around the room,"
	line "doesn't it make you dizzy?"
	done

CooltrainerfBonitaBeatenText:
	text "All of my #mon…"

	para "All dizzy and fainting…"
	done

AceDuoElanandida1SeenText:
	text "Elan: All right, let's get this"
	line "fight started!"
	done

AceDuoElanandida1BeatenText:
	text "Elan: Well, this is surprising."
	done

AceDuoElanandida2SeenText:
	text "Ida: I'm Ida! Next to me is Elan!"

	para "Together, we're an Ace Duo!"
	done

AceDuoElanandida2BeatenText:
	text "Ida: Wow. You're really"
	line "something."
	done
