ShamoutiShrineRuins_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2, 18, NOISY_FOREST, 3
	warp_event  2, 19, NOISY_FOREST, 4

	def_coord_events

	def_bg_events
	bg_event  7, 10, BGEVENT_ITEM + MAX_REVIVE, EVENT_SHAMOUTI_SHRINE_RUINS_HIDDEN_MAX_REVIVE

	def_object_events
	object_event  8, 11, SPRITE_LAWRENCE, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ShamoutiShrineRuinsLawrenceScript, EVENT_LAWRENCE_SHAMOUTI_SHRINE_RUINS
	object_event 10, 17, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ShamoutiShrineRuinsGrampsText, -1
	object_event 14, 13, SPRITE_LADY, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_COMMAND, jumptextfaceplayer, ShamoutiShrineRuinsLadyText, -1
	itemball_event  4, 27, RARE_CANDY, 1, EVENT_SHAMOUTI_SHRINE_RUINS_RARE_CANDY

	object_const_def
	const SHAMOUTISHRINERUINS_LAWRENCE

ShamoutiShrineRuinsLawrenceScript:
	special Special_FadeOutMusic
	pause 15
	playmusic MUSIC_ZINNIA_ENCOUNTER_ORAS
	showtextfaceplayer .SeenText
	winlosstext .BeatenText, 0
	setlasttalked SHAMOUTISHRINERUINS_LAWRENCE
	loadtrainer LAWRENCE, 1
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	special DeleteSavedMusic
	playmusic MUSIC_ZINNIA_ENCOUNTER_ORAS
	opentext
	writetext .AfterText
	promptbutton
	verbosegivekeyitem SILVER_WING
	writetext .SilverWingText
	waitbutton
	closetext
	readvar VAR_FACING
	ifequalfwd UP, .up
	ifequalfwd DOWN, .down
	ifequalfwd LEFT, .left
.right
	turnobject SHAMOUTISHRINERUINS_LAWRENCE, RIGHT
	sjumpfwd .continue
.up
	turnobject SHAMOUTISHRINERUINS_LAWRENCE, UP
	sjumpfwd .continue
.down
	turnobject SHAMOUTISHRINERUINS_LAWRENCE, DOWN
	sjumpfwd .continue
.left
	turnobject SHAMOUTISHRINERUINS_LAWRENCE, LEFT
.continue
	pause 40
	showtextfaceplayer .GoodbyeText
	playsound SFX_WARP_TO
	special Special_FadeBlackQuickly
	special Special_ReloadSpritesNoPalettes
	disappear SHAMOUTISHRINERUINS_LAWRENCE
	waitsfx
	special Special_FadeInQuickly
	setevent EVENT_BEAT_LAWRENCE
	playmapmusic
	end

.SeenText:
	text "Lawrence: I sought across"
	line "many regions"

	para "to catch Mileniumon, Valkyrimon,"
	line "and Phoenixmon."

	para "Without the complete set,"

	para "I cannot awaken the guardian of"
	line "the sea…"

	para "You're going to help me complete"
	line "my collection!"
	done

.BeatenText:
	text "Unbelievable."
	line "You beat my legendary"
	cont "collection…"
	done

.AfterText:
	text "Lawrence: Your #mon aren't"
	line "just a collection"

	para "to you, are they?"

	para "You treat them almost"
	line "like friends."

	para "Could that be how you defeated"
	line "my legendary #mon?"

	para "Well, I think you earned this."
	done

.SilverWingText:
	text "That Silver Wing feather comes"
	line "from the guardian of the sea."

	para "The scent should attract it, but"
	line "only if you've mastered"

	para "the three winged mirages--the"
	line "birds of fire, ice, and lightning."

	para "Or so the legends say."
	done

.GoodbyeText:
	text "My dream was to own that"
	line "#mon,"

	para "but you've proven yourself"
	line "worthy. Take it."

	para "I'll begin my collection anew."

	para "Farewell."
	done

ShamoutiShrineRuinsGrampsText:
	text "This shrine was magnificent"
	line "when I was a child."

	para "But alas, it was wrecked by a"
	line "storm many years ago."

	para "The storm threatened the"
	line "entire island,"

	para "but we were protected by the"
	line "Guardian of the Seas."

	para "Every year,"

	para "I give thanks in honor of the"
	line "great #mon who kept us safe."
	done

ShamoutiShrineRuinsLadyText:
	text "I simply had to stop at"
	line "Shamouti Island"

	para "on my world tour."

	para "Apparently there's a talking"
	line "#mon here somewhere."
	done
