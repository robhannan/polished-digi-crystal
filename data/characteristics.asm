Characteristics:
	table_width 2
	dw .Chara_HP0
	dw .Chara_HP1
	dw .Chara_HP2
	dw .Chara_HP3
	dw .Chara_HP4
	dw .Chara_Atk0
	dw .Chara_Atk1
	dw .Chara_Atk2
	dw .Chara_Atk3
	dw .Chara_Atk4
	dw .Chara_Def0
	dw .Chara_Def1
	dw .Chara_Def2
	dw .Chara_Def3
	dw .Chara_Def4
	dw .Chara_SAt0
	dw .Chara_SAt1
	dw .Chara_SAt2
	dw .Chara_SAt3
	dw .Chara_SAt4
	dw .Chara_SDf0
	dw .Chara_SDf1
	dw .Chara_SDf2
	dw .Chara_SDf3
	dw .Chara_SDf4
	dw .Chara_Spe0
	dw .Chara_Spe1
	dw .Chara_Spe2
	dw .Chara_Spe3
	dw .Chara_Spe4
	assert_table_length NUM_STATS * 5

.Chara_HP0:
	db   "Loves to eat@"
.Chara_HP1:
	db   "Takes plenty of"
	next1 "siestas@"
.Chara_HP2:
	db   "Nods off a lot@"
.Chara_HP3:
	db   "Scatters things"
	next1 "often@"
.Chara_HP4:
	db   "Likes to relax@"

.Chara_Atk0:
	db   "Proud of its power@"
.Chara_Atk1:
	db   "Likes to thrash"
	next1 "about@"
.Chara_Atk2:
	db   "A little quick"
	next1 "tempered@"
.Chara_Atk3:
	db   "Likes to fight@"
.Chara_Atk4:
	db   "Quick tempered@"

.Chara_Def0:
	db   "Sturdy body@"
.Chara_Def1:
	db   "Capable of taking"
	next1 "hits@"
.Chara_Def2:
	db   "Highly persistent@"
.Chara_Def3:
	db   "Good endurance@"
.Chara_Def4:
	db   "Good perseverance@"

.Chara_SAt0:
	db   "Highly curious@"
.Chara_SAt1:
	db   "Mischievous@"
.Chara_SAt2:
	db   "Thoroughly cunning@"
.Chara_SAt3:
	db   "Often lost in"
	next1 "thought@"
.Chara_SAt4:
	db   "Very finicky@"

.Chara_SDf0:
	db   "Strong willed@"
.Chara_SDf1:
	db   "Somewhat vain@"
.Chara_SDf2:
	db   "Strongly defiant@"
.Chara_SDf3:
	db   "Hates to lose@"
.Chara_SDf4:
	db   "Somewhat stubborn@"

.Chara_Spe0:
	db   "Likes to run@"
.Chara_Spe1:
	db   "Alert to sounds@"
.Chara_Spe2:
	db   "Impetuous and silly@"
.Chara_Spe3:
	db   "Somewhat of a"
	next1 "clown@"
.Chara_Spe4:
	db   "Quick to flee@"
