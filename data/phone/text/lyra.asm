LyraPhoneGreetingText_Morn:
	text "Oh, <PLAYER>! Good morning!"
	line "It's so nice to get your mail!"
	prompt

LyraPhoneGreetingText_Day:
	text "Oh, <PLAYER>! It's so nice to"
	line "get your mail!"
	prompt

LyraPhoneGreetingText_Eve:
	text "Oh, <PLAYER>! Good evening!"
	line "It's so nice to get your mail!"
	prompt

LyraPhoneGreetingText_Nite:
	text "<PLAYER>! You're still up? So"
	line "am I!"
	prompt

LyraPhoneLandmarkText:
	text "So you're writing from"
	line ""
	text_ram wStringBuffer4
	text "?"
	prompt

LyraPhoneKantoText:
	text "You're all the way over"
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
	text "Digi-eggs don't learn moves!"
	line "…Do they?"
	prompt

LyraPhoneEndText:
	text "Anyway… So nice to catch up"
	line "with you, <PLAYER>."

	para "Write to me again sometime!"
	done

LyraPhoneSpecialText_YellowForest:
	text "Hi, <PLAYER>! It's Lyra. How"
	line "are you?"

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
	text "<PLAYER>! Hi! It's Lyra!"

	para "I just got my first Gym Badge!"

	para "Yolei's Hawkmon is strong, but"
	line "mine beat him!"

	para "I just had to tell you,"
	line "<PLAYER>."

	para "And I heard that you got your"
	line "first Badge in Kanto!"

	para "Let's both keep on winning"
	line "Badges."

	para "I'll see you at the League!"
	done

LyraPhoneSpecialText_LyrasEgg:
	text "<PLAYER>! Hi! It's Lyra!"

	para "Are you doing well against"
	line "Kanto's Chosen Children?"

	para "I'm sure you are!"

	para "Guess what!"

	para "I left my "
	text_ram wStringBuffer4
	line "at the Day-Care with Grandma"

	para "and Grandpa, and they found"
	line "a Digi-egg!"

	para "Isn't that neat?"

	para "I'm raising a full party of"
	line "#mon, so, um,"

	para "if you'd like to have it…"

	para "That is… Anyway, I left the"
	line "Digi-egg at the Day-Care if you"
	cont "want it!"

	para "I know you'll take good care of"
	line "it, <PLAYER>."

	para "Bye-bye!"
	done
