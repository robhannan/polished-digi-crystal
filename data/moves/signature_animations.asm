; Animations of signature moves (see data/moves/signature_moves.asm)
; They can't call the subroutines of data/moves/animations.asm, which are in another bank.

BattleAnim_PepperBreath:
; One small fireball that bursts
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_FIRE
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_FIRE
	anim_1gfx ANIM_GFX_FIRE
	anim_sound 6, 2, SFX_EMBER
	anim_obj ANIM_OBJ_DRAGON_RAGE, 64, 92, $0
	anim_wait 40
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $10, $2, $0
	anim_sound 0, 1, SFX_EMBER
	anim_call BattleAnimSub_FlameBurst
	anim_wait 16
	anim_sound 0, 1, SFX_EMBER
	anim_wait 24
	anim_ret

BattleAnim_NovaBlast:
; A huge fireball
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_FIRE
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_FIRE
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_FIRE
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_FIRE
	anim_2gfx ANIM_GFX_FOCUS_BLAST, ANIM_GFX_FIRE
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_FOCUS_BLAST, 64, 88, $8
	anim_wait 24
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $4
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $2, $0
	anim_sound 0, 1, SFX_EGG_BOMB
.loop
	anim_call BattleAnimSub_FlameBurst
	anim_wait 12
	anim_sound 0, 1, SFX_EMBER
	anim_loop 2, .loop
	anim_wait 32
	anim_ret

BattleAnim_GigaBlaster:
; Two missiles from the chest
	anim_3gfx ANIM_GFX_EGG, ANIM_GFX_SMOKE_PUFF, ANIM_GFX_EXPLOSION
	anim_obp0 $f0
.loop
	anim_sound 6, 2, SFX_TACKLE
	anim_obj ANIM_OBJ_OCTAZOOKA, 64, 92, $4
	anim_wait 2
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 64, 92, $0
	anim_wait 2
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 80, 84, $0
	anim_wait 2
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 96, 76, $0
	anim_wait 2
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 112, 68, $0
	anim_wait 8
	anim_loop 2, .loop
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $3, $0
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $6
.loop2
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1, 124, 44, $0
	anim_wait 6
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1, 144, 60, $0
	anim_wait 6
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1, 134, 52, $0
	anim_wait 6
	anim_loop 2, .loop2
	anim_wait 24
	anim_ret

BattleAnim_TerraForce:
; Gathers energy into a giant ball of fire
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_FIRE
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_FIRE
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_FIRE
	anim_2gfx ANIM_GFX_VORTEX, ANIM_GFX_SWIRL
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
	anim_sound 0, 1, SFX_OUTRAGE
.loop
	anim_obj ANIM_OBJ_SWIRL_SHORT, 44, 96, $0
	anim_wait 8
	anim_loop 4, .loop
	anim_obj ANIM_OBJ_VORTEX, 44, 96, $0
	anim_wait 64
	anim_clearobjs
	anim_wait 1
	anim_2gfx ANIM_GFX_FOCUS_BLAST, ANIM_GFX_EXPLOSION
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_FOCUS_BLAST, 64, 88, $4
	anim_wait 22
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $8, $10
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $50, $4, $0
.loop2
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1, 120, 40, $0
	anim_wait 5
	anim_obj ANIM_OBJ_EXPLOSION1, 148, 64, $0
	anim_wait 5
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1, 120, 64, $0
	anim_wait 5
	anim_obj ANIM_OBJ_EXPLOSION1, 148, 40, $0
	anim_wait 5
	anim_loop 3, .loop2
	anim_wait 24
	anim_ret

BattleAnim_BlueBlaster:
; A short stream of blue fire
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_WILL_O_WISP
	anim_1gfx ANIM_GFX_FIRE
	anim_sound 6, 2, SFX_EMBER
	anim_obj ANIM_OBJ_EMBER, 64, 96, $12
	anim_wait 4
	anim_sound 6, 2, SFX_EMBER
	anim_obj ANIM_OBJ_EMBER, 64, 100, $14
	anim_wait 4
	anim_sound 6, 2, SFX_EMBER
	anim_obj ANIM_OBJ_EMBER, 64, 84, $13
	anim_wait 16
	anim_incobj 1
	anim_incobj 2
	anim_incobj 3
	anim_sound 0, 1, SFX_EMBER
	anim_obj ANIM_OBJ_EMBER, 120, 68, $30
	anim_obj ANIM_OBJ_EMBER, 132, 68, $30
	anim_obj ANIM_OBJ_EMBER, 144, 68, $30
	anim_wait 32
	anim_ret

BattleAnim_HowlingBlaster:
; A blast of blue fire
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_WILL_O_WISP
	anim_1gfx ANIM_GFX_FIRE
	anim_sound 6, 2, SFX_EMBER
	anim_obj ANIM_OBJ_FLAMETHROWER, 64, 92, $3
	anim_wait 2
	anim_obj ANIM_OBJ_FLAMETHROWER, 75, 86, $5
	anim_wait 2
	anim_obj ANIM_OBJ_FLAMETHROWER, 85, 81, $7
	anim_wait 2
	anim_obj ANIM_OBJ_FLAMETHROWER, 96, 76, $9
	anim_wait 2
	anim_obj ANIM_OBJ_FLAMETHROWER, 106, 71, $b
	anim_wait 2
	anim_obj ANIM_OBJ_FLAMETHROWER, 116, 66, $c
	anim_wait 2
	anim_obj ANIM_OBJ_FLAMETHROWER, 126, 61, $a
	anim_wait 2
	anim_obj ANIM_OBJ_FLAMETHROWER, 136, 56, $8
	anim_wait 16
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $2, $0
.loop
	anim_sound 0, 1, SFX_EMBER
	anim_wait 16
	anim_loop 5, .loop
	anim_wait 16
	anim_ret

BattleAnim_WolfClaw:
; Two crossed slashes of energy
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_ICE
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_ICE
	anim_1gfx ANIM_GFX_CUT
	anim_bgp $1b
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $10, $2, $0
	anim_sound 0, 1, SFX_CUT
	anim_obj ANIM_OBJ_CUT_DOWN_LEFT, 148, 48, $0
	anim_obj ANIM_OBJ_CUT_DOWN_LEFT, 142, 44, $0
	anim_obj ANIM_OBJ_CUT_DOWN_LEFT, 136, 40, $0
	anim_wait 28
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $10, $2, $0
	anim_sound 0, 1, SFX_CUT
	anim_obj ANIM_OBJ_CUT_DOWN_RIGHT, 120, 48, $0
	anim_obj ANIM_OBJ_CUT_DOWN_RIGHT, 126, 44, $0
	anim_obj ANIM_OBJ_CUT_DOWN_RIGHT, 132, 40, $0
	anim_wait 32
	anim_ret

BattleAnim_FreezingBreath:
; A freezing breath that encases the target
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_ICE
	anim_1gfx ANIM_GFX_ICE
.loop
	anim_sound 6, 2, SFX_SHINE
	anim_obj ANIM_OBJ_BLIZZARD, 64, 88, $63
	anim_wait 2
	anim_obj ANIM_OBJ_ICE_BEAM, 64, 92, $4
	anim_wait 2
	anim_sound 6, 2, SFX_SHINE
	anim_obj ANIM_OBJ_BLIZZARD, 64, 96, $64
	anim_wait 4
	anim_loop 6, .loop
	anim_bgeffect ANIM_BG_WHITE_HUES, $0, $8, $0
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $20, $2, $0
	anim_obj ANIM_OBJ_ICE_BUILDUP, 132, 72, $10
	anim_wait 80
	anim_sound 0, 1, SFX_SHINE
	anim_wait 8
	anim_sound 0, 1, SFX_SHINE
	anim_wait 24
	anim_ret

BattleAnim_SupremeCannon:
; A freezing beam from the cannon of MetalGarurumon's head
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_ICE
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_ICE
	anim_2gfx ANIM_GFX_BEAM, ANIM_GFX_EXPLOSION
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $50, $4, $10
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $8, $20
	anim_sound 0, 0, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 64, 92, $0
	anim_wait 4
	anim_sound 0, 0, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 80, 84, $0
	anim_wait 4
	anim_sound 0, 1, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 96, 76, $0
	anim_wait 4
	anim_sound 0, 1, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 112, 68, $0
	anim_obj ANIM_OBJ_BEAM_TIP, 126, 62, $0
	anim_wait 32
.loop
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1, 124, 44, $0
	anim_wait 6
	anim_obj ANIM_OBJ_EXPLOSION1, 146, 60, $0
	anim_wait 6
	anim_loop 3, .loop
	anim_wait 24
	anim_ret

BattleAnim_HandOfFate:
; Light gathers in the fist and shoots out as a beam
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_YELLOW
	anim_3gfx ANIM_GFX_BEAM, ANIM_GFX_GLOW, ANIM_GFX_HIT
	anim_bgp $1b
	anim_sound 0, 1, SFX_MOONLIGHT
.loop
	anim_obj ANIM_OBJ_SHRINKING_GLOW, 64, 92, $0
	anim_wait 14
	anim_loop 3, .loop
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $2, $0
	anim_sound 0, 0, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 64, 92, $0
	anim_wait 3
	anim_obj ANIM_OBJ_BEAM, 80, 84, $0
	anim_wait 3
	anim_sound 0, 1, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 96, 76, $0
	anim_wait 3
	anim_obj ANIM_OBJ_BEAM, 112, 68, $0
	anim_obj ANIM_OBJ_BEAM_TIP, 126, 62, $0
	anim_wait 8
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 56, $0
	anim_wait 48
	anim_ret

BattleAnim_GateOfDestiny:
; A gate opens, pulls the target in and closes
	anim_1gfx ANIM_GFX_GATE
	anim_bgp $1b
	anim_sound 0, 1, SFX_MOONLIGHT
	anim_obj ANIM_OBJ_GATE, 132, 50, $0
	anim_wait 24
	anim_sound 0, 1, SFX_WARP_TO
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $38, $2, $0
	anim_wait 63
	anim_sound 0, 1, SFX_STRENGTH
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_Y, $10, $4, $0
	anim_wait 40
	anim_ret

BattleAnim_CelestialArrow:
; Draws an arrow of light and lets it fly
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_YELLOW
	anim_3gfx ANIM_GFX_ARROW_OF_LIGHT, ANIM_GFX_GLOW, ANIM_GFX_SHINE
	anim_bgp $1b
	anim_sound 0, 1, SFX_MOONLIGHT
	anim_obj ANIM_OBJ_ARROW_OF_LIGHT, 64, 88, $0
.loop
	anim_obj ANIM_OBJ_SHRINKING_GLOW, 64, 88, $0
	anim_wait 16
	anim_loop 3, .loop
	anim_clearobjs
	anim_sound 6, 2, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_ARROW_OF_LIGHT, 64, 88, $8
	anim_wait 10
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $14, $2, $0
	anim_call BattleAnimSub_HolyBurst
	anim_ret

BattleAnim_EdensJavelin:
; A javelin of light, and the glow of where it strikes
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_YELLOW
	anim_3gfx ANIM_GFX_JAVELIN, ANIM_GFX_GLOW, ANIM_GFX_SHINE
	anim_bgp $1b
	anim_sound 0, 1, SFX_MOONLIGHT
	anim_obj ANIM_OBJ_JAVELIN, 56, 92, $0
	anim_wait 32
	anim_clearobjs
	anim_sound 6, 2, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_JAVELIN, 56, 92, $4
	anim_wait 20
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $28, $4, $0
	anim_call BattleAnimSub_HolyBurst
	anim_call BattleAnimSub_HolyBurst
	anim_ret

BattleAnim_MarchingFishes:
; A school of colorful fish
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_WATER
	anim_2gfx ANIM_GFX_FISH, ANIM_GFX_BUBBLE
.loop
	anim_sound 16, 2, SFX_BUBBLE_BEAM
	anim_obj ANIM_OBJ_FISH_RED, 48, 92, $0
	anim_wait 7
	anim_obj ANIM_OBJ_FISH_YELLOW, 40, 104, $0
	anim_wait 7
	anim_obj ANIM_OBJ_FISH_BLUE, 56, 84, $0
	anim_wait 7
	anim_loop 3, .loop
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $2, $0
.loop2
	anim_sound 0, 1, SFX_BUBBLE_BEAM
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 128, 64, $5c
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 140, 64, $e8
	anim_wait 12
	anim_loop 4, .loop2
	anim_wait 24
	anim_ret

BattleAnim_FeatherStrike:
; The feather flies at the target and comes back
	anim_2gfx ANIM_GFX_FEATHER, ANIM_GFX_HIT
	anim_sound 6, 2, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_FEATHER, 88, 56, $1c
	anim_wait 24
	anim_sound 0, 1, SFX_CUT
	anim_obj ANIM_OBJ_HIT_YFIX, 136, 56, $0
	anim_wait 32
	anim_ret

BattleAnim_DoubleStars:
; Two big shuriken
	anim_2gfx ANIM_GFX_SHURIKEN, ANIM_GFX_HIT
	anim_sound 6, 2, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_SHURIKEN, 64, 92, $4
	anim_wait 12
	anim_sound 6, 2, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_SHURIKEN, 56, 84, $4
	anim_wait 8
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $10, $2, $0
	anim_sound 0, 1, SFX_CUT
	anim_obj ANIM_OBJ_HIT_YFIX, 136, 60, $0
	anim_wait 12
	anim_sound 0, 1, SFX_CUT
	anim_obj ANIM_OBJ_HIT_YFIX, 128, 48, $0
	anim_wait 24
	anim_ret

BattleAnim_GoldRush:
; Digs in like Dig, and comes up drilling
	anim_2gfx ANIM_GFX_SAND, ANIM_GFX_HIT
	anim_jumpif $0, .hit
	anim_jumpif $2, .fail
	anim_battlergfx_1row
	anim_bgeffect ANIM_BG_BATTLEROBJ_2ROW, $0, $0, $0
	anim_wait 6
	anim_bgeffect ANIM_BG_DIG, $0, $1, $1
	anim_obj ANIM_OBJ_DIG_PILE, 72, 104, $0
.loop
	anim_sound 0, 0, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_DIG_SAND, 56, 104, $0
	anim_wait 16
	anim_loop 6, .loop
	anim_wait 32
	anim_bgeffect ANIM_BG_HIDE_MON, $0, $1, $0
	anim_wait 8
	anim_incbgeffect ANIM_BG_DIG
	anim_wait 1
	anim_bgeffect ANIM_BG_SHOW_MON, $0, $0, $0
	anim_wait 5
	anim_incobj 1
	anim_wait 1
	anim_ret

.hit
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $48, $2, $0
.loop2
	anim_sound 0, 1, SFX_HORN_ATTACK
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 128, 64, $0
	anim_wait 4
	anim_sound 0, 1, SFX_HORN_ATTACK
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 144, 56, $0
	anim_wait 4
	anim_sound 0, 1, SFX_HORN_ATTACK
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 128, 48, $0
	anim_wait 4
	anim_sound 0, 1, SFX_HORN_ATTACK
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 144, 40, $0
	anim_wait 4
	anim_loop 3, .loop2
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 52, $0
	anim_wait 24
.fail
	anim_bgeffect ANIM_BG_ENTER_MON, $0, $1, $0
	anim_wait 32
	anim_ret

BattleAnim_AtomicBlaster:
; Two red beams side by side
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_FIRE
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_RED
	anim_2gfx ANIM_GFX_BEAM, ANIM_GFX_EXPLOSION
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $48, $2, $0
	anim_wait 8
	anim_sound 0, 0, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 64, 84, $0
	anim_obj ANIM_OBJ_BEAM, 64, 96, $0
	anim_wait 4
	anim_obj ANIM_OBJ_BEAM, 80, 76, $0
	anim_obj ANIM_OBJ_BEAM, 80, 88, $0
	anim_wait 4
	anim_sound 0, 1, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 96, 68, $0
	anim_obj ANIM_OBJ_BEAM, 96, 80, $0
	anim_wait 4
	anim_obj ANIM_OBJ_BEAM, 112, 60, $0
	anim_obj ANIM_OBJ_BEAM, 112, 72, $0
	anim_wait 48
	anim_call BattleAnimSub_Explosions
	anim_wait 24
	anim_ret

BattleAnim_RoyalSaber:
; A charged lance, thrust at the target
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_ICE
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_ICE
	anim_3gfx ANIM_GFX_JAVELIN, ANIM_GFX_HIT, ANIM_GFX_GLOW
	anim_bgp $1b
	anim_sound 0, 1, SFX_ZAP_CANNON
	anim_obj ANIM_OBJ_JAVELIN, 64, 88, $0
.loop
	anim_obj ANIM_OBJ_SHRINKING_GLOW, 76, 82, $0
	anim_wait 16
	anim_loop 2, .loop
	anim_clearobjs
	anim_sound 0, 1, SFX_HORN_ATTACK
	anim_obj ANIM_OBJ_JAVELIN, 64, 88, $8
	anim_wait 9
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $28, $4, $0
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 52, $0
	anim_wait 8
	anim_sound 0, 1, SFX_THUNDER
	anim_obj ANIM_OBJ_SHRINKING_GLOW_YFIX, 136, 52, $0
	anim_wait 32
	anim_ret

BattleAnim_GoldenTriangle:
; A golden triangle that flies off and blows up
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_FIRE
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_YELLOW
	anim_2gfx ANIM_GFX_TRIANGLE, ANIM_GFX_EXPLOSION
	anim_bgp $1b
	anim_sound 0, 1, SFX_THIEF_2
	anim_obj ANIM_OBJ_SPINNING_TRIANGLE, 48, 98, $0
	anim_wait 40
	anim_clearobjs
	anim_sound 0, 1, SFX_HYDRO_PUMP
	anim_obj ANIM_OBJ_SHOOTING_TRIANGLE, 48, 98, $4
	anim_wait 22
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $28, $4, $0
	anim_call BattleAnimSub_Explosions
	anim_wait 24
	anim_ret

BattleAnim_MegaBarrage:
; A volley of missiles
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_FIRE
	anim_2gfx ANIM_GFX_MISSILE, ANIM_GFX_EXPLOSION
.loop
	anim_sound 6, 2, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_MISSILE, 64, 80, $4
	anim_wait 5
	anim_sound 6, 2, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_MISSILE, 56, 100, $4
	anim_wait 5
	anim_sound 6, 2, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_MISSILE, 60, 90, $4
	anim_wait 5
	anim_loop 2, .loop
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $48, $4, $0
	anim_call BattleAnimSub_Explosions
	anim_call BattleAnimSub_Explosions
	anim_wait 24
	anim_ret

BattleAnim_CableCrusher:
; Steel cables wrap around the target and squeeze it
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_METALLIC
	anim_2gfx ANIM_GFX_ROPE, ANIM_GFX_HIT
	anim_sound 6, 2, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_BIND1, 132, 64, $0
	anim_wait 8
	anim_sound 6, 2, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_BIND1, 132, 56, $0
	anim_wait 8
	anim_sound 0, 1, SFX_BIND
	anim_obj ANIM_OBJ_BIND1, 132, 48, $0
	anim_wait 16
	anim_incobj 1
	anim_incobj 2
	anim_incobj 3
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $28, $2, $0
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 52, $0
	anim_wait 48
	anim_ret

BattleAnim_DarkSpear:
; Three dark spears
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_PURPLE
	anim_2gfx ANIM_GFX_JAVELIN, ANIM_GFX_HIT
	anim_bgp $1b
	anim_sound 0, 1, SFX_CURSE
	anim_obj ANIM_OBJ_JAVELIN, 56, 92, $0
	anim_wait 24
	anim_clearobjs
.loop
	anim_sound 6, 2, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_JAVELIN, 56, 92, $8
	anim_wait 11
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $8, $4, $0
	anim_sound 0, 1, SFX_HORN_ATTACK
	anim_obj ANIM_OBJ_HIT_YFIX, 136, 52, $0
	anim_wait 5
	anim_loop 3, .loop
	anim_wait 32
	anim_ret

BattleAnim_DiamondStorm:
; A cloud of diamonds that rains on the target
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_ICE
	anim_1gfx ANIM_GFX_DIAMOND
	anim_bgp $1b
	anim_sound 0, 0, SFX_SHINE
	anim_obj ANIM_OBJ_DIAMOND, 48, 80, $28
	anim_obj ANIM_OBJ_DIAMOND, 48, 80, $5c
	anim_obj ANIM_OBJ_DIAMOND, 48, 80, $10
	anim_obj ANIM_OBJ_DIAMOND, 48, 80, $e8
	anim_obj ANIM_OBJ_DIAMOND, 48, 80, $9c
	anim_obj ANIM_OBJ_DIAMOND, 48, 80, $d0
	anim_wait 6
	anim_obj ANIM_OBJ_DIAMOND, 48, 80, $1c
	anim_obj ANIM_OBJ_DIAMOND, 48, 80, $50
	anim_obj ANIM_OBJ_DIAMOND, 48, 80, $dc
	anim_obj ANIM_OBJ_DIAMOND, 48, 80, $90
	anim_wait 64
FOR x, 1, 11
	anim_sound 16, 2, SFX_SHINE
	anim_incobj x
	anim_wait 2
ENDR
	anim_wait 56
	anim_ret

BattleAnim_TalismanOfLight:
; Talismans stick to the target and light up
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_YELLOW
	anim_3gfx ANIM_GFX_TALISMAN, ANIM_GFX_GLOW, ANIM_GFX_SHINE
	anim_bgp $1b
.loop
	anim_sound 6, 2, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_TALISMAN, 64, 92, $4
	anim_wait 8
	anim_sound 6, 2, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_TALISMAN, 56, 84, $4
	anim_wait 8
	anim_loop 2, .loop
	anim_wait 16
	anim_call BattleAnimSub_HolyBurst
	anim_ret

BattleAnim_SpiritStrike:
; Four fox spirits, one for each element
	anim_2gfx ANIM_GFX_FOX_SPIRIT, ANIM_GFX_GLOW
	anim_bgp $1b
	anim_sound 0, 1, SFX_MOONLIGHT
	anim_obj ANIM_OBJ_FOX_SPIRIT_RED, 48, 92, $0
	anim_wait 10
	anim_obj ANIM_OBJ_FOX_SPIRIT_YELLOW, 48, 92, $0
	anim_wait 10
	anim_sound 0, 1, SFX_MOONLIGHT
	anim_obj ANIM_OBJ_FOX_SPIRIT_BLUE, 48, 92, $0
	anim_wait 10
	anim_obj ANIM_OBJ_FOX_SPIRIT_GREEN, 48, 92, $0
	anim_wait 24
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $2, $0
.loop
	anim_sound 0, 1, SFX_EMBER
	anim_obj ANIM_OBJ_SHRINKING_GLOW_YFIX, 136, 52, $0
	anim_wait 12
	anim_loop 4, .loop
	anim_wait 16
	anim_ret

BattleAnim_DemiDart:
; Throws syringes
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_PURPLE
	anim_2gfx ANIM_GFX_SYRINGE, ANIM_GFX_HIT
.loop
	anim_sound 6, 2, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_SYRINGE, 64, 92, $6
	anim_wait 14
	anim_sound 0, 1, SFX_POISON_STING
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 136, 56, $0
	anim_wait 4
	anim_loop 3, .loop
	anim_wait 24
	anim_ret

BattleAnim_GrislyWing:
; A swarm of bats
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_PURPLE
	anim_2gfx ANIM_GFX_BAT, ANIM_GFX_HIT
.loop
	anim_sound 6, 2, SFX_WING_ATTACK
	anim_obj ANIM_OBJ_BAT, 48, 84, $0
	anim_wait 6
	anim_obj ANIM_OBJ_BAT, 56, 100, $0
	anim_wait 6
	anim_sound 6, 2, SFX_WING_ATTACK
	anim_obj ANIM_OBJ_BAT, 40, 92, $0
	anim_wait 6
	anim_loop 3, .loop
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $2, $0
.loop2
	anim_sound 0, 1, SFX_BITE
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 128, 56, $0
	anim_wait 8
	anim_sound 0, 1, SFX_BITE
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 144, 48, $0
	anim_wait 8
	anim_loop 3, .loop2
	anim_wait 24
	anim_ret

BattleAnim_GroundZero:
; A living missile with a green eye, which takes off in a cloud of smoke
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_FIRE
	anim_3gfx ANIM_GFX_BONE_MISSILE, ANIM_GFX_EXPLOSION, ANIM_GFX_SMOKE
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_BONE_MISSILE_EYE, 60, 88, $0
	anim_obj ANIM_OBJ_BONE_MISSILE, 60, 88, $0
	anim_wait 40
	anim_clearobjs
	anim_sound 0, 1, SFX_HYDRO_PUMP
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $18, $2, $0
	anim_obj ANIM_OBJ_BONE_MISSILE_EYE, 60, 88, $2
	anim_obj ANIM_OBJ_BONE_MISSILE, 60, 88, $2
	anim_obj ANIM_OBJ_BALL_POOF, 44, 96, $10
	anim_wait 34
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $8, $4
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $58, $4, $0
	anim_call BattleAnimSub_Explosions
	anim_call BattleAnimSub_Explosions
	anim_call BattleAnimSub_Explosions
	anim_wait 24
	anim_ret

BattleAnim_GigaCannon:
; A huge shot from each of the two cannons
	anim_2gfx ANIM_GFX_FOCUS_BLAST, ANIM_GFX_EXPLOSION
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_FIRE
	anim_bgp $1b
.loop
	anim_sound 0, 1, SFX_ZAP_CANNON
	anim_obj ANIM_OBJ_FOCUS_BLAST, 56, 80, $6
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $8, $2, $0
	anim_wait 20
	anim_loop 2, .loop
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $38, $4, $0
	anim_call BattleAnimSub_Explosions
	anim_call BattleAnimSub_Explosions
	anim_wait 24
	anim_ret

BattleAnim_WebWrecker:
; A rapid burst of energy from the chest
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_FIRE
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_FIRE
	anim_2gfx ANIM_GFX_AURA_SPHERE, ANIM_GFX_EXPLOSION
	anim_bgp $1b
.loop
	anim_sound 6, 2, SFX_ZAP_CANNON
	anim_obj ANIM_OBJ_AURA_SPHERE, 60, 92, $8
	anim_wait 7
	anim_loop 6, .loop
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $38, $4, $0
	anim_call BattleAnimSub_Explosions
	anim_call BattleAnimSub_Explosions
	anim_wait 24
	anim_ret

BattleAnim_ShadowScythe:
; A scythe appears over the target and swings
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_PURPLE
	anim_2gfx ANIM_GFX_SCYTHE, ANIM_GFX_CUT
	anim_bgp $1b
	anim_sound 0, 1, SFX_CURSE
	anim_obj ANIM_OBJ_SCYTHE, 144, 48, $0
	anim_wait 32
	anim_sound 0, 1, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_LEFT, 152, 40, $0
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $18, $4, $0
	anim_wait 48
	anim_ret

BattleAnim_DarknessZone:
; Darkness closes in on the target
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_SHADOW_BALL
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_PURPLE
	anim_2gfx ANIM_GFX_GLOW_SHADOW, ANIM_GFX_CHARGE
	anim_bgp $1b
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $50, $2, $0
	anim_sound 0, 1, SFX_CURSE
	anim_obj ANIM_OBJ_GROWING_BALL, 136, 52, $0
.loop
	anim_sound 0, 1, SFX_SPITE
	anim_obj ANIM_OBJ_ENERGY_ORB, 136, 52, $0
	anim_wait 4
	anim_obj ANIM_OBJ_ENERGY_ORB, 136, 52, $18
	anim_wait 4
	anim_obj ANIM_OBJ_ENERGY_ORB, 136, 52, $30
	anim_wait 4
	anim_obj ANIM_OBJ_ENERGY_ORB, 136, 52, $8
	anim_wait 4
	anim_obj ANIM_OBJ_ENERGY_ORB, 136, 52, $20
	anim_wait 4
	anim_loop 3, .loop
	anim_wait 24
	anim_ret

BattleAnim_ElectricThread:
; Silk, which then carries a shock
	anim_2gfx ANIM_GFX_WEB, ANIM_GFX_LIGHTNING
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
	anim_sound 6, 2, SFX_MENU
	anim_obj ANIM_OBJ_STRING_SHOT, 64, 80, $0
	anim_wait 4
	anim_obj ANIM_OBJ_STRING_SHOT, 132, 48, $1
	anim_wait 4
	anim_sound 6, 2, SFX_MENU
	anim_obj ANIM_OBJ_STRING_SHOT, 64, 88, $0
	anim_wait 4
	anim_obj ANIM_OBJ_STRING_SHOT, 132, 64, $1
	anim_wait 44
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $4
	anim_sound 0, 1, SFX_THUNDERSHOCK
	anim_obj ANIM_OBJ_SPARKS_CIRCLE_BIG, 136, 56, $0
	anim_wait 72
	anim_ret

BattleAnim_DuoScissor:
; Two pairs of scissors, one after the other
	anim_1gfx ANIM_GFX_CUT
	anim_sound 0, 1, SFX_CUT
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $2, $0
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_LEFT, 142, 36, $0
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_RIGHT, 110, 36, $0
	anim_wait 20
	anim_sound 0, 1, SFX_CUT
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_LEFT, 160, 44, $0
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_RIGHT, 128, 44, $0
	anim_wait 40
	anim_ret

BattleAnim_DimensionScissor:
; Cuts through space itself
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_PURPLE
	anim_1gfx ANIM_GFX_CUT
	anim_bgp $1b
	anim_sound 0, 1, SFX_SPITE
	anim_wait 16
.loop
	anim_sound 0, 1, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_LEFT, 142, 36, $0
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_RIGHT, 110, 36, $0
	anim_wait 8
	anim_sound 0, 1, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_LEFT, 160, 44, $0
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_RIGHT, 128, 44, $0
	anim_wait 24
	anim_loop 2, .loop
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $6
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $28, $4, $0
	anim_sound 0, 1, SFX_CUT
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_LEFT, 150, 40, $0
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_RIGHT, 118, 40, $0
	anim_wait 48
	anim_ret

BattleAnim_DarkSideAttack:
; Missiles in the dark
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_PURPLE
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_PURPLE
	anim_2gfx ANIM_GFX_MISSILE, ANIM_GFX_EXPLOSION
	anim_bgp $1b
.loop
	anim_sound 6, 2, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_MISSILE, 64, 76, $4
	anim_obj ANIM_OBJ_MISSILE, 56, 104, $4
	anim_wait 16
	anim_loop 2, .loop
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $48, $4, $0
	anim_call BattleAnimSub_Explosions
	anim_call BattleAnimSub_Explosions
	anim_wait 24
	anim_ret

BattleAnim_BeastKingsFist:
; The spirit of a roaring lion, thrown with a punch
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_FIRE
	anim_3gfx ANIM_GFX_LION, ANIM_GFX_FIRE, ANIM_GFX_HIT
	anim_bgp $1b
	anim_sound 0, 1, SFX_OUTRAGE
	anim_obj ANIM_OBJ_LION, 60, 88, $0
	anim_wait 40
	anim_clearobjs
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_LION, 60, 88, $4
	anim_wait 20
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $28, $4, $0
	anim_sound 0, 1, SFX_EMBER
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 52, $0
	anim_call BattleAnimSub_FlameBurst
	anim_wait 40
	anim_ret

BattleAnim_PummelWhack:
; A fist of dark energy
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_PURPLE
	anim_2gfx ANIM_GFX_DARK_FIST, ANIM_GFX_HIT
	anim_bgp $1b
	anim_sound 0, 1, SFX_CURSE
	anim_obj ANIM_OBJ_DARK_FIST, 60, 88, $0
	anim_wait 32
	anim_clearobjs
	anim_sound 6, 2, SFX_COMET_PUNCH
	anim_obj ANIM_OBJ_DARK_FIST, 60, 88, $6
	anim_wait 14
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $28, $4, $0
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 52, $0
	anim_wait 8
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_HIT_YFIX, 124, 62, $0
	anim_wait 32
	anim_ret

BattleAnim_CherryBomb:
; Throws cherries which explode
	anim_3gfx ANIM_GFX_CHERRY_BOMB, ANIM_GFX_EXPLOSION, ANIM_GFX_SMOKE
.loop
	anim_sound 16, 2, SFX_VINE_WHIP
	anim_obj ANIM_OBJ_CHERRY_BOMB, 56, 80, $20
	anim_wait 10
	anim_loop 3, .loop
	anim_wait 10
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $2, $0
	anim_call BattleAnimSub_Explosions
	anim_call BattleAnimSub_Explosions
	anim_wait 24
	anim_ret

BattleAnim_RockPunch:
; Three punches, which make pieces of rock fly off
	anim_2gfx ANIM_GFX_ROCKS, ANIM_GFX_HIT
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $2, $0
.loop
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_PUNCH, 136, 52, $0
	anim_wait 6
	anim_sound 0, 1, SFX_STRENGTH
	anim_obj ANIM_OBJ_HIT_YFIX, 136, 52, $0
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 64, $5c
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 64, $e8
	anim_wait 14
	anim_loop 3, .loop
	anim_wait 32
	anim_ret

BattleAnim_GatlingAttack:
; A hail of bullets
	anim_2gfx ANIM_GFX_GLOW, ANIM_GFX_HIT
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $48, $1, $0
.loop
	anim_sound 6, 2, SFX_VICEGRIP
	anim_obj ANIM_OBJ_FLASH_CANNON, 64, 84, $4
	anim_wait 4
	anim_obj ANIM_OBJ_FLASH_CANNON, 64, 90, $4
	anim_wait 4
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 128, 56, $0
	anim_sound 0, 1, SFX_VICEGRIP
	anim_obj ANIM_OBJ_FLASH_CANNON, 64, 87, $4
	anim_wait 4
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 144, 48, $0
	anim_loop 6, .loop
	anim_wait 24
	anim_ret

BattleAnim_PoopToss:
; Exactly that
	anim_2gfx ANIM_GFX_POOP, ANIM_GFX_HIT
.loop
	anim_sound 6, 2, SFX_SLUDGE_BOMB
	anim_obj ANIM_OBJ_POOP, 56, 88, $18
	anim_wait 30
	anim_sound 0, 1, SFX_TOXIC
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 136, 52, $0
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $8, $2, $0
	anim_loop 3, .loop
	anim_wait 24
	anim_ret

BattleAnim_OxygenTorpedo:
; Two torpedoes, which burst into bubbles
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_WATER
	anim_2gfx ANIM_GFX_MISSILE, ANIM_GFX_BUBBLE
.loop
	anim_sound 6, 2, SFX_BUBBLE_BEAM
	anim_obj ANIM_OBJ_MISSILE, 64, 84, $4
	anim_wait 10
	anim_loop 2, .loop
	anim_wait 10
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $28, $4, $0
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 64, $28
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 64, $5c
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 64, $10
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 64, $e8
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 64, $9c
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 64, $d0
	anim_wait 48
	anim_ret

BattleAnim_TerraTriAttack:
; Tri Attack with three triangles, which explode
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_FIRE
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_FIRE
	anim_3gfx ANIM_GFX_TRIANGLE, ANIM_GFX_EXPLOSION, ANIM_GFX_LIGHTNING
	anim_bgp $1b
	anim_sound 0, 1, SFX_THIEF_2
	anim_obj ANIM_OBJ_SPINNING_TRIANGLE, 48, 72, $0
	anim_wait 12
	anim_sound 0, 1, SFX_THIEF_2
	anim_obj ANIM_OBJ_SPINNING_TRIANGLE, 28, 104, $0
	anim_wait 12
	anim_sound 0, 1, SFX_THIEF_2
	anim_obj ANIM_OBJ_SPINNING_TRIANGLE, 68, 104, $0
.loop
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_ICE
	anim_wait 6
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_YELLOW
	anim_wait 6
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_FIRE
	anim_wait 6
	anim_loop 2, .loop
	anim_clearobjs
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $2, $0
	anim_sound 0, 1, SFX_HYDRO_PUMP
	anim_obj ANIM_OBJ_SHOOTING_TRIANGLE, 48, 72, $4
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_ICE
	anim_wait 8
	anim_sound 0, 1, SFX_HYDRO_PUMP
	anim_obj ANIM_OBJ_SHOOTING_TRIANGLE, 44, 104, $4
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_YELLOW
	anim_wait 8
	anim_sound 0, 1, SFX_HYDRO_PUMP
	anim_obj ANIM_OBJ_SHOOTING_TRIANGLE, 68, 96, $4
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_FIRE
	anim_wait 24
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $8, $4
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $48, $4, $0
	anim_sound 0, 1, SFX_THUNDER
	anim_obj ANIM_OBJ_SPARKS_CIRCLE_BIG, 136, 56, $0
	anim_call BattleAnimSub_Explosions
	anim_call BattleAnimSub_Explosions
	anim_call BattleAnimSub_Explosions
	anim_wait 24
	anim_ret

BattleAnim_HeatViper:
; Heat rays from all four arms
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_FIRE
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_FIRE
	anim_2gfx ANIM_GFX_CHARGE, ANIM_GFX_EXPLOSION
	anim_bgp $1b
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $40, $1, $0
.loop
	anim_sound 6, 2, SFX_EMBER
	anim_obj ANIM_OBJ_DRAGON_PULSE, 48, 72, $6
	anim_wait 2
	anim_obj ANIM_OBJ_DRAGON_PULSE, 72, 80, $6
	anim_wait 2
	anim_obj ANIM_OBJ_DRAGON_PULSE, 40, 96, $6
	anim_wait 2
	anim_obj ANIM_OBJ_DRAGON_PULSE, 64, 104, $6
	anim_wait 2
	anim_loop 7, .loop
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $48, $4, $0
	anim_call BattleAnimSub_Explosions
	anim_call BattleAnimSub_Explosions
	anim_wait 24
	anim_ret

BattleAnim_TimeUnlimited:
; A clock runs faster and faster until time stops, and then shatters
	anim_2gfx ANIM_GFX_CLOCK, ANIM_GFX_CUT
	anim_bgp $1b
	anim_obj ANIM_OBJ_CLOCK, 136, 52, $0
.loop
	anim_sound 0, 1, SFX_MENU
	anim_wait 12
	anim_loop 4, .loop
.loop2
	anim_sound 0, 1, SFX_MENU
	anim_wait 6
	anim_loop 4, .loop2
.loop3
	anim_sound 0, 1, SFX_MENU
	anim_wait 4
	anim_loop 4, .loop3
	anim_bgp $e4
	anim_sound 0, 1, SFX_GRAVITY
	anim_wait 40
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $6
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $4, $0
	anim_sound 0, 1, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_LEFT, 152, 36, $0
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_RIGHT, 116, 40, $0
	anim_wait 10
	anim_sound 0, 1, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_LEFT, 164, 48, $0
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_RIGHT, 124, 28, $0
	anim_wait 20
	anim_clearobjs
	anim_wait 24
	anim_ret

BattleAnim_DeathCrystal:
; Dark crystals fly at the target and encase it
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_PURPLE
	anim_2gfx ANIM_GFX_DIAMOND, ANIM_GFX_ICE
	anim_bgp $1b
	anim_sound 0, 0, SFX_CURSE
	anim_obj ANIM_OBJ_DIAMOND, 48, 80, $28
	anim_obj ANIM_OBJ_DIAMOND, 48, 80, $5c
	anim_obj ANIM_OBJ_DIAMOND, 48, 80, $10
	anim_obj ANIM_OBJ_DIAMOND, 48, 80, $e8
	anim_obj ANIM_OBJ_DIAMOND, 48, 80, $9c
	anim_obj ANIM_OBJ_DIAMOND, 48, 80, $d0
	anim_wait 64
FOR x, 1, 7
	anim_sound 16, 2, SFX_SHINE
	anim_incobj x
	anim_wait 4
ENDR
	anim_wait 30
	anim_sound 0, 1, SFX_SPITE
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $2, $0
	anim_obj ANIM_OBJ_ICE_BUILDUP, 136, 74, $10
	anim_wait 72
	anim_ret

BattleAnim_ChronoParadox:
; Opens a rift in space-time
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_PURPLE
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_PURPLE
	anim_2gfx ANIM_GFX_RIFT, ANIM_GFX_CHARGE
	anim_bgp $1b
	anim_sound 0, 1, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_RIFT, 136, 52, $0
	anim_wait 18
	anim_bgeffect ANIM_BG_PSYCHIC, $0, $0, $0
	anim_sound 0, 1, SFX_GRAVITY
.loop
	anim_obj ANIM_OBJ_ENERGY_ORB, 136, 52, $0
	anim_wait 6
	anim_obj ANIM_OBJ_ENERGY_ORB, 136, 52, $18
	anim_wait 6
	anim_obj ANIM_OBJ_ENERGY_ORB, 136, 52, $30
	anim_wait 6
	anim_obj ANIM_OBJ_ENERGY_ORB, 136, 52, $10
	anim_wait 6
	anim_loop 2, .loop
	anim_wait 24
	anim_incbgeffect ANIM_BG_PSYCHIC
	anim_sound 0, 1, SFX_SPITE
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $4
	anim_wait 40
	anim_ret

BattleAnim_VanquishDrive:
; Devours energy, and releases it all at once
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_PURPLE
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_PURPLE
	anim_3gfx ANIM_GFX_CHARGE, ANIM_GFX_FOCUS_BLAST, ANIM_GFX_EXPLOSION
	anim_bgp $1b
.loop
	anim_sound 0, 0, SFX_CURSE
	anim_obj ANIM_OBJ_ENERGY_ORB, 48, 88, $0
	anim_wait 4
	anim_obj ANIM_OBJ_ENERGY_ORB, 48, 88, $18
	anim_wait 4
	anim_obj ANIM_OBJ_ENERGY_ORB, 48, 88, $30
	anim_wait 4
	anim_obj ANIM_OBJ_ENERGY_ORB, 48, 88, $8
	anim_wait 4
	anim_loop 4, .loop
	anim_wait 16
	anim_clearobjs
	anim_sound 6, 2, SFX_ZAP_CANNON
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $10, $2, $0
	anim_obj ANIM_OBJ_FOCUS_BLAST, 56, 88, $4
	anim_wait 26
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $6
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $50, $4, $0
	anim_call BattleAnimSub_Explosions
	anim_call BattleAnimSub_Explosions
	anim_call BattleAnimSub_Explosions
	anim_wait 24
	anim_ret

BattleAnimSub_Explosions:
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1, 120, 40, $0
	anim_wait 5
	anim_obj ANIM_OBJ_EXPLOSION1, 148, 64, $0
	anim_wait 5
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1, 120, 64, $0
	anim_wait 5
	anim_obj ANIM_OBJ_EXPLOSION1, 148, 40, $0
	anim_wait 5
	anim_ret

BattleAnimSub_HolyBurst:
	anim_sound 0, 1, SFX_METRONOME
	anim_obj ANIM_OBJ_SHRINKING_GLOW_YFIX, 136, 52, $0
	anim_wait 4
	anim_obj ANIM_OBJ_GLIMMER_YFIX, 120, 36, $0
	anim_wait 4
	anim_obj ANIM_OBJ_GLIMMER_YFIX, 152, 64, $0
	anim_wait 4
	anim_obj ANIM_OBJ_GLIMMER_YFIX, 120, 64, $0
	anim_wait 4
	anim_obj ANIM_OBJ_GLIMMER_YFIX, 152, 36, $0
	anim_wait 24
	anim_ret

BattleAnimSub_FlameBurst:
	anim_obj ANIM_OBJ_FIRE_BLAST, 136, 56, $1
	anim_obj ANIM_OBJ_FIRE_BLAST, 136, 56, $2
	anim_obj ANIM_OBJ_FIRE_BLAST, 136, 56, $3
	anim_obj ANIM_OBJ_FIRE_BLAST, 136, 56, $4
	anim_obj ANIM_OBJ_FIRE_BLAST, 136, 56, $5
	anim_ret
