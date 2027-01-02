MrPokemonsHouse_MapScriptHeader:
	def_scene_scripts
	scene_script MrPokemonsHouseMeetMrPokemonScene, SCENE_MRPOKEMONSHOUSE_MEET_MR_POKEMON
	scene_const SCENE_MRPOKEMONSHOUSE_NOOP

	def_callbacks

	def_warp_events
	warp_event  2,  7, ROUTE_30, 2
	warp_event  3,  7, ROUTE_30, 2

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_JUMPTEXT, MrPokemonsHouse_ForeignMagazinesText
	bg_event  1,  1, BGEVENT_JUMPTEXT, MrPokemonsHouse_ForeignMagazinesText
	bg_event  6,  1, BGEVENT_JUMPTEXT, MrPokemonsHouse_BrokenComputerText
	bg_event  7,  1, BGEVENT_JUMPTEXT, MrPokemonsHouse_BrokenComputerText
	bg_event  6,  4, BGEVENT_JUMPTEXT, MrPokemonsHouse_StrangeCoinsText
	bg_event  3,  1, BGEVENT_READ, MrPokemonsHouse_CabinetScript

	def_object_events
	object_event  3,  5, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, MrPokemonsHouse_MrPokemonScript, -1
	object_event  6,  5, SPRITE_OAK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_MR_POKEMONS_HOUSE_OAK
	object_event  4,  4, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_GOT_POKEDEX_FROM_OAK

	object_const_def
	const MRPOKEMONSHOUSE_GENTLEMAN
	const MRPOKEMONSHOUSE_OAK
	const MRPOKEMONSHOUSE_POKEDEX

MrPokemonsHouseMeetMrPokemonScene:
	sdefer .MrPokemonEvent
	end

.MrPokemonEvent:
	showemote EMOTE_SHOCK, MRPOKEMONSHOUSE_GENTLEMAN, 15
	turnobject MRPOKEMONSHOUSE_GENTLEMAN, DOWN
	showtext MrPokemonIntroText1
	applymovement PLAYER, MrPokemonsHouse_PlayerWalksToMrPokemon
	opentext
	writetext MrPokemonIntroText2
	promptbutton
	waitsfx
	verbosegivekeyitem MYSTERY_EGG
	setevent EVENT_GOT_MYSTERY_EGG_FROM_MR_POKEMON
	blackoutmod CHERRYGROVE_CITY
if !DEF(DEBUG)
	writetext MrPokemonIntroText3
	promptbutton
	turnobject MRPOKEMONSHOUSE_GENTLEMAN, RIGHT
	writetext MrPokemonIntroText4
	promptbutton
	turnobject MRPOKEMONSHOUSE_GENTLEMAN, DOWN
	turnobject MRPOKEMONSHOUSE_OAK, LEFT
	writetext MrPokemonIntroText5
	waitbutton
endc
	closetext
	sjumpfwd MrPokemonsHouse_OakScript

MrPokemonsHouse_MrPokemonScript:
	faceplayer
	opentext
	checkkeyitem RED_SCALE
	iftruefwd .RedScale
	checkitem ODD_SOUVENIR
	iftrue_jumpopenedtext MrPokemonText_OddSouvenir
	checkevent EVENT_GAVE_MYSTERY_EGG_TO_ELM
	iftrue_jumpopenedtext MrPokemonText_AlwaysNewDiscoveries
	jumpopenedtext MrPokemonText_ImDependingOnYou

.RedScale:
	writetext MrPokemonText_GimmeTheScale
	yesorno
	iffalse_jumpopenedtext MrPokemonText_Disappointed
	special SpecialGiveShinyDitto
	iffalse_jumpopenedtext MrPokemonText_PartyAndBoxFull
	writetext MrPokemonText_GotShinyDitto
	playsound SFX_KEY_ITEM
	waitsfx
	ifequalfwd 1, .in_party
	special Special_CurBoxFullCheck
	iffalsefwd .BoxNotFull
	farwritetext _CurBoxFullText
.BoxNotFull
	special GetCurBoxName
	writetext MrPokemonText_SentToPC
	promptbutton
.in_party
	takekeyitem RED_SCALE
	setevent EVENT_TRADED_RED_SCALE
	jumpopenedtext MrPokemonText_AlwaysNewDiscoveries

MrPokemonsHouse_OakScript:
	playmusic MUSIC_PROF_OAK
	applymovement MRPOKEMONSHOUSE_OAK, MrPokemonsHouse_OakWalksToPlayer
	turnobject PLAYER, RIGHT
	showtext MrPokemonsHouse_OakText1
	turnobject MRPOKEMONSHOUSE_OAK, UP
	pause 10
	applymovement MRPOKEMONSHOUSE_POKEDEX, MrPokemonsHouse_OakTakesPokedex
	disappear MRPOKEMONSHOUSE_POKEDEX
	pause 10
	turnobject MRPOKEMONSHOUSE_OAK, LEFT
	pause 10
	opentext
	givespecialitem POKEDEX
	setflag ENGINE_POKEDEX
	writetext MrPokemonsHouse_OakText2
	waitbutton
	closetext
	turnobject PLAYER, DOWN
	applymovement MRPOKEMONSHOUSE_OAK, MrPokemonsHouse_OakExits
	playsound SFX_EXIT_BUILDING
	disappear MRPOKEMONSHOUSE_OAK
	waitsfx
	special RestartMapMusic
	pause 15
	turnobject PLAYER, UP
	showtext MrPokemonsHouse_MrPokemonHealText
	special Special_FadeBlackQuickly
	special Special_ReloadSpritesNoPalettes
	playmusic MUSIC_HEAL
	special HealParty
	pause 60
	special Special_FadeInQuickly
	special RestartMapMusic
	showtext MrPokemonText_ImDependingOnYou
	setevent EVENT_RIVAL_NEW_BARK_TOWN
	setevent EVENT_PLAYERS_HOUSE_1F_NEIGHBOR
	clearevent EVENT_PLAYERS_NEIGHBORS_HOUSE_NEIGHBOR
	setscene SCENE_MRPOKEMONSHOUSE_NOOP
	setmapscene CHERRYGROVE_CITY, SCENE_CHERRYGROVECITY_MEET_RIVAL
	setmapscene ELMS_LAB, SCENE_ELMSLAB_MEET_OFFICER
	specialphonecall SPECIALCALL_ROBBED
	clearevent EVENT_COP_IN_ELMS_LAB
	checkevent EVENT_GOT_BUKAMON_FROM_ELM
	iftruefwd .RivalTakesTanemon
	checkevent EVENT_GOT_TANEMON_FROM_ELM
	iftruefwd .RivalTakesKoromon
	setevent EVENT_BUKAMON_POKEBALL_IN_ELMS_LAB
	end

.RivalTakesTanemon:
	setevent EVENT_TANEMON_POKEBALL_IN_ELMS_LAB
	end

.RivalTakesKoromon:
	setevent EVENT_KOROMON_POKEBALL_IN_ELMS_LAB
	end

MrPokemonsHouse_CabinetScript:
	opentext
	writetext MrPokemonsHouse_CabinetText
	checkevent EVENT_TRADED_RED_SCALE
	iffalsefwd .NoRedScale
	promptbutton
	writetext MrPokemonsHouse_RedScaleCabinetText
.NoRedScale
	waitbutton
	closetext
	end

MrPokemonsHouse_PlayerWalksToMrPokemon:
	step_right
	step_up
	step_end

MrPokemonsHouse_OakWalksToPlayer:
	step_down
	step_left
	step_left
	step_end

MrPokemonsHouse_OakTakesPokedex:
	fix_facing
	slide_step_down
	remove_fixed_facing
	step_end

MrPokemonsHouse_OakExits:
	step_down
	step_left
	turn_head_down
	step_sleep_2
	step_end

MrPokemonIntroText1:
	text "Hello, hello! You must"
	line "be <PLAYER>."

	para "Prof.Elm said that you"
	line "would visit."
	done

MrPokemonIntroText2:
	text "This is what I want Prof.Elm"
	line "to examine."
	done

MrPokemonIntroText3:
	text "I know a couple who run a"
	line "#mon Day-Care service."

	para "They gave me that Digi-egg."

	para "I was intrigued, so I sent mail"
	line "to Prof.Elm."

	para "For #mon Digivolution,"
	line "Prof.Elm is the authority."
	done

MrPokemonIntroText4:
	text "Even Prof.Oak here recognizes"
	line "that."
	done

MrPokemonIntroText5:
	text "If my assumption is correct,"
	line "Prof. Elm will know it."
	done

MrPokemonsHouse_MrPokemonHealText:
	text "You are returning to Prof.Elm?"

	para "Here. Your #mon should have"
	line "some rest."
	done

MrPokemonText_OddSouvenir:
	text "Oh! That souvenir!"

	para "I got one of those on my trip to"
	line "the Orange Islands."

	para "I saw some oddly-formed"
	line "#mon there too!"

	para "Hmm… I wonder…"

	para "Is there a connection between"
	line "that souvenir"

	para "and those unusual forms"
	line "of #mon?"
	done

MrPokemonText_ImDependingOnYou:
	text "I'm depending on you!"
	done

MrPokemonText_AlwaysNewDiscoveries:
	text "Life is delightful! Always, new"
	line "discoveries to be made!"
	done

MrPokemonsHouse_OakText1:
	text "Oak: Aha! So you're <PLAYER>!"

if !DEF(DEBUG)
	para "I'm Oak! A #mon researcher."

	para "I was just visiting my old"
	line "friend Mr.#mon."

	para "I heard you were running an"
	line "errand for Prof.Elm,"

	para "so I waited here."

	para "Oh! What's this?"
	line "A rare #mon!"

	para "Let's see…"

	para "Hm, I see!"

	para "I understand why Prof.Elm gave"
	line "you a #mon for this errand."

	para "To researchers like Prof.Elm and"
	line "I, #mon are our friends."

	para "He saw that you would treat"
	line "your #mon with love and care."

	para "…Ah!"

	para "You seem to be dependable."

	para "How would you like to help"
	line "me out?"

	para "See? This is the latest version"
	line "of the Digivice."

	para "It automatically records data on"
	line "#mon you've seen or caught."

	para "It's a hi-tech encyclopedia!"
endc
	done

MrPokemonsHouse_OakText2:
	text "Go meet many kinds of #mon"
	line "and complete that Digivice!"

if !DEF(DEBUG)
	para "But I've stayed too long."

	para "I have to get to Goldenrod for"
	line "my usual radio show."

	para "<PLAYER>, I'm counting on you!"
endc
	done

MrPokemonText_GimmeTheScale:
	text "Hm? That Scale! What's that?"
	line "A red Gyarados?"

	para "It must have kept its coloration"
	line "as a Swimmon!"

	para "That could be one of a kind!"
	line "I, I want it…"

	para "<PLAYER>, would you care to"
	line "trade it?"

	para "I can offer you a rare #mon."
	done

MrPokemonText_GotShinyDitto:
	text "<PLAYER> received a #mon."
	done

MrPokemonText_SentToPC:
	text "The #mon was sent to"
	line ""
	text_ram wStringBuffer1
	text "."
	done

MrPokemonText_PartyAndBoxFull:
	text "You don't have any room for"
	line "this, even in your Box!"
	done

MrPokemonText_Disappointed:
	text "That's disappointing. That"
	line "happens to be very rare."
	done

MrPokemonsHouse_ForeignMagazinesText:
	text "It's packed with foreign"
	line "magazines."

	para "Can't even read their titles…"
	done

MrPokemonsHouse_BrokenComputerText:
	text "It's a big computer. Hmm."
	line "It's broken."
	done

MrPokemonsHouse_StrangeCoinsText:
	text "A whole pile of strange coins!"

	para "Maybe they're from another"
	line "country…"
	done

MrPokemonsHouse_CabinetText:
	text "A collection of rare curiosities"
	line "from all over!"
	done

MrPokemonsHouse_RedScaleCabinetText:
	text "One of them is the shiny"
	line "Red Scale!"
	done
