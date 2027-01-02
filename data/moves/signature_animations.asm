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

BattleAnimSub_FlameBurst:
	anim_obj ANIM_OBJ_FIRE_BLAST, 136, 56, $1
	anim_obj ANIM_OBJ_FIRE_BLAST, 136, 56, $2
	anim_obj ANIM_OBJ_FIRE_BLAST, 136, 56, $3
	anim_obj ANIM_OBJ_FIRE_BLAST, 136, 56, $4
	anim_obj ANIM_OBJ_FIRE_BLAST, 136, 56, $5
	anim_ret
