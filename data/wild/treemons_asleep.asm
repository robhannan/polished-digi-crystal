; Used by CheckSleepingTreeMon

AsleepTreeMons:
	table_width 1
	dr .Morn
	dr .Day
	dr .Nite
	dr .Eve
	assert_table_length NUM_DAYTIMES
.Nite
.Eve
	dp MINOMON
	dp WORMMON
	dp STINGMON
	dp NYAROMON
	dp TENTOMON
	dp KABUTRIMON
	dp TOKOMON
	dp GAZIMON
	dp CHUUMON
	dp GUMMYMON
	db 0 ; end

.Morn
.Day
	dp KUNEMON
	dp POROMON
	dp HAWKMON
	dp KOKOMON
	dp SHADRAMON
	db 0 ; end
