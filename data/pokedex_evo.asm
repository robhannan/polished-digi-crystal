MACRO evo_text
; key, both lines of what it takes, both lines of the hint
	db \1
	dw \2, \3, \4, \5
ENDM

DEF EVOTEXT_ENTRY_SIZE EQU 9

Pokedex_EvoTexts:
	evo_text EVOLVE_LEVEL, .ReachLevelOnly, .Empty, .GrowHint1, .GrowHint2
	evo_text EVOLVE_ITEM, .UseItem, .Name, .ItemHint1, .ItemHint2
	evo_text EVOTEXT_CREST, .UseCrest, .CrestWarp, .CrestHint1, .CrestHint2
	evo_text EVOLVE_TRADE, .TradeHolding, .Name, .TradeHint1, .TradeHint2
	evo_text EVOLVE_HOLDING, .LevelHolding, .Name, .HoldHint1, .HoldHint2
	evo_text EVOLVE_LOCATION, .LevelAt, .Name, .PlaceHint1, .PlaceHint2
	evo_text EVOLVE_MOVE, .LevelKnowing, .Name, .MoveHint1, .MoveHint2
	evo_text EVOLVE_CRIT, .Crits1, .Crits2, .CritHint1, .CritHint2
	evo_text EVOLVE_PARTY, .LevelWith, .Name, .PartyHint1, .PartyHint2
	evo_text EVOLVE_FAINTED, .Faint1, .Faint2, .FaintHint1, .FaintHint2
	evo_text EVOTEXT_IF + EVO_DAY, .ReachLevel, .ByDay, .DayHint1, .DayHint2
	evo_text EVOTEXT_IF + EVO_NIGHT, .ReachLevel, .AtNight, .NightHint1, .NightHint2
	evo_text EVOTEXT_IF + EVO_FRIENDLY, .ReachLevel, .Friendly, .FriendHint1, .FriendHint2
	evo_text EVOTEXT_IF + EVO_NEGLECTED, .ReachLevel, .Neglected, .NeglectHint1, .NeglectHint2
	evo_text EVOTEXT_IF + EVO_TEN_WINS, .ReachLevel, .Wins, .WinsHint1, .WinsHint2
	evo_text EVOTEXT_IF + EVO_FRIENDLY + EVO_DAY, .ReachLevel, .FriendlyDay, .FriendDayHint1, .FriendDayHint2
	evo_text EVOTEXT_IF + EVO_FRIENDLY + EVO_NIGHT, .ReachLevel, .FriendlyNight, .FriendNightHint1, .FriendNightHint2
	evo_text EVOTEXT_IF + EVO_FRIENDLY + EVO_TEN_WINS, .ReachLevel, .FriendlyWins, .FriendWinsHint1, .FriendWinsHint2
	evo_text EVOTEXT_STAT + ATK_GT_DEF, .ReachLevel, .AttackAbove, .AttackHint1, .AttackHint2
	evo_text EVOTEXT_STAT + ATK_LT_DEF, .ReachLevel, .AttackNotAbove, .DefenseHint1, .DefenseHint2
	evo_text EVOTEXT_HAPPINESS + TR_ANYTIME, .GainLevel, .Friendly, .FriendHint1, .FriendHint2
	evo_text EVOTEXT_HAPPINESS + TR_MORNDAY, .GainLevel, .FriendlyDay, .FriendDayHint1, .FriendDayHint2
	evo_text EVOTEXT_HAPPINESS + TR_EVENITE, .GainLevel, .FriendlyNight, .FriendNightHint1, .FriendNightHint2
	evo_text EVOTEXT_DNA, .Fuse1, .Fuse2, .FuseHint1, .FuseHint2
	evo_text EVOTEXT_DNA_GROUP, .FuseGroup1, .FuseGroup2, .FuseHint1, .FuseGroupHint2
	evo_text EVOTEXT_NONE, .NoRoutes1, .NoRoutes2, .NoRoutes1, .NoRoutes2
	db -1

.Empty: db "@"
.Name: db EVOTEXT_NAME, ".@"

.ReachLevelOnly: db "Reach level ", EVOTEXT_LEVEL, ".@"
.ReachLevel: db "Reach level ", EVOTEXT_LEVEL, "@"
.GainLevel: db "Gain a level@"
.ByDay: db "during the day.@"
.AtNight: db "at night.@"
.Friendly: db "with high friendship.@"
.Neglected: db "with low friendship.@"
.Wins: db "after winning ", EVOTEXT_WINS, " battles.@"
.FriendlyDay: db "by day, with high friendship.@"
.FriendlyNight: db "at night, with high friendship.@"
.FriendlyWins: db "with high friendship, ", EVOTEXT_WINS, " wins.@"
.AttackAbove: db "with Attack above Defense.@"
.AttackNotAbove: db "with Attack not above Defense.@"
.UseItem: db "Use the Digimental of@"
.UseCrest: db "Use the ", EVOTEXT_NAME, "@"
.CrestWarp: db "to warp straight to it.@"
.TradeHolding: db "Trade it while it holds:@"
.LevelHolding: db "Gain a level while holding:@"
.LevelAt: db "Gain a level at this place:@"
.LevelKnowing: db "Gain a level knowing:@"
.LevelWith: db "Gain a level in a party with@"
.Crits1: db "Land three critical hits@"
.Crits2: db "in a single battle.@"
.Faint1: db "From level ", EVOTEXT_LEVEL, ", be fainted@"
.Faint2: db "when a battle is won.@"
.Fuse1: db "DNA with ", EVOTEXT_NAME, ",@"
.Fuse2: db "both at level ", EVOTEXT_LEVEL, " or higher.@"
.FuseGroup1: db "DNA at L", EVOTEXT_LEVEL, " with ", EVOTEXT_MEMBER, ",@"
.FuseGroup2: db EVOTEXT_MEMBER, " and ", EVOTEXT_MEMBER, ".@"
.NoRoutes1: db "It does not evolve@"
.NoRoutes2: db "any further.@"

.GrowHint1: db "Hint: It only needs to@"
.GrowHint2: db "grow stronger.@"
.ItemHint1: db "Hint: The right Digimental@"
.ItemHint2: db "awakens it.@"
.CrestHint1: db "Hint: One of the Crests@"
.CrestHint2: db "lets it skip ahead.@"
.TradeHint1: db "Hint: Trade it along with@"
.TradeHint2: db "something special.@"
.HoldHint1: db "Hint: It needs to hold@"
.HoldHint2: db "something special.@"
.PlaceHint1: db "Hint: It changes in@"
.PlaceHint2: db "a certain place.@"
.MoveHint1: db "Hint: It has to know@"
.MoveHint2: db "a certain move.@"
.CritHint1: db "Hint: It has to strike@"
.CritHint2: db "where it hurts.@"
.PartyHint1: db "Hint: It needs to travel@"
.PartyHint2: db "with the right friend.@"
.FaintHint1: db "Hint: Falling in battle is@"
.FaintHint2: db "not the end for it.@"
.DayHint1: db "Hint: It changes while@"
.DayHint2: db "the sun is up.@"
.NightHint1: db "Hint: It changes@"
.NightHint2: db "after dark.@"
.FriendHint1: db "Hint: It wants to be@"
.FriendHint2: db "your closest friend.@"
.NeglectHint1: db "Hint: It turns out this way@"
.NeglectHint2: db "if nobody cares for it.@"
.WinsHint1: db "Hint: It grows strong@"
.WinsHint2: db "by winning battles.@"
.FriendDayHint1: db "Hint: A close friend may@"
.FriendDayHint2: db "change while the sun is up.@"
.FriendNightHint1: db "Hint: A close friend may@"
.FriendNightHint2: db "change after dark.@"
.FriendWinsHint1: db "Hint: It wants a friend to@"
.FriendWinsHint2: db "win many battles with.@"
.AttackHint1: db "Hint: It relies on@"
.AttackHint2: db "its Attack.@"
.DefenseHint1: db "Hint: It relies on@"
.DefenseHint2: db "its Defense.@"
.FuseHint1: db "Hint: It can fuse with@"
.FuseHint2: db "another Digimon.@"
.FuseGroupHint2: db "three other Digimon.@"
