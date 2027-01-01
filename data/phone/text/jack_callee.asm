JackAnswerPhoneText:
	text "Hello. This is"
	line ""
	text_ram wStringBuffer3
	text "…"

	para "Good morning, <PLAYER>!"
	done

JackAnswerPhoneDayText:
	text "Hello. This is"
	line ""
	text_ram wStringBuffer3
	text "…"

	para "How's it going, <PLAYER>?"
	done

JackAnswerPhoneNiteText:
	text "Hello. This is"
	line ""
	text_ram wStringBuffer3
	text "…"

	para "Good evening, <PLAYER>!"
	done

JackGreetText:
	text "<PLAYER>, good morning!"

	para "It's me, "
	text_ram wStringBuffer3
	text "."
	line "How are you doing?"
	done

JackGreetDayText:
	text "<PLAYER>, howdy!"

	para "It's me, "
	text_ram wStringBuffer3
	text "."
	line "Isn't it nice out?"
	done

JackGreetNiteText:
	text "<PLAYER>, good evening!"

	para "It's me, "
	text_ram wStringBuffer3
	text "."
	line "Got a minute?"
	done

JackGenericText:
	text "How are your #mon doing?"

	para "My "
	text_ram wStringBuffer4
	text " is so"
	line "curious, it's a problem."

	para "Maybe it's like me…"
	done
