; Pokégear cards
	const_def
	const POKEGEARCARD_CLOCK ; 0
	const POKEGEARCARD_MAP   ; 1
	const POKEGEARCARD_PHONE ; 2
	const POKEGEARCARD_RADIO ; 3
DEF NUM_POKEGEAR_CARDS EQU const_value

; BG palettes: 1 to 5 and 7 belong to the town map.
DEF PAL_GEAR          EQU 0
DEF PAL_GEAR_INVERTED EQU 6

; Tiles in gfx/pokegear/pokegear.png, after those of the town map
	const_def $45
	const GEAR_BLANK_TILE
	const GEAR_SIDE_TILE     ; left edge of the screen, or the right one if it's flipped
	const GEAR_BOTTOM_TILE
	const GEAR_CORNER_TILE   ; bottom left
	const GEAR_TEXT_TOP_TILE ; upper edge of the message box
	const GEAR_TEXT_SIDE_TILE
	const GEAR_SIGNAL_TILE
	const_skip
	const GEAR_NO_SIGNAL_TILE
	const_skip
	const GEAR_UP_TILE
	const GEAR_DOWN_TILE
	const GEAR_TIME_TILE     ; to $54, in the order of wTimeOfDay
; Tiles from the town map
DEF GEAR_UNREAD_TILE EQU $43
DEF GEAR_ARROWS_TILE EQU $44

; Tiles in bank 1
DEF GEAR_TABS_TILE  EQU $80 ; to $a5
DEF GEAR_LOGO_TILE  EQU $a6 ; to $ab
DEF GEAR_SMALL_LOGO_TILE EQU $ac ; to $ad
DEF GEAR_PHONE_TILE EQU $e1 ; to $ff, for the phone and the radio

; Labels are in bank 1 too. Each page draws its own after the last one is gone.
DEF GEAR_LABEL_TILE EQU $00 ; to $7e

; The list of contacts. There is one more set of tiles than there are rows, for the
; contact that scrolls in.
DEF PHONE_LIST_ROWS       EQU 7
DEF PHONE_LIST_SLOTS      EQU PHONE_LIST_ROWS + 1
DEF PHONE_LIST_Y          EQU 4
DEF PHONE_UNREAD_X        EQU 1
DEF PHONE_NAME_X          EQU 2
DEF PHONE_NAME_CELLS      EQU 5
DEF PHONE_CLASS_X         EQU 9
DEF PHONE_CLASS_CELLS     EQU 9
DEF PHONE_SLOT_TILES      EQU PHONE_NAME_CELLS + PHONE_CLASS_CELLS
DEF PHONE_SUBMENU_TILE    EQU GEAR_LABEL_TILE + PHONE_LIST_SLOTS * PHONE_SLOT_TILES ; to $7d
DEF PHONE_HEADING_TILE    EQU $b0 ; to $b4
DEF PHONE_HEADING_CELLS   EQU 5
DEF PHONE_COUNT_X         EQU 9
DEF PHONE_COUNT_TILE      EQU PHONE_HEADING_TILE + PHONE_HEADING_CELLS ; to $b9
DEF PHONE_COUNT_CELLS     EQU 5
; Otherwise, the row whose contact has to be drawn
DEF PHONE_DRAW_NOTHING    EQU $fe
DEF PHONE_DRAW_EVERYTHING EQU $ff

; The logo in the message box of the mail page
DEF MAIL_LOGO_X      EQU 16
DEF MAIL_LOGO_Y      EQU 14
DEF MAIL_LOGO_WIDTH  EQU 3
DEF MAIL_LOGO_HEIGHT EQU 2

; The name of the radio station
DEF STATION_NAME_X     EQU 6
DEF STATION_NAME_Y     EQU 10
DEF STATION_NAME_CELLS EQU 13
DEF STATION_NAME_TILE  EQU GEAR_LABEL_TILE ; to $0c

; The place that the cursor of the town map is on
DEF PLACE_NAME_CELLS EQU 12
