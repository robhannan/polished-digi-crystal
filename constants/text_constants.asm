; name lengths
DEF NAME_LENGTH        EQU 11
DEF PLAYER_NAME_LENGTH EQU 8
DEF BOX_NAME_LENGTH    EQU 9
DEF MON_NAME_LENGTH    EQU 11
DEF MOVE_NAME_LENGTH   EQU 13
DEF ITEM_NAME_LENGTH   EQU 13
DEF TRAINER_CLASS_NAME_LENGTH EQU 13

; see home/text.asm
DEF BORDER_WIDTH   EQU 2
DEF TEXTBOX_WIDTH  EQU SCREEN_WIDTH
DEF TEXTBOX_INNERW EQU TEXTBOX_WIDTH - BORDER_WIDTH
DEF TEXTBOX_HEIGHT EQU 6
DEF TEXTBOX_INNERH EQU TEXTBOX_HEIGHT - BORDER_WIDTH
DEF TEXTBOX_X      EQU 0
DEF TEXTBOX_INNERX EQU TEXTBOX_X + 1
DEF TEXTBOX_Y      EQU SCREEN_HEIGHT - TEXTBOX_HEIGHT
DEF TEXTBOX_INNERY EQU TEXTBOX_Y + 2

; Two sets of bank 1 tiles for drawing the text lines (see engine/gfx/narrow_text.asm)
DEF NARROW_TEXT_TILE        EQU $bd ; to $e0
DEF NARROW_BATTLE_TEXT_TILE EQU $af ; to $d2
DEF NARROW_PC_TEXT_TILE     EQU $45 ; to $68, in the block below $80
; wNarrowTextEnabled values
	const_def 1
	const NARROW_LETTERS ; draw every letter on the message box lines at once
	const NARROW_CELLS   ; draw whole strings before showing them in narrow cells

; Names in lists are drawn in slots of this many tiles. Those that don't fit in a
; row go on in the one below, which also has a number on the right side.
DEF NARROW_LIST_NAME_ROW_CELLS EQU 12
DEF NARROW_LIST_NAME_WRAPPED_CELLS EQU 8
DEF NARROW_LIST_NAME_TILES EQU NARROW_LIST_NAME_WRAPPED_CELLS + 6
DEF NARROW_LIST_NAME_ENTRY EQU 3 ; size of an entry of wNarrowListNames
DEF MAX_NARROW_LIST_NAMES EQU 6 ; one more than the longest list has on screen

; For the names of four moves during a battle, or when using an item on one of them.
; These are bank 1 tiles that moving pictures have while they play.
DEF NARROW_MOVE_TILE EQU $41 ; to $6c
DEF NARROW_MOVE_CELLS EQU 11

; For the party menu. Names end where the HP starts, and "Cancel" can come after
; any number of them. The labels beside them are in engine/pokemon/party_menu.asm.
DEF PARTY_NAME_TILE EQU $10 ; to $4b
DEF PARTY_NAME_CELLS EQU 10
DEF PARTY_CANCEL_TILE EQU PARTY_NAME_TILE + 6 * PARTY_NAME_CELLS
DEF PARTY_CANCEL_CELLS EQU 4
DEF PARTY_LABEL_TILE EQU PARTY_CANCEL_TILE + PARTY_CANCEL_CELLS ; to $5e
DEF PARTY_LABEL_TILE_2 EQU $6f ; for labels that are never there along with HP bars

; For the label at the top of a shop
DEF MART_LABEL_TILE EQU $6d
DEF MART_LABEL_TILES EQU 5

; Kinds of names in wNarrowListNames
	const_def
	const NARROW_LIST_ITEM
	const NARROW_LIST_KEY_ITEM
	const NARROW_LIST_EXP_CANDY
	const NARROW_LIST_TMHM
	const NARROW_LIST_MOVE
DEF NUM_NARROW_LIST_KINDS EQU const_value
DEF NARROW_LIST_WRAPPED_F EQU 7 ; the name takes two rows

DEF NARROW_LINE_LENGTH      EQU TEXTBOX_INNERW * 8 / 3 ; most letters are at least 3 pixels wide

; see gfx/frames/*.png
DEF TEXTBOX_FRAME_TILES EQU 8

; PrintNum bit flags
	const_def 4
	const PRINTNUM_DELAY_F        ; 4
	const PRINTNUM_MONEY_F        ; 5
	const PRINTNUM_LEFTALIGN_F    ; 6
	const PRINTNUM_LEADINGZEROS_F ; 7

; PrintNum arguments (see engine/math/print_num.asm)
DEF PRINTNUM_DELAY        EQU 1 << PRINTNUM_DELAY_F
DEF PRINTNUM_MONEY        EQU 1 << PRINTNUM_MONEY_F
DEF PRINTNUM_LEFTALIGN    EQU 1 << PRINTNUM_LEFTALIGN_F
DEF PRINTNUM_LEADINGZEROS EQU 1 << PRINTNUM_LEADINGZEROS_F
