NonTrainerCallerNames:
; Each one has a name and a class.
; entries correspond to PHONECONTACT_* constants (see constants/trainer_constants.asm)
	table_width 2
	dw .none
	dw .mom
	dw .bikeshop
	dw .bill
	dw .elm
	dw .lyra
	dw .buena
	assert_table_length NUM_NONTRAINER_PHONECONTACTS + 1

.none:     db "@", "@"
.mom:      db "Mom@", "@"
.bill:     db "Bill@", "#maniac@"
.elm:      db "Prof.Elm@", "#mon Prof.@"
.bikeshop: db "Miracle Cycle@", "@" ; too long for the list of contacts, but it's never in there
.lyra:     db "Lyra@", "#mon Trainer@"
.buena:    db "Buena@", "Disc Jockey@"
