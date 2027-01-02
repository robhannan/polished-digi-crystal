OptionsDescriptions:
	table_width 2
	dw .TextSpeed
	dw .TextAutoscroll
	dw .Frame
	dw .Typeface
	dw .Keyboard
	dw .Sound
	dw .BattleEffects
	dw .BattleStyle
	dw .Nicknames
	dw .RunningShoes
	dw .TurningSpeed
	dw .ClockFormat
	dw .PokedexUnits
	assert_table_length NUM_OPTIONS

.TextSpeed:
	text "How fast text is displayed."
	prompt

.TextAutoscroll:
	text "Auto-advance text by holding"
	line "down some button(s)."
	prompt

.Frame:
	text "The frame around most text"
	line "boxes."
	prompt

.Typeface:
	text "The font used for ordinary text."
	prompt

.Keyboard:
	text "The keyboard layout for"
	line "entering names and mail."
	prompt

.Sound:
	text "Audio output: mono (one channel)"
	line "or stereo (two, left and right)."
	prompt

.BattleEffects:
	text "Move and status animations."
	prompt

.BattleStyle:
	text "After you KO an opponent:"

	para "Set: just sends out the next"
	line "foe."

	para "Switch: tells you the next foe,"
	line "then lets you switch."

	para "Predict: lets you switch without"
	line "naming the foe."
	prompt

.Nicknames:
	text "Whether to give nicknames to"
	line "new #mon."
	prompt

.RunningShoes:
	text "Hold B to run if Running Shoes"
	line "are Off, or to walk if they are"
	cont "On."
	prompt

.TurningSpeed:
	text "How fast you can change"
	line "direction in the overworld."
	prompt

.ClockFormat:
	text "The clock display format:"
	line "12-hour has AM/PM."
	prompt

.PokedexUnits:
	text "Digivice height and weight units:"

	para "Imperial: feet, inches and"
	line "pounds."

	para "Metric: meters and kilograms."
	prompt

OptionsDoneDescription:
	text "Save options and exit the menu."
	prompt
