GoldenrodGym_MapScriptHeader:
	def_scene_scripts
	scene_const SCENE_GOLDENRODGYM_NOOP
	scene_const SCENE_GOLDENRODGYM_WHITNEY_STOPS_CRYING

	def_callbacks

	def_warp_events
	warp_event  2, 17, GOLDENROD_CITY, 1
	warp_event  3, 17, GOLDENROD_CITY, 1

	def_coord_events
	coord_event  8,  5, SCENE_GOLDENRODGYM_WHITNEY_STOPS_CRYING, WhitneyCriesScript

	def_bg_events
	bg_event  1, 15, BGEVENT_READ, GoldenrodGymStatue
	bg_event  4, 15, BGEVENT_READ, GoldenrodGymStatue

	def_object_events
	object_event  9,  6, SPRITE_CUTE_GIRL, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerSrandjrJoandcath1, -1
	object_event  8,  3, SPRITE_WHITNEY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, GoldenrodGymWhitneyScript, -1
	object_event  9, 13, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_DARK_BLUE, OBJECTTYPE_TRAINER, 4, TrainerLassCathy, -1
	object_event  9,  7, SPRITE_CUTE_GIRL, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerSrandjrJoandcath2, -1
	object_event  0,  2, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerBeautyVictoria, -1
	object_event 19,  5, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerBeautySamantha, -1
	object_event  5, 15, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, GoldenrodGymGuyScript, -1

	object_const_def
	const GOLDENRODGYM_LASS2

GoldenrodGymWhitneyScript:
	faceplayer
	checkevent EVENT_BEAT_WHITNEY
	iftruefwd .FightDone
	showtext WhitneyBeforeText
	winlosstext WhitneyShouldntBeSoSeriousText, 0
	loadtrainer WHITNEY, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_WHITNEY
	setevent EVENT_MADE_WHITNEY_CRY
	setscene SCENE_GOLDENRODGYM_WHITNEY_STOPS_CRYING
	setevent EVENT_BEAT_BEAUTY_VICTORIA
	setevent EVENT_BEAT_BEAUTY_SAMANTHA
	setevent EVENT_BEAT_LASS_CATHY
	setevent EVENT_BEAT_SR_AND_JR_JO_AND_CATH
.FightDone:
	opentext
	checkevent EVENT_MADE_WHITNEY_CRY
	iffalsefwd .StoppedCrying
	jumpthisopenedtext

	text "Waaaaah!"

	para "Waaaaah!"

	para "…Snivel, hic…"
	line "…You meanie!"
	done

.StoppedCrying:
	checkevent EVENT_GOT_TM45_ATTRACT
	iftrue_jumpopenedtext WhitneyGoodCryText
	checkflag ENGINE_PLAINBADGE
	iftruefwd .GotPlainBadge
	writetext WhitneyWhatDoYouWantText
	promptbutton
	waitsfx
	givebadge PLAINBADGE, JOHTO_REGION
.GotPlainBadge:
	writetext WhitneyPlainBadgeText
	promptbutton
	verbosegiveitem DIGIMENTAL_SINCERITY, iffalse_endtext
	writetext WhitneyPlainBadgeText2
	promptbutton
	verbosegivetmhm TM_ATTRACT
	setevent EVENT_GOT_TM45_ATTRACT
	jumpthisopenedtext

	text "It's Attract!"

	para "It makes full use of a"
	line "#mon's charm."

	para "Isn't it just perfect for a cutie"
	line "like me? ♥"
	done

TrainerLassCathy:
	trainer LASS, CATHY, EVENT_BEAT_LASS_CATHY, LassCathySeenText, LassCathyBeatenText, 0, .Script, TRAINERPAL_DARK_LASS

.Script:
	endifjustbattled
	jumpthistextfaceplayer

	text "Do my #mon think I'm cute?"
	done

WhitneyCriesScript:
	showemote EMOTE_SHOCK, GOLDENRODGYM_LASS2, 15
	applymovement GOLDENRODGYM_LASS2, JoWalksUpMovement
	turnobject PLAYER, DOWN
	showtext JoWhitneyCriesText
	applymovement GOLDENRODGYM_LASS2, JoWalksAwayMovement
	setscene SCENE_GOLDENRODGYM_NOOP
	clearevent EVENT_MADE_WHITNEY_CRY
	end

GenericTrainerSrandjrJoandcath1:
	generictrainer SR_AND_JR, JOANDCATH1, EVENT_BEAT_SR_AND_JR_JO_AND_CATH, SrandjrJoandcath1SeenText, SrandjrJoandcath1BeatenText

	text "Jo: I'm helping my junior Cath to"
	line "earn a Badge from Catherine."

	para "She's improving gradually."
	done

GenericTrainerSrandjrJoandcath2:
	generictrainer SR_AND_JR, JOANDCATH2, EVENT_BEAT_SR_AND_JR_JO_AND_CATH, SrandjrJoandcath2SeenText, SrandjrJoandcath2BeatenText

	text "Cath: I keep on losing to"
	line "Catherine. It's depressing."

	para "I'm OK! If I lose, I'll just try"
	line "harder next time!"
	done

GenericTrainerBeautyVictoria:
	generictrainer BEAUTY, VICTORIA, EVENT_BEAT_BEAUTY_VICTORIA, BeautyVictoriaSeenText, BeautyVictoriaBeatenText

	text "Wow, you must be good to beat"
	line "me! Keep it up!"
	done

GenericTrainerBeautySamantha:
	generictrainer BEAUTY, SAMANTHA, EVENT_BEAT_BEAUTY_SAMANTHA, BeautySamanthaSeenText, BeautySamanthaBeatenText

	text "I taught Gabumon moves for"
	line "taking on any type…"
	done

GoldenrodGymGuyScript:
	checkevent EVENT_BEAT_WHITNEY
	iftrue_jumptextfaceplayer GoldenrodGymGuyWinText
	jumpthistextfaceplayer

	text "Yo! Champ in making!"

	para "Catherine fills her team with"
	line "Grass-type #mon."

	para "I recommend Fire or Flying-type"
	line "moves."

	para "But be careful! Powders and"
	line "spores will stop you in your"

	para "tracks."
	done

GoldenrodGymStatue:
	gettrainername WHITNEY, 1, STRING_BUFFER_4
	checkflag ENGINE_PLAINBADGE
	iftruefwd .Beaten
	jumpstd gymstatue1
.Beaten:
	readvar VAR_BADGES
	ifgreater 10, .LyraToo
	jumpstd gymstatue2
.LyraToo
	jumpstd gymstatue3

JoWalksUpMovement:
	step_left
	turn_head_up
	step_end

JoWalksAwayMovement:
	step_right
	turn_head_left
	step_end

WhitneyBeforeText:
	text "Bonjour! I'm Catherine! I came"
	line "all the way from Paris!"

	para "Floramon and I adore the"
	line "flowers in Goldenrod."

	para "But don't think we're delicate!"
	line "Even a rose has thorns."

	para "En garde!"
	done

WhitneyShouldntBeSoSeriousText:
	text "Sob…"

	para "…Waaaaaaah!"
	line "You're mean!"

	para "You trampled all over my poor"
	line "flowers!"
	done


WhitneyWhatDoYouWantText:
	text "…Sniff…"

	para "What? What do you want?"
	line "A Badge?"

	para "Oh, right."
	line "I forgot. Here's the Plain Badge."
	done

WhitneyPlainBadgeText2:
	text "The Digimental of Sincerity! It"
	line "turns a Hawkmon into Shurimon."

	para "My own Shurimon is magnifique,"
	line "non? And this is for you too!"
	done

WhitneyPlainBadgeText:
	text "The Plain Badge lets your"
	line "#mon use Strength outside of"

	para "battle."

	para "Oh, and take this! It's a gift"
	line "from the heart."
	done

WhitneyGoodCryText:
	text "Ah, that was a good cry!"

	para "Come and visit again! Au revoir!"
	done

LassCathySeenText:
	text "Don't let my #mon's cute looks"
	line "fool you. They can whip you!"
	done

LassCathyBeatenText:
	text "Darn… I thought you were weak…"
	done

SrandjrJoandcath1SeenText:
	text "Jo: If you want to face"
	line "Catherine, you'll have to go"

	para "through me!"

	para "Cath, did that sound cool?"
	done

SrandjrJoandcath1BeatenText:
	text "Jo: Losing isn't cool at all!"
	done

SrandjrJoandcath2SeenText:
	text "Cath: I'm trying to beat"
	line "Catherine, but my senior and I"

	para "can beat you first!"
	done

SrandjrJoandcath2BeatenText:
	text "Cath: Oh, no, no, no!"
	done

JoWhitneyCriesText:
	text "Oh, no. You made Catherine cry."

	para "It's OK. She'll stop soon. She"
	line "always cries when she loses."
	done

BeautyVictoriaSeenText:
	text "Oh, you are a cute little"
	line "trainer! ♥"

	para "I like you, but I won't"
	line "hold back!"
	done

BeautyVictoriaBeatenText:
	text "Let's see… Oops, it's over?"
	done

BeautySamanthaSeenText:
	text "Give it your best shot, or I'll"
	line "take you down!"
	done

BeautySamanthaBeatenText:
	text "No! Oh, Gabumon, I'm so sorry!"
	done

GoldenrodGymGuyWinText:
	text "You won? Great! I was busy"
	line "admiring the ladies here."
	done
