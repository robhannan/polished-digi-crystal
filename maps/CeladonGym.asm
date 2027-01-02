CeladonGym_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 17, CELADON_CITY, 8
	warp_event  5, 17, CELADON_CITY, 8

	def_coord_events

	def_bg_events
	bg_event  3, 15, BGEVENT_READ, CeladonGymStatue
	bg_event  6, 15, BGEVENT_READ, CeladonGymStatue

	def_object_events
	object_event  5,  3, SPRITE_ERIKA, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CeladonGymErikaScript, -1
	object_event  7,  8, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerLassMichelle, -1
	object_event  2,  8, SPRITE_PICNICKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerPicnickerTanya, -1
	object_event  3,  5, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerBeautyJulia, -1
	object_event  6,  5, SPRITE_AROMA_LADY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerAroma_ladyDahlia, -1
	object_event  4, 10, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerTwinsJoandzoe1, -1
	object_event  5, 10, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerTwinsJoandzoe2, -1

CeladonGymErikaScript:
	faceplayer
	opentext
	checkflag ENGINE_RAINBOWBADGE
	iftruefwd .FightDone
	writetext ErikaBeforeBattleText
	waitbutton
	closetext
	winlosstext ErikaBeatenText, 0
	loadtrainer ERIKA, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_ERIKA
	setevent EVENT_BEAT_LASS_MICHELLE
	setevent EVENT_BEAT_PICNICKER_TANYA
	setevent EVENT_BEAT_BEAUTY_JULIA
	setevent EVENT_BEAT_AROMA_LADY_DAHLIA
	setevent EVENT_BEAT_TWINS_JO_AND_ZOE
	opentext
	setflag ENGINE_RAINBOWBADGE
	verbosegivekeyitem CREST_SINCERITY
	callstd kantopostgymevents
.FightDone:
	checkevent EVENT_GOT_TM19_GIGA_DRAIN
	iftrue_jumpopenedtext ErikaAfterBattleText
	writetext ErikaExplainTMText
	promptbutton
	verbosegivetmhm TM_GIGA_DRAIN
	setevent EVENT_GOT_TM19_GIGA_DRAIN
	jumpthisopenedtext

	text "It's Giga Drain!"

	para "It drains half the damage it"
	line "does to heal your #mon."

	para "It's like a spa day in the middle"
	line "of a battle!"
	done

GenericTrainerLassMichelle:
	generictrainer LASS, MICHELLE, EVENT_BEAT_LASS_MICHELLE, LassMichelleSeenText, LassMichelleBeatenText

	text "I just got careless, that's all!"
	done

GenericTrainerPicnickerTanya:
	generictrainer PICNICKER, TANYA, EVENT_BEAT_PICNICKER_TANYA, PicnickerTanyaSeenText, PicnickerTanyaBeatenText

	text "Oh, look at all your Badges. No"
	line "wonder I couldn't win!"
	done

GenericTrainerBeautyJulia:
	generictrainer BEAUTY, JULIA, EVENT_BEAT_BEAUTY_JULIA, BeautyJuliaSeenText, BeautyJuliaBeatenText

	text "How do I go about becoming as"
	line "stylish as Mimi?"
	done

GenericTrainerAroma_ladyDahlia:
	generictrainer AROMA_LADY, DAHLIA, EVENT_BEAT_AROMA_LADY_DAHLIA, Aroma_ladyDahliaSeenText, Aroma_ladyDahliaBeatenText

	text "Ogremon releases a foul"
	line "fragrance,"

	para "but Mimi told it so to its face."
	line "It takes baths now!"
	done

GenericTrainerTwinsJoandzoe1:
	generictrainer TWINS, JOANDZOE1, EVENT_BEAT_TWINS_JO_AND_ZOE, TwinsJoandzoe1SeenText, TwinsJoandzoe1BeatenText

	text "Mimi will get you back for us!"
	done

GenericTrainerTwinsJoandzoe2:
	generictrainer TWINS, JOANDZOE2, EVENT_BEAT_TWINS_JO_AND_ZOE, TwinsJoandzoe2SeenText, TwinsJoandzoe2BeatenText

	text "Mimi is much, much stronger!"
	done

CeladonGymStatue:
	gettrainername ERIKA, 1, STRING_BUFFER_4
	checkflag ENGINE_RAINBOWBADGE
	iftruefwd .Beaten
	jumpstd gymstatue1
.Beaten:
	jumpstd gymstatue2

ErikaBeforeBattleText:
	text "Mimi: Hi there! Welcome to my"
	line "Gym! Isn't it pretty?"

	para "I'm Mimi, the Chosen Child"
	line "of the Celadon Gym."

	para "You came all the way from"
	line "Johto? Wow! Your shoes must"

	para "be ruined!"

	para "I'll be honest with you. I hate"
	line "getting dirty, and I hate losing"

	para "even more."

	para "So Palmon and I are going to"
	line "win this, OK?"
	done

ErikaBeatenText:
	text "Mimi: Aww, no fair! I really"
	line "wanted to win!"

	para "But you were great. I mean it!"
	line "You get the Crest of Sincerity."
	done

ErikaExplainTMText:
	text "Mimi: With that Crest, Palmon"
	line "and its kin can Warp Digivolve"

	para "to Rosemon."

	para "Isn't that the prettiest thing"
	line "ever? Oh, and have this TM too!"
	done


ErikaAfterBattleText:
	text "Mimi: I cried a little after you"
	line "left. But then I felt better!"

	para "You should always say how you"
	line "feel. That's my secret."
	done

LassMichelleSeenText:
	text "Do you think a girls-only Gym"
	line "is rare?"
	done

LassMichelleBeatenText:
	text "Oh, bleah!"
	done

PicnickerTanyaSeenText:
	text "Oh, a battle? That's kind of"
	line "scary, but OK!"
	done

PicnickerTanyaBeatenText:
	text "Oh, that's it?"
	done

BeautyJuliaSeenText:
	text "Were you looking at these"
	line "flowers or at me?"
	done

BeautyJuliaBeatenText:
	text "How annoying!"
	done

Aroma_ladyDahliaSeenText:
	text "There is an intriguing scent"
	line "around you…"
	done

Aroma_ladyDahliaBeatenText:
	text "The foul scent of defeat…"
	done

TwinsJoandzoe1SeenText:
	text "We'll show you #mon moves"
	line "that Mimi taught us!"
	done

TwinsJoandzoe1BeatenText:
	text "Oh… We lost…"
	done

TwinsJoandzoe2SeenText:
	text "We're going to protect Mimi!"
	done

TwinsJoandzoe2BeatenText:
	text "We couldn't win…"
	done
