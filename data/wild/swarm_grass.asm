; swarms in grass

; Dunsparce swarm
	def_grass_wildmons DARK_CAVE_VIOLET_ENTRANCE
	db 4 percent ; encounter rate
	; morn
	wildmon 3, GOTSUMON
	wildmon 3, KUDAMON, DUDUNSPARCE_THREE_SEGMENT_FORM
	wildmon 2, PAGUMON
	wildmon 2, GOTSUMON
	wildmon 2, KUDAMON, DUDUNSPARCE_TWO_SEGMENT_FORM
	wildmon 4, KUDAMON, DUDUNSPARCE_THREE_SEGMENT_FORM
	wildmon 4, KUDAMON, DUDUNSPARCE_TWO_SEGMENT_FORM
	; day
	wildmon 3, GOTSUMON
	wildmon 3, KUDAMON, DUDUNSPARCE_THREE_SEGMENT_FORM
	wildmon 2, PAGUMON
	wildmon 2, GOTSUMON
	wildmon 2, KUDAMON, DUDUNSPARCE_TWO_SEGMENT_FORM
	wildmon 4, KUDAMON, DUDUNSPARCE_THREE_SEGMENT_FORM
	wildmon 4, KUDAMON, DUDUNSPARCE_TWO_SEGMENT_FORM
	; nite
	wildmon 3, GOTSUMON
	wildmon 3, KUDAMON, DUDUNSPARCE_THREE_SEGMENT_FORM
	wildmon 2, PAGUMON
	wildmon 2, GOTSUMON
	wildmon 2, KUDAMON, DUDUNSPARCE_TWO_SEGMENT_FORM
	wildmon 4, KUDAMON, DUDUNSPARCE_THREE_SEGMENT_FORM
	wildmon 4, KUDAMON, DUDUNSPARCE_TWO_SEGMENT_FORM
	end_grass_wildmons

; Yanma swarm
	def_grass_wildmons ROUTE_35
	db 10 percent ; encounter rate
	; morn
	wildmon 12, BIYOMON
	wildmon 12, VEEMON
	wildmon 12, YANMA
	wildmon 14, YANMA
	wildmon 14, WORMMON
	wildmon 10, DITTO
	wildmon 10, DITTO
	; day
	wildmon 12, BIYOMON
	wildmon 12, VEEMON
	wildmon 12, YANMA
	wildmon 14, YANMA
	wildmon 14, WORMMON
	wildmon 10, DITTO
	wildmon 10, DITTO
	; nite
	wildmon 12, BIYOMON
	wildmon 12, VEEMON
	wildmon 12, YANMA
	wildmon 14, YANMA
	wildmon 14, POROMON
	wildmon 10, DITTO
	wildmon 10, DITTO
	end_grass_wildmons

	db -1 ; end
