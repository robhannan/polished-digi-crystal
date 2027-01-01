Route32CoastHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, ROUTE_32_COAST, 2
	warp_event  3,  7, ROUTE_32_COAST, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  2, SPRITE_BAKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, GourmetManiacScript, -1

GourmetManiacScript:
	faceplayer
	opentext
	writetext .GreetingText
	promptbutton
	special Special_ChooseItem
	iffalse_jumpopenedtext .NoItemText
	special GetGourmetManiacPrice
	iffalse_jumpopenedtext .WrongItemText
	special ItemManiac_SelectQuantity
	iffalse_jumpopenedtext .NoItemText
	special MultiplyMoneyByQuantity
	writetext .OfferText
	special PlaceMoneyTopRight
	yesorno
	iffalse_jumpopenedtext .NoItemText
	special TakeItemFromMemWithQuantity
	waitsfx
	playsound SFX_TRANSACTION
	special Give_hMoneyTemp
	special PlaceMoneyTopRight
	jumpthisopenedtext

	text "Merci! Thank you!"

	para "With this, I can create"
	line "something superb."
	done

.GreetingText:
	text "Hi there! I am a gourmet Baker!"

	para "I cook wonderful dishes with"
	line "only the finest of ingredients!"

	para "Do you have any ingredients to"
	line "sell me?"
	done

.OfferText:
	text "Oh, it smells so good!"

	para "Would you accept ¥"
	text_decimal hMoneyTemp, 3, 7
	line "for it?"
	done

.WrongItemText:
	text "Hmmm… This is not quite what"
	line "I'm looking for."
	done

.NoItemText:
	text "Aww… Well, that's OK."
	done
