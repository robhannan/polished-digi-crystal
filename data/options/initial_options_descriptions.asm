; These are in the same order as InitialOptions_CallOptionRoutine.Pointers,
; not the *_OPT bit order.
InitialOptionDescriptions:
	table_width 2
	dw .Natures
	dw .Abilities
	dw .PSS
	dw .EVs
	dw .Experience
	dw .AffectionBonus
	dw .RTC
	dw .PerfectIVs
	dw .TradedMon
	dw .EvolveInBattle
	dw .ColorVariation
	assert_table_length NUM_INITIAL_MENU_OPTIONS

.Natures:
	text "Natures raise one stat but"
	line "lower another by 10%."

	para "Introduced in Gen 3."
	prompt

.Abilities:
	text "Abilities may have effects"
	line "inside and outside of battle."

	para "Introduced in Gen 3."
	prompt

.PSS:
	text "Moves are physical or special"
	line "independently of type."

	para "Introduced in Gen 4."
	prompt

.EVs:
	assert MODERN_MAX_EV % 4 == 0
	text STRFMT("EVs boost stats by up to %d", MODERN_MAX_EV / 4) ; 252 / 4 == 63
	line "points, one per 4 EVs."

	para "You can choose to allow maxing"
	line "every stat to {d:MODERN_MAX_EV} EVs, like stat"

	para "experience did, or limit them to"
	line "a total of {d:MODERN_EV_LIMIT}."

	para "Replaced stat experience in"
	line "Gen 3."
	prompt

.Experience:
	text "The old experience gain formula,"
	line "in Gen 1 to Gen 4, was"
	cont "unscaled."

	para "The new one, in Gen 5 and"
	line "reintroduced in Gen 7, gives"

	para "more experience by defeating"
	line "higher-leveled foes, and less"
	cont "from lower-leveled ones."

	para "Experience gain can also be"
	line "turned off for a challenge, but"

	para "Exp.Candy and Rare Candy will"
	line "still work if you do so."
	prompt

.AffectionBonus:
	text "Your #mon will gain benefits"
	line "in battle when they are close"
	cont "friends with you."

	para "Introduced in Gen 6."
	prompt

.RTC:
	assert 24 % NO_RTC_SPEEDUP == 0
	text "Use the Real-Time Clock"
	line "function to track the time."

	para "If your cartridge or emulator"
	line "does not support RTC, disable"

	para "this to make each in-game day"
	line STRFMT("last %d hours.", 24 / NO_RTC_SPEEDUP) ; 24 / 6 == 4
	prompt

.PerfectIVs:
	text "Stats are calculated as if IVs"
	line "were perfect 15s, for your"
	cont "#mon and opponents'."
	prompt

.TradedMon:
	text "Traded #mon will obey you"
	line "and can be nicknamed, but"

	para "Experience Points won't be"
	line "boosted."
	prompt

.EvolveInBattle:
	text "Your #mon can Digivolve"
	line "during trainer battles."

	para "Inspired by anime battles."
	prompt

.ColorVariation:
	text "Individual #mon, both regular"
	line "and shiny, will have their colors"
	cont "subtly varied."

	para "The variation is pseudorandom,"
	line "not correlated with stat quality."

	para "Inspired by Stadium's color"
	line "variation based on nicknames."
	prompt

InitialOptionsDoneDescription:
	text "Save your choices and play the"
	line "game!"
	prompt
