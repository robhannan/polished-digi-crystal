DanceTheatre_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  5, 15, ECRUTEAK_CITY, 8
	warp_event  6, 15, ECRUTEAK_CITY, 8

	def_coord_events

	def_bg_events
	bg_event  5,  6, BGEVENT_UP, MapDanceTheatreSignpost1Script
	bg_event  6,  6, BGEVENT_UP, MapDanceTheatreSignpost1Script

	def_object_events
	object_event  0,  2, SPRITE_KIMONO_GIRL, SPRITEMOVEDATA_SPINCOUNTERCLOCKWISE, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_GENERICTRAINER, 0, GenericTrainerKimono_girlNaoko, -1
	object_event  2,  1, SPRITE_KIMONO_GIRL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, PAL_NPC_PURPLE, OBJECTTYPE_TRAINER, 0, GenericTrainerKimono_girlSayo, -1
	object_event  6,  2, SPRITE_KIMONO_GIRL, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, PAL_NPC_BLACK, OBJECTTYPE_TRAINER, 0, GenericTrainerKimono_girlZuki, -1
	object_event  9,  1, SPRITE_KIMONO_GIRL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 0, GenericTrainerKimono_girlKuni, -1
	object_event 11,  2, SPRITE_KIMONO_GIRL, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, PAL_NPC_YELLOW, OBJECTTYPE_TRAINER, 0, GenericTrainerKimono_girlMiki, -1
	object_event  7, 12, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, DanceTheaterSurfGuy, -1
	pokemon_event  6, 10, APOCALYMON, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_LITEGRAY_BLACK, RhydonText, -1
	object_event 10, 12, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, DanceTheatreCooltrainerMText, -1
	object_event  3,  6, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, DanceTheatreGrannyText, -1
	object_event  1, 10, SPRITE_LADY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, DanceTheatreLadyText, -1

GenericTrainerKimono_girlNaoko:
	assert !DEF(TRAINERPAL_NAOKO) ; the default TRAINERPAL_KIMONO_GIRL is hers
	generictrainer KIMONO_GIRL, NAOKO, EVENT_BEAT_KIMONO_GIRL_NAOKO, Kimono_girlNaokoSeenText, Kimono_girlNaokoBeatenText

	text "I enjoyed that bout. I would like"
	line "to see you again."
	done

GenericTrainerKimono_girlSayo:
	trainer KIMONO_GIRL, SAYO, EVENT_BEAT_KIMONO_GIRL_SAYO, Kimono_girlSayoSeenText, Kimono_girlSayoBeatenText, 0, .Script, TRAINERPAL_SAYO

.Script:
	endifjustbattled
	jumpthistextfaceplayer

	text "Rhythm is important for both"
	line "dancing and #mon."
	done

GenericTrainerKimono_girlZuki:
	trainer KIMONO_GIRL, ZUKI, EVENT_BEAT_KIMONO_GIRL_ZUKI, Kimono_girlZukiSeenText, Kimono_girlZukiBeatenText, 0, .Script, TRAINERPAL_ZUKI

.Script:
	endifjustbattled
	jumpthistextfaceplayer

	text "I put a different flower in my"
	line "barrette every month."
	done

GenericTrainerKimono_girlKuni:
	trainer KIMONO_GIRL, KUNI, EVENT_BEAT_KIMONO_GIRL_KUNI, Kimono_girlKuniSeenText, Kimono_girlKuniBeatenText, 0, .Script, TRAINERPAL_KUNI

.Script:
	endifjustbattled
	jumpthistextfaceplayer

	text "I trained a lot, so I thought I"
	line "was a capable trainer."

	para "I guess I'm not."
	done

GenericTrainerKimono_girlMiki:
	trainer KIMONO_GIRL, MIKI, EVENT_BEAT_KIMONO_GIRL_MIKI, Kimono_girlMikiSeenText, Kimono_girlMikiBeatenText, 0, .Script, TRAINERPAL_MIKI

.Script:
	endifjustbattled
	jumpthistextfaceplayer

	text "I can keep dancing because"
	line "there are people"

	para "who enjoy what I do."

	para "My #mon keep my spirits"
	line "up too."
	done

DanceTheaterSurfGuy:
	faceplayer
	opentext
	writetext SurfGuyNeverLeftAScratchText
	promptbutton
	checkevent EVENT_GOT_HM03_SURF
	iftrue_jumpopenedtext SurfGuyElegantKimonoGirlsText
	checkevent EVENT_BEAT_KIMONO_GIRL_NAOKO
	iffalsefwd .KimonoGirlsUndefeated
	checkevent EVENT_BEAT_KIMONO_GIRL_SAYO
	iffalsefwd .KimonoGirlsUndefeated
	checkevent EVENT_BEAT_KIMONO_GIRL_ZUKI
	iffalsefwd .KimonoGirlsUndefeated
	checkevent EVENT_BEAT_KIMONO_GIRL_KUNI
	iffalsefwd .KimonoGirlsUndefeated
	checkevent EVENT_BEAT_KIMONO_GIRL_MIKI
	iffalsefwd .KimonoGirlsUndefeated
	writetext SurfGuyLikeADanceText
	promptbutton
	verbosegivetmhm HM_SURF
	setevent EVENT_GOT_HM03_SURF
	jumpthisopenedtext

	text "That's Surf."

	para "It's a move that lets #mon"
	line "swim across water."
	done

.KimonoGirlsUndefeated:
	jumpthisopenedtext

	text "Kiddo!"

	para "If you can defeat all the Kimono"
	line "Girls, I'll give you a gift."
	done

MapDanceTheatreSignpost1Script:
	jumpthistext

	text "It's a fancy panel that's"
	line "decorated with flowers."
	done

Kimono_girlNaokoSeenText:
	text "You have lovely #mon. May I"
	line "see them in battle?"
	done

Kimono_girlNaokoBeatenText:
	text "Oh, you are very strong."
	done

Kimono_girlSayoSeenText:
	text "I always dance with my #mon."

	para "Of course, I also train them."
	done

Kimono_girlSayoBeatenText:
	text "Oh, so close!"
	line "I almost had you."
	done

Kimono_girlZukiSeenText:
	text "Isn't my barrette pretty?"

	para "Oh. A #mon battle?"
	done

Kimono_girlZukiBeatenText:
	text "I don't have any #mon left…"
	done

Kimono_girlKuniSeenText:
	text "Oh, you're a cute trainer. Would"
	line "you like to battle?"
	done

Kimono_girlKuniBeatenText:
	text "You're stronger than you look."
	done

Kimono_girlMikiSeenText:
	text "Do you like my dancing? I'm"
	line "good at #mon too."
	done

Kimono_girlMikiBeatenText:
	text "Ooh, you're good at #mon too."
	done

SurfGuyNeverLeftAScratchText:
	text "Not only are the Kimono Girls"
	line "great dancers,"

	para "they're also skilled at #mon."

	para "I always challenge them, but"
	line "I've never even left a scratch…"
	done

SurfGuyLikeADanceText:
	text "The way you battled, it was like"
	line "watching a dance."

	para "It was a rare treat to see!"

	para "I want you to have this. Don't"
	line "worry--take it!"
	done

SurfGuyElegantKimonoGirlsText:
	text "I wish my #mon were as"
	line "elegant as the Kimono Girls."
	done

RhydonText:
	text "Apocalymon: Gugooh gugogooh!"
	done

DanceTheatreCooltrainerMText:
	text "That man's always with"
	line "his Apocalymon."

	para "Says he wants a #mon that"
	line "can Surf and dance."

	para "Is he trying to make a"
	line "synchronized swimming #mon?"
	done

DanceTheatreGrannyText:
	text "The Kimono Girls are so"
	line "beautiful…"

	para "But they have to go through"
	line "rigorous training."

	para "And they have to learn"

	para "to follow customs before"
	line "appearing in public."

	para "But if you love something,"
	line "anything is possible."
	done

DanceTheatreLadyText:
	text "Eevee can Digivolve into"
	line "Leafeon, Glaceon, or Sylveon,"

	para "but I don't see any of"
	line "them here."

	para "I wonder if the Kimono Girls"

	para "who use them are somewhere"
	line "else?"
	done
