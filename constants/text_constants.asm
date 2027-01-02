; name lengths
DEF NAME_LENGTH        EQU 11
DEF PLAYER_NAME_LENGTH EQU 8
DEF BOX_NAME_LENGTH    EQU 9
DEF MON_NAME_LENGTH    EQU 11
DEF MOVE_NAME_LENGTH   EQU 19 ; of signature moves, which are the longest
DEF REGULAR_MOVE_NAME_LENGTH EQU 13
DEF ITEM_NAME_LENGTH   EQU 13
DEF TRAINER_CLASS_NAME_LENGTH EQU 13
DEF APRICORN_NAME_LENGTH EQU 16
DEF KEY_ITEM_NAME_LENGTH EQU 26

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
DEF NARROW_PIC_TEXT_TILE    EQU $d1 ; to $f4, above the animation frames of any Pokémon
DEF NARROW_PC_TEXT_TILE     EQU $45 ; to $68, in the block below $80

; The regular font has "Yes" and "No" from the narrow one as tiles, in place of letters that
; only dialogue uses ("íó¿¡"). They need no tiles of their own on any screen that has the font.
DEF YES_TILE EQU $cc ; to $cd
DEF NO_TILE  EQU $ce ; to $cf

; wNarrowTextEnabled values
	const_def 1
	const NARROW_LETTERS ; draw every letter on the message box lines at once
	const NARROW_CELLS   ; draw whole strings before showing them in narrow cells
	const NARROW_REDRAWN ; go through letters that are already on the message box lines

; The cursor of a list is right beside the picture, and names go from there to the
; edge of the screen.
DEF NARROW_LIST_X EQU 5
DEF NARROW_LIST_NAME_TILES EQU SCREEN_WIDTH - NARROW_LIST_X - 1
DEF NARROW_LIST_MOVE_CELLS EQU NARROW_LIST_NAME_TILES - 3 ; these come after a number
DEF NARROW_LIST_NAME_ENTRY EQU 3 ; size of an entry of wNarrowListNames
DEF MAX_NARROW_LIST_NAMES EQU 9 ; one more than the longest list has on screen

; For the names of four moves during a battle, or when using an item on one of them.
; These are bank 1 tiles that moving pictures have while they play.
DEF NARROW_MOVE_TILE EQU $41 ; to $6c
DEF NARROW_MOVE_CELLS EQU 11

; For the party menu. Names are in bank 1 and end where the HP starts, and "Cancel"
; can come after any number of them. The labels are in engine/pokemon/party_menu.asm.
DEF PARTY_NAME_TILE EQU $10 ; to $57
DEF PARTY_NAME_CELLS EQU 12
DEF PARTY_HP_TILE EQU $10 ; to $2d
DEF PARTY_HP_CELLS EQU 5
DEF PARTY_CANCEL_TILE EQU PARTY_HP_TILE + 6 * PARTY_HP_CELLS
DEF PARTY_CANCEL_CELLS EQU 4
DEF PARTY_LABEL_TILE EQU PARTY_CANCEL_TILE + PARTY_CANCEL_CELLS ; to $47

; For the label at the top of a shop
DEF MART_LABEL_TILE EQU $6d
DEF MART_LABEL_TILES EQU 5

; Bank 1 tiles that no map shows, for a box on top of the map along with a message.
; The tiles in between are footprints on beaches.
DEF NARROW_MAP_TILE    EQU $e1 ; to $f0
DEF NARROW_MAP_TILE_2  EQU $f7 ; to $ff

; The start menu shares them with the save box, which covers columns 0 to 15 of rows 0 to
; 9, and the lines of the message below. Entries that are still in sight then have tiles
; that neither of those draws in. Both boxes have the name of the player in the same ones.
DEF START_MENU_LINE_TILE   EQU NARROW_TEXT_TILE ; to $cf, where the save box or a message go
DEF START_MENU_GEAR_TILE   EQU $dd ; to $e2, the last 2 of which are beside the save box
DEF START_MENU_ROW_10_TILE EQU $e1 ; to $e4, for a short entry between the save box and the message
DEF SAVE_BOX_LABEL_TILE    EQU $e5 ; to $f0
DEF SAVE_BOX_TIME_TILE     EQU NARROW_MAP_TILE_2 ; to $f9
DEF PLAYER_NAME_TILE       EQU NARROW_MAP_TILE_2 + 3 ; to $ff
DEF PLAYER_NAME_CELLS      EQU 6
; During a contest there's no save box, but a message can come up below row 11.
DEF CONTEST_MENU_TILE      EQU NARROW_MAP_TILE ; to $ee
DEF CONTEST_QUIT_TILE      EQU NARROW_MAP_TILE_2 ; to $f9
; Rooms and gates leave these free too.
DEF NARROW_ROOM_TILE   EQU $8b ; to $bc

; wMenuTileSet values. A menu with one of them has its entries in the narrow font, with
; bank 1 tiles from there (see NarrowMenuTiles).
	const_def 1
	const MENU_TILES_MAP       ; on top of a map, along with a message
	const MENU_TILES_ROOM      ; on top of a room, which leaves more tiles free
	const MENU_TILES_PC        ; on maps that have a PC
	const MENU_TILES_PLAYER_PC ; on the same maps, behind other menus
	const MENU_TILES_SCREEN    ; over the party or the bag
	const MENU_TILES_PARTY     ; over the party, right after one of those
	const MENU_TILES_BILLS_PC  ; over the boxes
	const MENU_TILES_DECO      ; over a list of decorations
; The same entries are still on screen, but not in those tiles anymore.
DEF MENU_TILES_ONLY_F EQU 7
DEF NUM_MENU_TILE_SETS EQU const_value - 1
DEF MENU_ITEM_LENGTH EQU SCREEN_WIDTH - 2

; The maps that have a PC leave these free too. The names of who sent mail go there.
DEF NARROW_MAIL_TILE   EQU $80 ; to $a2
DEF NARROW_MAIL_CELLS  EQU 7
DEF NARROW_PC_TILE     EQU $a3 ; to $bc
	assert NARROW_PC_TILE == NARROW_MAIL_TILE + 5 * NARROW_MAIL_CELLS
DEF NARROW_PC_TILE_2   EQU $70 ; to $7e
; So does Kurt's house, where the same tiles have the names of Apricorns.
DEF KURT_APRICORN_TILE  EQU $80 ; to $b5, the last 9 for the quantity box
DEF KURT_APRICORN_CELLS EQU 9
DEF KURT_APRICORN_SLOTS EQU 5 ; one more than on screen

; For choosing a floor in an elevator
DEF FLOOR_TILE        EQU $80 ; to $93
DEF FLOOR_CELLS       EQU 4
DEF FLOOR_SLOTS       EQU 5 ; one more than on screen
DEF FLOOR_LABEL_TILE  EQU FLOOR_TILE + FLOOR_SLOTS * FLOOR_CELLS ; to $9b, for the current floor
DEF FLOOR_LABEL_CELLS EQU 4

; For the money and coins on top of a map. Menus share the other free tiles of the map.
DEF MONEY_LABEL_TILE  EQU $4d ; to $53
DEF MONEY_LABEL_CELLS EQU 4
DEF COIN_LABEL_TILE   EQU MONEY_LABEL_TILE + MONEY_LABEL_CELLS
DEF COIN_LABEL_CELLS  EQU 3

; For the box of a contest, which can be behind a menu and a message
DEF CONTEST_LABEL_TILE EQU $00 ; to $14
DEF CONTEST_VALUE_X    EQU 7
DEF CONTEST_NAME_CELLS EQU 11
DEF CONTEST_LEVEL_CELLS EQU 3
; For comparing two Digimon, on a screen of its own
DEF CONTEST_TITLE_CELLS  EQU 9
DEF CONTEST_HEALTH_CELLS EQU 4

; For the bank account at home
DEF MOM_LABEL_TILE  EQU NARROW_ROOM_TILE ; to $99
DEF MOM_LABEL_CELLS EQU 5

; For choosing how many of an item to give
DEF ITEM_MANIAC_NAME_CELLS EQU 12

; For who sends a mail. The names are first names.
DEF CALLER_NAME_CELLS  EQU 9
DEF CALLER_CLASS_CELLS EQU 9

; For the lists of decorations in the room of the player. The menus behind them have some of
; these tiles too, so they get drawn again.
DEF DECO_LIST_CELLS  EQU 14
DEF DECO_LIST_SLOTS  EQU 9 ; one more than on screen
DEF DECO_LIST_TILE_0 EQU $40 ; to $4d. This one is in bank 0.
DEF DECO_MENU_TILE   EQU $75 ; to $7e, for a menu on top of a list, in between its tiles
DEF DECO_MENU_TILE_2 EQU $b8 ; to $bc

; For the names of registered items. There are no messages along with them.
DEF REGISTERED_ITEM_TILE  EQU NARROW_TEXT_TILE ; to $ec
DEF REGISTERED_ITEM_CELLS EQU 12

; Screens of their own have all of bank 1 below $80 for labels, except that the main
; menu comes back after the clock has been reset.
DEF CARD_LABEL_TILE       EQU $00 ; to $24
DEF CLOCK_LABEL_TILE      EQU $00 ; to $0f
DEF MAIN_MENU_LABEL_TILE  EQU $00 ; to $2d
DEF RESET_CLOCK_DAY_TILE  EQU $30 ; to $3b
DEF MAIN_MENU_LABEL_CELLS EQU 7

; For the screen that lists the moves of a Digimon. Names stay on screen until the ones that
; replace them have been drawn, so there are two sets of tiles for them.
DEF MOVE_SCREEN_CELLS          EQU 11
DEF MOVE_SCREEN_TILE           EQU $00 ; to $2b
DEF MOVE_SCREEN_TILE_2         EQU MOVE_SCREEN_TILE + 4 * MOVE_SCREEN_CELLS ; to $57
DEF MOVE_SCREEN_NICKNAME_TILE  EQU MOVE_SCREEN_TILE_2 + 4 * MOVE_SCREEN_CELLS ; to $5f
DEF MOVE_SCREEN_NICKNAME_CELLS EQU 8
DEF MOVE_SCREEN_PP_TILE        EQU MOVE_SCREEN_NICKNAME_TILE + MOVE_SCREEN_NICKNAME_CELLS ; to $61
DEF MOVE_SCREEN_PP_CELLS       EQU 2
	assert MOVE_SCREEN_PP_TILE + MOVE_SCREEN_PP_CELLS <= ' ' ; this one has to be blank
; Columns. The numbers go up to the border, and have a free cell between them and the names.
DEF MOVE_SCREEN_NAME_X         EQU 2
DEF MOVE_SCREEN_PP_X           EQU 14
	assert MOVE_SCREEN_NAME_X + MOVE_SCREEN_CELLS < MOVE_SCREEN_PP_X

; For lists on top of the party.
DEF PARTY_LIST_LABEL_TILE EQU $80 ; to $b0
; For menus on top of the party or the bag.
DEF NARROW_SCREEN_TILE    EQU $80 ; to $bc
DEF NARROW_PARTY_TILE     EQU $f5 ; to $ff

; Bill's PC changes the palettes of its icons from this line on.
DEF BOX_FIRST_PALETTE_LINE EQU 71

; For Bill's PC. These are in bank 0, above the pictures of the boxes and below the frame.
DEF BOX_NAME_TILE      EQU $45 ; to $4d
DEF BOX_NAME_CELLS     EQU 9
DEF BOX_MON_NAME_TILE  EQU BOX_NAME_TILE + BOX_NAME_CELLS ; to $65, for a nickname and a species
DEF BOX_MON_NAME_CELLS EQU 12
; The lists of boxes and themes only open while the cursor isn't on a Digimon.
DEF BOX_LIST_TILE      EQU BOX_MON_NAME_TILE ; to $77
DEF BOX_LIST_CELLS     EQU 6
DEF BOX_LIST_ROWS      EQU 6
	assert BOX_LIST_TILE + (BOX_LIST_ROWS + 1) * BOX_LIST_CELLS <= '┌'
; Menus have the bank 1 tiles that icons and the lines of messages leave.
DEF BOX_MENU_TILE      EQU $e8 ; to $ff
DEF BOX_MENU_TILE_2    EQU NARROW_PC_TEXT_TILE + TEXTBOX_INNERW * 2 ; to $7e

; For both options menus. Every option keeps its own tiles, so they only have to be drawn
; when the menu opens, or when a value changes. Names are in bank 1, and have the same
; number of cells on every row. Values are in bank 0, so that some can use the regular font.
DEF OPTIONS_NAME_X              EQU 2
DEF OPTIONS_NAME_TILE           EQU $00 ; to $7d
DEF OPTIONS_NAME_CELLS          EQU 9
DEF OPTIONS_VALUE_X             EQU 12
DEF OPTIONS_VALUE_TILE          EQU $03 ; to $43
DEF OPTIONS_VALUE_CELLS         EQU 5
DEF INITIAL_OPTIONS_NAME_TILE_2 EQU $78 ; where names go on at $80, to $97
DEF INITIAL_OPTIONS_NAME_CELLS  EQU 12
DEF INITIAL_OPTIONS_VALUE_X     EQU 15
DEF INITIAL_OPTIONS_VALUE_CELLS EQU 3

; For choosing an action in battle. These are above the lines of messages, so nothing else
; uses them while pictures move and messages are printed.
DEF BATTLE_MENU_TILE  EQU NARROW_PIC_TEXT_TILE + TEXTBOX_INNERW * 2 ; to $ff
DEF BATTLE_MENU_TILES EQU $100 - BATTLE_MENU_TILE

; For the names beside the HP bars in battle. These are in bank 0, in place of letters of the
; regular font that nothing shows during a battle: ":♂♀" and "'" with what comes after it,
; "<PO><KE><PK><MN><ID>№", and "↑↓′″<MAIL>". Pictures and their animations never get there.
; Loading the font replaces them, and RestoreHUDNames brings them back.
DEF HUD_NAME_CELLS     EQU 11
DEF HUD_ENEMY_TILE     EQU $bd ; to $c7
DEF HUD_PLAYER_TILE    EQU $d0 ; to $d5
DEF HUD_PLAYER_TILES   EQU 6
DEF HUD_PLAYER_TILE_2  EQU $f2 ; to $f6
DEF HUD_PLAYER_X       EQU SCREEN_WIDTH - HUD_NAME_CELLS
DEF HUD_PLAYER_INDENT  EQU 16 ; pixels, unless the name needs them

; For the Hall of Fame. These are in bank 0, in place of letters of the regular font that it
; has no use for, because messages and the animations of pictures need nearly all of bank 1.
; "." is in between. The font has to be loaded again before anything else uses it.
DEF FAME_HEADING_TILE   EQU $80 ; to $8a
DEF FAME_HEADING_CELLS  EQU 11
DEF FAME_SPECIES_TILE   EQU FAME_HEADING_TILE + FAME_HEADING_CELLS ; to $96
DEF FAME_SPECIES_CELLS  EQU 12
DEF FAME_SPECIES_INDENT EQU 8 ; pixels, unless the name needs them
DEF FAME_SPECIES_GAP    EQU 3 ; pixels before the gender symbol, besides the blank column of the last letter
	assert FAME_SPECIES_TILE + FAME_SPECIES_CELLS <= '.'
DEF FAME_NICKNAME_TILE  EQU $a0 ; to $a7
DEF FAME_NICKNAME_CELLS EQU 8
; For the page of the player, with a label below the name
DEF FAME_PLAYER_TILE    EQU $80 ; to $8b
DEF FAME_PLAYER_CELLS   EQU 6

; Kinds of names in wNarrowListNames
	const_def
	const NARROW_LIST_ITEM
	const NARROW_LIST_KEY_ITEM
	const NARROW_LIST_EXP_CANDY
	const NARROW_LIST_TMHM
	const NARROW_LIST_MOVE
	const NARROW_LIST_MAIL
	const NARROW_LIST_APRICORN
	const NARROW_LIST_BOX
	const NARROW_LIST_BOX_THEME
	const NARROW_LIST_FLOOR
	const NARROW_LIST_DECORATION
DEF NUM_NARROW_LIST_KINDS EQU const_value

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
