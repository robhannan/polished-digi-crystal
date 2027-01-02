ElmPhoneStartText:
	text "Hello, <PLAYER>!"

	para "Try not to overdo it."

	para "Be sure to heal your #mon if"
	line "they are hurt."
	done

ElmPhoneSawMrPokemonText:
	text "Hello, <PLAYER>!"

	para "So you met Mr. #mon? Great!"
	line "Come back safely!"
	done

ElmPhonePokemonStolenText:
	text "<PLAYER>, I'm very upset now."

	para "We had a #mon stolen"
	line "from here."

	para "How could anyone do that?"
	prompt

ElmPhoneCheckingEggText:
	text "Hello, <PLAYER>!"

	para "We're checking the Digi-egg now."

	para "It does appear to be a"
	line "Digi-egg."
	prompt

ElmPhoneAssistantText:
	text "Hello, <PLAYER>!"

	para "Did you see my assistant?"

	para "He's at the #mon Center in"
	line "Violet City."
	done

ElmPhoneEggUnhatchedText:
	text "Hello, <PLAYER>!"

	para "How's the Digi-egg? Has"
	line "anything changed?"

	para "If anything happens, please"
	line "write to me."
	prompt

ElmPhoneEggHatchedText:
	text "Hello, <PLAYER>!"

	para "What? The Digi-egg hatched?"
	line "Wow! What kind of #mon is it?"

	para "Please come show me now!"
	prompt

ElmPhoneDiscovery1Text:
	text "Hello, <PLAYER>!"

	para "I just made a new discovery."

	para "The time it takes for a Digi-egg"
	line "to hatch depends on the"
	cont "#mon."
	prompt

ElmPhoneDiscovery2Text:
	text "Hello, <PLAYER>!"

	para "It's still a mystery what kinds"
	line "of moves hatched #mon have."

	para "We're investigating that now."
	prompt

ElmPhonePokerusText:
	text "Hello, <PLAYER>!"

	para "I discovered an odd thing."

	para "Apparently there's something"
	line "called #rus"

	para "that infects #mon."

	para "Yes, it's like a virus, so it's"
	line "called #rus."

	para "It multiplies fast and infects"
	line "other #mon too."

	para "When infected, they seem to put"
	line "more effort into their training."

	para "Luckily, it isn't harmful."

	para "It goes away with time, so"
	line "don't worry!"
	done

ElmPhoneDisasterText:
	text "<PLAYER>! Please read this"
	line "right away! It's a disaster!"

	para "Uh, um, it's just terrible!"

	para "What should I do? It… Oh, no…"

	para "Please get back here now!"
	done

ElmPhoneEggAssistantText:
	text "Hello, <PLAYER>! We discovered"
	line "something about the Digi-egg!"

	para "My assistant is at the #mon"
	line "Center in Violet City."

	para "Could you talk to him?"
	done

ElmPhoneRocketText:
	text "<PLAYER>, how are things"
	line "going?"

	para "I'm writing because something"
	line "weird is happening"

	para "with the radio broadcasts."

	para "They were talking about"
	line "Team Rocket."

	para "<PLAYER>, do you know anything"
	line "about it?"

	para "Maybe Team Rocket has"
	line "returned."

	para "No, that just can't be true."

	para "Sorry to bug you. Take care!"
	done

ElmPhoneGiftText:
	text "Hello, <PLAYER>!"

	para "I have something here for you."

	para "Could you swing by my Lab?"

	para "See you later!"
	done

ElmPhoneEvolutionQuestionText:
	text "By the way, <PLAYER>, want to"
	line "know how your #mon"

	para "Digivolves?"
	done

ElmPhoneEvoText_None:
	text "Well, "
	text_ram wStringBuffer3
	line "doesn't Digivolve!"
	prompt

ElmPhoneEvoText_Level:
	text_ram wStringBuffer3
	text " Digivolves"
	line "when it reaches level "
	text_decimal wStringBuffer4, 1, 3
	text "."
	prompt

ElmPhoneEvoText_Item:
	text_ram wStringBuffer3
	text " Digivolves"

	para "when it's exposed to a"
	line ""
	text_ram wStringBuffer4
	text "."
	prompt

ElmPhoneEvoText_TradeNoItem:
	text_ram wStringBuffer3
	text " Digivolves"
	line "by trade,"

	para "or when exposed to a"
	line ""
	text_ram wStringBuffer4
	text "."
	prompt

ElmPhoneEvoText_TradeWithItem:
	text_ram wStringBuffer3
	text " Digivolves"
	line "by trade,"

	para "or when gaining a level with"
	line ""
	text_ram wStringBuffer4
	text " held."
	prompt

ElmPhoneEvoText_Holding:
	text_ram wStringBuffer3
	text " Digivolves"
	line "when it gains a level"

	para "while holding a"
	line ""
	text_ram wStringBuffer4
	text "."
	prompt

ElmPhoneEvoText_Holding_MornDay:
	text_ram wStringBuffer3
	text " Digivolves"
	line "when it gains a level"

	para "while holding a"
	line ""
	text_ram wStringBuffer4
	text ","

	para "but only during the morning"
	line "or day."
	prompt

ElmPhoneEvoText_Holding_EveNite:
	text_ram wStringBuffer3
	text " Digivolves"
	line "when it gains a level"

	para "while holding a"
	line ""
	text_ram wStringBuffer4
	text ","

	para "but only during the evening"
	line "or night."
	prompt

ElmPhoneEvoText_Happiness:
	text_ram wStringBuffer3
	text " Digivolves"
	line "when it's really happy!"
	prompt

ElmPhoneEvoText_Happiness_MornDay:
	text_ram wStringBuffer3
	text " Digivolves"
	line "when it's really happy,"

	para "but only during the morning"
	line "or day."
	prompt

ElmPhoneEvoText_Happiness_EveNite:
	text_ram wStringBuffer3
	text " Digivolves"
	line "when it's really happy,"

	para "but only during the evening"
	line "or night."
	prompt

ElmPhoneEvoText_Stat:
	text_ram wStringBuffer3
	text " Digivolves"
	line "at level "
	text_decimal wStringBuffer4, 1, 3
	text ","

	para "but what it Digivolves into"
	line "depends on its Attack and"

	para "Defense stats."
	prompt

ElmPhoneEvoText_Location:
	text_ram wStringBuffer3
	text " Digivolves"

	para "when it gains a level at"
	line ""
	text_ram wStringBuffer4
	text "."
	prompt

ElmPhoneEvoText_Move:
	text_ram wStringBuffer3
	text " Digivolves"
	line "when it gains a level"

	para "while it knows how to"
	line "use "
	text_ram wStringBuffer4
	text "."
	prompt

ElmPhoneEvoText_Crit:
	text_ram wStringBuffer3
	text " Digivolves"
	line "after it lands three critical"

	para "hits in one battle."
	prompt

ElmPhoneEvoText_Party:
	text_ram wStringBuffer3
	text " Digivolves"
	line "when it gains a level while you"

	para "have a "
	text_ram wStringBuffer4
	text " in"
	line "your party too."
	prompt

ElmPhoneEvoText_Fainted:
	text_ram wStringBuffer3
	text " is"
	line "a mystery."

	para "It's said that if it faints at"
	line "level "
	text_decimal wStringBuffer4, 1, 3
	text " or higher,"

	para "but the battle is won, it may"
	line "not stay down for long…"
	prompt

ElmPhoneEvoText_Several:
	text_ram wStringBuffer3
	text " can"
	line "Digivolve in more than one way!"

	para "Its level matters, but so can"
	line "the time of day,"

	para "how it's treated, and"
	line "Digimentals."
	prompt

ElmPhoneEvoText_Egg:
	text "Digi-eggs don't Digivolve, they"
	line "hatch!"
	prompt

ElmPhoneEvoText_Pikachu:
	text_ram wStringBuffer3
	text " Digivolves"
	line "when it's exposed"

	para "to a Digimental of Friendship or"
	line "an Odd Souvenir."
	prompt

ElmPhoneEvoText_Gloom:
	text_ram wStringBuffer3
	text " Digivolves"
	line "when it's exposed"

	para "to a Digimental of Sincerity"
	line "or Hope."
	prompt

ElmPhoneEvoText_Poliwhirl:
	text_ram wStringBuffer3
	text " Digivolves"
	line "when it's exposed"

	para "to a Digimental of Reliability, or"
	line "when holding a King's Rock,"

	para "if traded, or upon leveling up."
	prompt

ElmPhoneEvoText_SlowpokePlain:
ElmPhoneEvoText_SlowpokeGalarian:
	text_ram wStringBuffer3
	text " Digivolves"
	line "at level 37,"

	para "or when it holds King's Rock"
	line "when traded or gaining a level."
	prompt

ElmPhoneEvoText_Magneton:
	text_ram wStringBuffer3
	text " Digivolves"
	line "when it's exposed"

	para "to a Digimental of Friendship,"

	para "or when it gains a level in a"
	line "magnetic field."

	para "I've heard Magnet Tunnel and"
	line "Dim Cave have that."
	prompt

ElmPhoneEvoText_Exeggcute:
	text_ram wStringBuffer3
	text " Digivolves"
	line "when it's exposed"

	para "to a Digimental of Sincerity or"
	line "an Odd Souvenir."
	prompt

ElmPhoneEvoText_Koffing:
	text_ram wStringBuffer3
	text " Digivolves"
	line "at level 35,"

	para "or when it holds Charcoal when"
	line "traded or gaining a level."
	prompt

ElmPhoneEvoText_Cubone:
	text_ram wStringBuffer3
	text " Digivolves"
	line "at level 28,"

	para "or when it's exposed to an"
	line "Odd Souvenir."
	prompt

ElmPhoneEvoText_Scyther:
	text_ram wStringBuffer3
	text " Digivolves"
	line "when it gains a level"

	para "while holding a Metal Coat or a"
	line "Hard Stone."

	para "The Metal Coat can also be held"
	line "while trading."
	prompt

ElmPhoneEvoText_Eevee:
	text_ram wStringBuffer3
	text " Digivolves"
	line "in so many ways!"

	para "It can be exposed to any of"
	line "eight Digimentals,"

	para "or gain a level near a Moss"
	line "Rock or an Ice Rock."

	para "I've heard Ilex Forest and Ice"
	line "Path have those."

	para "But also,"

	para "Eevee will Digivolve just from"
	line "the sun or moon"

	para "if it's very happy!"
	prompt

ElmPhoneEvoText_MimeJr:
	text_ram wStringBuffer3
	text " Digivolves"
	line "when it's exposed"

	para "to an Digimental of Miracles,"

	para "or when it gains a level near an"
	line "Ice Rock."

	para "I've heard there's one in"
	line "Ice Path."
	prompt

ElmPhoneEvoText_Stantler:
	text_ram wStringBuffer3
	text " Digivolves"
	line "when it's exposed"

	para "to harsh hail or sand."

	para "I've heard Rugged Road"

	para "and Snowtop Mountain have"
	line "weather like that."
	prompt

ElmPhoneEvoText_AncientSinnoh:
	text "But based on its ancestry, it"
	line "may also Digivolve"

	para "when reminded of ancient"
	line "Sinnoh… somehow…"
	prompt

ElmPhoneEvoText_DunsparceSegments:
	text "Some of them end up being"
	line "longer than others."

	para "It's just in their genes."
	prompt

ElmPhoneEvolutionRefusedText:
	text "Sorry to bug you then."
	prompt

ElmPhoneEndText:
	text "Take care!"
	done
