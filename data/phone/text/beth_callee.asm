BethAnswerPhoneText:
	text "Hello, this is"
	line ""
	text_ram wStringBuffer3
	text "."
	para "Oh, <PLAYER>."
	line "Good morning."
	para ""
	done

BethAnswerPhoneDayText:
	text "Hello, this is"
	line ""
	text_ram wStringBuffer3
	text "."

	para "Oh. Hi, <PLAYER>."
	done

BethAnswerPhoneNiteText:
	text "Hello, this is"
	line ""
	text_ram wStringBuffer3
	text "."

	para "Oh, <PLAYER>."
	line "Good evening."
	done

BethGreetText:
	text "Good morning, <PLAYER>!"

	para "This is "
	text_ram wStringBuffer3
	text "."
	line "Were you sleeping?"
	done

BethGreetDayText:
	text "<PLAYER>, hi!"
	line "This is "
	text_ram wStringBuffer3
	text "."

	para "Do you have some time?"
	done

BethGreetNiteText:
	text "Hi, <PLAYER>."
	line "Good evening."

	para "This is "
	text_ram wStringBuffer3
	text "."

	para "I hope you were awake."
	done

BethGenericText:
	text "Are you the kind of person who"
	line "goes to #mon Centers often?"

	para "I go every day. Watching out for"
	line "the health of your #mon"

	para "is a basic part of being a"
	line "#mon trainer."
	done
