MACRO unique_moves
	db \1 ; landmark
	if _NARG == 4
		dp \2, \3 ; species, form
		db \4 ; move
	else
		dp \2 ; species
		db \3 ; move
	endc
ENDM

; TODO: finish unique moves
UniqueWildMoves:
	; event mons (100% chance, see engine/battle/unique_wild_moves.asm)
	unique_moves MAHOGANY_TOWN,    INFERMON,   EXPLOSION    ; TeamRocketBaseB1F
	unique_moves MAHOGANY_TOWN,    LADYDVIMON, EXPLOSION    ; TeamRocketBaseB1F
	unique_moves MAHOGANY_TOWN,    GOTSUMON,   EXPLOSION    ; TeamRocketBaseB1F
	unique_moves UNION_CAVE,       SEADRAMON,  SHELL_SMASH  ; UnionCaveB2F, Fridays
	; wild mons
	unique_moves CHERRYGROVE_BAY,  CORSOLA,    SUCKER_PUNCH ; HGSS tutor move
	unique_moves SPROUT_TOWER,     LALAMON,    GROWTH       ; knows Growth early
	unique_moves ROUTE_32_COAST,   RAIDRAMON,  PURSUIT      ; Prism tutor move
	unique_moves RUINS_OF_ALPH,    SHAKKOUMON, ANCIENTPOWER ; Sw/Sh move
	unique_moves SLOWPOKE_WELL,    OTAMAMON,   GROWTH       ; Prism tutor move
	unique_moves ILEX_FOREST,      0,          0
	unique_moves ROUTE_34_COAST,   STARYU,     DREAM_EATER  ; new move
	unique_moves STORMY_BEACH,     VIKEMON,    0
	unique_moves MURKY_SWAMP,      MISDREAVUS, SUCKER_PUNCH ; HGSS tutor move
	unique_moves MAGNET_TUNNEL,    HAGURUMON,  PSYBEAM      ; new move
	unique_moves GOLDENROD_HARBOR, SERAPHIMON, ENCORE       ; Dream World move
	unique_moves ROUTE_35_COAST,   0,          0
	unique_moves NATIONAL_PARK,    0,          0
	unique_moves TIN_TOWER,        0,          0
	unique_moves BURNED_TOWER,     0,          0
	unique_moves WHIRL_ISLANDS,    0,          0
	unique_moves CLIFF_CAVE,       0,          0
	unique_moves QUIET_CAVE,       MUNCHLAX,   GIGA_IMPACT  ; Snorlax move
	unique_moves MT_MORTAR,        0,          0
	unique_moves LAKE_OF_RAGE,     SWIMMON,    HYDRO_PUMP   ; Pokéwalker move
	unique_moves ICE_PATH,         0,          0
	unique_moves DRAGONS_DEN,      0,          0
	unique_moves DARK_CAVE,        0,          0
	unique_moves SILVER_CAVE,      EBONWUMON,  DRAGON_DANCE ; event move
	unique_moves VIRIDIAN_FOREST,  GATOMON,    DISARM_VOICE ; Sketch-breed move
	unique_moves MT_MOON,          0,          0
	unique_moves CERULEAN_CAVE,    CYBRDRAMON, METRONOME    ; RBY TM move
	unique_moves CERULEAN_CAVE,    GOLEMON,    METRONOME    ; RBY TM move
	unique_moves CERULEAN_CAVE,    KRYSALIMON, METRONOME    ; RBY TM move
	unique_moves CERULEAN_CAVE,    MGARGOMON,  METRONOME    ; RBY TM move
	unique_moves CERULEAN_CAPE,    TAOMON,     METRONOME    ; RBY TM move
	unique_moves DIGLETTS_CAVE,    WARGREYMON, SCREECH      ; Sw/Sh move
	unique_moves ROCK_TUNNEL,      ELECTABUZZ, METRONOME    ; RBY TM move
	unique_moves DIM_CAVE,         MONOCROMON, SUCKER_PUNCH ; HGSS tutor move
	unique_moves DIM_CAVE,         APOCALYMON, CRUNCH       ; Prism tutor move
	unique_moves SOUL_HOUSE,       KERAMON,    MOONBLAST    ; Prism tutor move
	unique_moves SOUL_HOUSE,       MISDREAVUS, HEAL_BELL    ; HGSS tutor move
	unique_moves LAV_RADIO_TOWER,  MTLSEADRMN, PERISH_SONG  ; Dream World move
	unique_moves LUCKY_ISLAND,     EATER,      TRI_ATTACK   ; RBY TM move
	unique_moves LUCKY_ISLAND,     VEEMON,     0
	unique_moves SAFARI_ZONE,      SHURIMON,   LEECH_SEED   ; Dream World move (hub)
	unique_moves SAFARI_ZONE,      TAUROS,     STOMP        ; RBY move (east)
	unique_moves SAFARI_ZONE,      PINSIR,     SLASH        ; RBY move (north)
	unique_moves SAFARI_ZONE,      AQUILAMON,  0            ; (west)
	unique_moves URAGA_CHANNEL,    PLESIOMON,  RECOVER      ; TCG move
	unique_moves SCARY_CAVE,       DMIDEVIMON, HYPNOSIS     ; Dream World move
	unique_moves SCARY_CAVE,       ZUDOMON,    SUCKER_PUNCH ; HGSS tutor move
	unique_moves SEAFOAM_ISLANDS,  JYNX,       METRONOME    ; RBY TM move
	unique_moves POKEMON_MANSION,  MYOTISMON,  CRUNCH       ; Prism tutor move
	unique_moves POKEMON_MANSION,  SKLGREYMON, NASTY_PLOT   ; Prism tutor move
	unique_moves CINNABAR_VOLCANO, MAGMAR,     METRONOME    ; RBY TM move
	unique_moves TOHJO_FALLS,      0,          0
	unique_moves VICTORY_ROAD,     0,          0
	unique_moves SHAMOUTI_ISLAND,  0,          0
	unique_moves BEAUTIFUL_BEACH,  0,          0
	unique_moves ROCKY_BEACH,      DONPHAN,    LOW_KICK     ; HGSS tutor move
	unique_moves NOISY_FOREST,     FANBEEMON,  PAIN_SPLIT   ; HGSS tutor move
	unique_moves SHRINE_RUINS,     BOARMON,    METRONOME    ; RBY TM move
	unique_moves SHAMOUTI_TUNNEL,  DMIDEVIMON, OUTRAGE      ; Prism tutor move
	unique_moves WARM_BEACH,       SEADRA,     FLAMETHROWER ; new move
	unique_moves SHAMOUTI_COAST,   0,          0
	unique_moves FIRE_ISLAND,      HOUNDOOM,   SUCKER_PUNCH ; HGSS tutor move
	unique_moves ICE_ISLAND,       WEAVILE,    LOW_KICK     ; HGSS tutor move
	unique_moves LIGHTNING_ISLAND, DIABOROMON, SUCKER_PUNCH ; HGSS tutor move
	unique_moves ROUTE_23,         GYARADOS,   POWER_WHIP   ; Sw/Sh TR move
	unique_moves ROUTE_44,         GARUDAMON,  ROCK_BLAST   ; new move
	unique_moves ROUTE_49,         PHOENIXMON, CONFUSE_RAY  ; Prism tutor move
	unique_moves YELLOW_FOREST,    GATOMON,    PLAIN_FORM,        FLY  ; Yellow special move, assumed only Gatomon can learn Fly
	unique_moves YELLOW_FOREST,    GATOMON,    PIKACHU_SURF_FORM, SURF ; Yellow special move, assumed only Gatomon can learn Surf
	db -1
