MACRO contest_mon
	db \1
	dp \2
	db \3, \4
ENDM

ContestMons:
	;            %, species,   min, max
	contest_mon 15, MINOMON,     7, 18
	contest_mon 15, NYAROMON,    7, 18
	contest_mon 10, WORMMON,     9, 18
	contest_mon 10, TENTOMON,    9, 18
	contest_mon  5, STINGMON,   20, 21
	contest_mon  5, KABUTRIMON, 20, 21
	contest_mon 10, KUNEMON,    10, 16
	contest_mon 10, MUSHROOMON, 10, 17
	contest_mon  5, FANBEEMON,  12, 16
	contest_mon  5, YANMA,      13, 14
	contest_mon  5, KUWAGAMON,  20, 21
	contest_mon  5, PINSIR,     13, 14
ContestMonsEnd:
