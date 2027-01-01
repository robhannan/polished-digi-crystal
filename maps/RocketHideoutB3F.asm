RocketHideoutB3F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 17,  2, ROCKET_HIDEOUT_B2F, 2
	warp_event 11, 14, ROCKET_HIDEOUT_B4F, 1

	def_coord_events

	def_bg_events
	bg_event 19, 13, BGEVENT_ITEM + FULL_HEAL, EVENT_ROCKET_HIDEOUT_B3F_HIDDEN_FULL_HEAL

	def_object_events
	object_event 18,  8, SPRITE_COSPLAYER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, RocketHideoutB3FCosplayerLyric, -1
	object_event  2, 18, SPRITE_COOL_DUDE, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, RocketHideoutB3FCoolDudeDaric, -1
	itemball_event 12, 10, CARBOS, 1, EVENT_ROCKET_HIDEOUT_B3F_CARBOS
	itemball_event 18, 13, ELIXIR, 1, EVENT_ROCKET_HIDEOUT_B3F_ELIXIR

RocketHideoutB3FCosplayerLyric:
	generictrainer COSPLAYER, LYRIC, EVENT_BEAT_COSPLAYER_LYRIC, .SeenText, .BeatenText

	text "Leader Spark's energy is high!"

	para "Hope you're ready for a jolt!"
	done

.SeenText:
	text "Instinct doesn't need"
	line "calculations."

	para "We just strike fast and hard."
	done

.BeatenText:
	text "Can't keep up!"
	done

RocketHideoutB3FCoolDudeDaric:
	generictrainer COOLTRAINERM, DARIC, EVENT_BEAT_COOL_DUDE_DARIC, .SeenText, .BeatenText

	text "Leader Blanche expects no less"
	line "than maximum effort!"
	done

.SeenText:
	text "Emotion clouds judgement."

	para "Let's see if your focus is good."

	done

.BeatenText:
	text "My judgement was flawed…"
	done
