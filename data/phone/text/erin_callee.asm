ErinAnswerPhoneText:
	text "Yes, this is"
	line ""
	text_ram wStringBuffer3
	text "…"

	para "Oh. Hi, <PLAYER>! Good morning!"
	done

ErinAnswerPhoneDayText:
	text "Yes, this is"
	line ""
	text_ram wStringBuffer3
	text "…"

	para "Oh, hi, <PLAYER>! Yahoo!"
	done

ErinAnswerPhoneNiteText:
	text "Yes, this is"
	line ""
	text_ram wStringBuffer3
	text "…"

	para "Oh, hi, <PLAYER>!"
	done

ErinGreetText:
	text "<PLAYER>!"

	para "It's "
	text_ram wStringBuffer3
	text "!"
	line "Good morning!"
	done

ErinGreetDayText:
	text "<PLAYER>!"

	para "It's "
	text_ram wStringBuffer3
	text "!"
	line "Working hard?"
	done

ErinGreetNiteText:
	text "<PLAYER>!"

	para "It's "
	text_ram wStringBuffer3
	text "! Were"
	line "you up?"
	done

ErinGenericText:
	text "Are you raising your #mon?"

	para "Hey, "
	text_ram wStringBuffer3
	text "'s"
	line ""
	text_ram wStringBuffer4
	text " is"
	cont "looking good!"
	done
