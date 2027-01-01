LyraPhoneGreetingText_Morn:
	text "Oh, <PLAYER>!"
	line "Good morning!"
	prompt

LyraPhoneGreetingText_Day:
	text "Oh, <PLAYER>!"
	line "How are you?"
	prompt

LyraPhoneGreetingText_Eve:
	text "Oh, <PLAYER>!"
	line "Good evening!"
	prompt

LyraPhoneGreetingText_Nite:
	text "…<PLAYER>!"
	line "Good evening! You're up late."
	prompt

LyraPhoneLandmarkText:
	text "Where are you now?"
	line ""
	text_ram wStringBuffer4
	text "?"
	prompt

LyraPhoneKantoText:
	text "So you're all the way over"
	line "in Kanto!"
	prompt

LyraPhoneIslandsText:
	text "You're exploring a tropical"
	line "island…"

	para "I'm jealous, <PLAYER>!"
	prompt

LyraPhoneJohtoText_Generic:
	text "Tell me all about it later, OK?"
	prompt

LyraPhoneNextMoveQuestionText:
	text "So, <PLAYER>…"

	para "Want me to tell you when your"
	line "#mon will"

	para "learn its next move?"
	done

LyraPhoneNextMoveRefusedText:
	text "Haha, I won't spoil it, then!"
	prompt

LyraPhoneNextMoveLevelText:
	text_ram wStringBuffer3
	text " learns its"
	line "next move at level "
	text_decimal hScriptVar, 1, 3
	text ":"
	cont ""
	text_ram wStringBuffer1
	text "!"
	prompt

LyraPhoneNoNextMoveText:
	text_ram wStringBuffer3
	text " won't learn"
	line "any more moves just"

	para "by leveling up."
	prompt

LyraPhoneNoEggMovesText:
	text "Eggs don't learn moves!"
	line "…Do they?"
	prompt

LyraPhoneEndText:
	text "Anyway… So nice to catch up"
	line "with you, <PLAYER>."

	para "Call me again sometime!"
	done

LyraPhoneSpecialText_YellowForest:
	text "Hi, <PLAYER>!"
	line "How are you?"

	para "Have you been to see"
	line "Yellow Forest?"

	para "I was going to visit,"

	para "but I heard Team Rocket was up"
	line "to something there."

	para "I don't want to get mixed up"
	line "in that!"

	para "You've faced Team Rocket"
	line "before, haven't you, <PLAYER>?"

	para "That's so brave of you!"

	para "Anyway, good luck on your"
	line "journey!"
	done

LyraPhoneSpecialText_FirstBadge:
	text "<PLAYER>! Hi!"

	para "I just got my first Gym Badge!"

	para "Falkner's Pegasusmon is strong,"
	line "but mine beat him!"

	para "I just had to tell you,"
	line "<PLAYER>."

	para "Oh, you got your first Badge in"
	line "Kanto? Good going!"

	para "Let's both keep on winning"
	line "Badges."

	para "I'll see you at the League!"
	done

LyraPhoneSpecialText_LyrasEgg:
	text "<PLAYER>! Hi!"

	para "Are you doing well against"
	line "Kanto's Gym Leaders?"

	para "I'm sure you are!"

	para "Listen, listen!"

	para "I left my "
	text_ram wStringBuffer4
	line "at the Day-Care with Grandma"

	para "and Grandpa, and they found"
	line "an Egg!"

	para "Isn't that neat?"

	para "I'm raising a full party of"
	line "#mon, so, um,"

	para "if you'd like to have it…"

	para "That is… Anyway, I left the Egg"
	line "at the Day-Care if you want it!"

	para "I know you'll take good care of"
	line "it, <PLAYER>."

	para "Bye-bye!"
	done
