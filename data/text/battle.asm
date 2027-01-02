BattleText::

LinkBattleErrorText::
	text "There was a link error."

	para "The game will now be reset."
	prompt

BattleText_PlayerPickedUpPayDayMoney:
	text "<PLAYER> picked up"
	wrap "¥"
	text_decimal wPayDayMoney, 3, 6
	text "!"
	prompt

WildPokemonAppearedText:
	text "A wild "
	stop_compressing_text ; fallthrough
LegendaryAppearedText:
	text_ram wEnemyMonNickname
	wrap "appeared!"
	prompt

GhostAppearedText:
	text "A Ghost appeared!"
	prompt

SilphScopeRevealText:
	text "SilphScope2 unveiled"
	line "the Ghost's identity!"
	prompt

HookedPokemonAttackedText:
	text "The hooked"
	wrap ""
	text_ram wEnemyMonNickname
	wrap "attacked!"
	prompt

PokemonFellFromTreeText:
	text_ram wEnemyMonNickname
	text " fell"
	wrap "out of the tree!"
	prompt

WantsToBattleText::
	text "<ENEMY>"
	wrap "wants to battle!"
	prompt

WantToBattleText::
	text "<ENEMY>"
	wrap "want to battle!"
	prompt

BattleText_WildFled:
	text "Wild "
	stop_compressing_text ; fallthrough
BattleText_LegendaryFled:
	text_ram wEnemyMonNickname
	wrap "fled!"
	prompt

BattleText_EnemyFled:
	text "The foe "
	text_ram wEnemyMonNickname
	wrap "fled!"
	prompt

BattleText_EnemyCantEscape:
	text "<USER>"
	wrap "can't escape!"
	prompt

if DEF(DEBUG)
DealtXDamageText:
	text "Dealt "
	text_decimal wCurDamage, 2, 5
	text " dmg"
	wrap "before roll."
	prompt
endc

HurtByPoisonText:
	text "<USER> is"
	wrap "hurt by poison!"
	done

HurtByBurnText:
	text "<USER> is"
	wrap "hurt by its burn!"
	done

LeechSeedSapsText:
	text "Leech Seed saps"
	wrap "<USER>!"
	prompt

HurtByCurseText:
	text "<USER> is"
	wrap "hurt by the curse!"
	prompt

SandstormHitsText:
	text "<USER> is"
	wrap "buffeted by"
	wrap "the sandstorm!"
	prompt

HailHitsText:
	text "<USER> is"
	wrap "buffeted by"
	wrap "the hail!"
	prompt

PerishCountText:
	text "<USER>'s"
	wrap "Perish count is "
	text_decimal wTextDecimalByte, 1, 1
	text "!"
	prompt

BattleText_UserLostSomeOfItsHP:
	text "<USER>"
	wrap "lost some of its"
	wrap "HP!"
	prompt

BattleText_PickedUpItem:
	; assumes player (enemy might overflow text-wise)
	text "<USER> picked"
	wrap "up "
	text_ram wStringBuffer2
	text "."
	prompt

BattleText_UserRecoveredWithItem:
	text "<USER>"
	wrap "recovered with"
	wrap ""
	text_ram wStringBuffer1
	text "."
	prompt

BattleText_UserAteItem:
	text "<USER>"
	wrap "ate "
	text_ram wStringBuffer1
	text "!"
	prompt

BattleText_UserHurtByItem:
	text "<USER>"
	wrap "was hurt by"
	wrap ""
	text_ram wStringBuffer1
	text "."
	prompt

BattleText_UserItemLetItMoveFaster::
	text "<USER>'s"
	wrap ""
	text_ram wStringBuffer1
	text " let"
	wrap "it move faster!"
	prompt

BattleText_UserRecoveredPPUsing:
	text "<USER>"
	wrap "restored PP of"
	wrap ""
	text_ram wStringBuffer2
	text " using"
	wrap ""
	text_ram wStringBuffer1
	text "!"
	prompt

BrokeLightScreenText:
	text "<USER>"
	wrap "broke the target's"
	wrap "Light Screen!"
	prompt

BrokeReflectText:
	text "<USER>"
	wrap "broke the target's"
	wrap "Reflect!"
	prompt

BattleText_ItemLowered:
	text "The "
	text_ram wStringBuffer1
	wrap "lowered"
	wrap "<USER>'s"
	wrap ""
	text_ram wStringBuffer2
	text "!"
	prompt

BattleText_ItemHarshlyLowered:
	text "The "
	text_ram wStringBuffer1
	wrap "sharply lowered"
	wrap "<USER>'s"
	wrap ""
	text_ram wStringBuffer2
	text "!"
	prompt

BattleText_ItemSeverelyLowered:
	text "The "
	text_ram wStringBuffer1
	wrap "severely lowered"
	wrap "<USER>'s"
	wrap ""
	text_ram wStringBuffer2
	text "!"
	prompt

BattleText_ItemRaised:
	text "The "
	text_ram wStringBuffer1
	wrap "raised"
	wrap "<USER>'s"
	wrap ""
	text_ram wStringBuffer2
	text "!"
	prompt

BattleText_ItemSharplyRaised:
	text "The "
	text_ram wStringBuffer1
	wrap "sharply raised"
	wrap "<USER>'s"
	wrap ""
	text_ram wStringBuffer2
	text "!"
	prompt

BattleText_ItemDrasticallyRaised:
	text "The "
	text_ram wStringBuffer1
	wrap "drastically raised"
	wrap "<USER>'s"
	wrap ""
	text_ram wStringBuffer2
	text "!"
	prompt

BattleText_ItemRaisedCrit:
	text "<USER>"
	wrap "used "
	text_ram wStringBuffer1
	wrap "to get pumped!"
	prompt

BattleText_MegaSolCharged:
	text "<USER>"
	wrap "was charged up!"
	prompt

BattleText_UserChargedWithItem:
	text "<USER>"
	wrap "became charged"
	wrap "using "
	text_ram wStringBuffer1
	text "!"
	prompt

BattleText_UsersFutureSightMissed:
; used when Future Sight can't hit anything because there was
; no target (so <TARGET> is undefined)
	text "The Future Sight arrived!"

	para "But it failed!"
	prompt

BattleText_TargetWasHitByFutureSight:
	text "<TARGET>"
	wrap "took the"
	wrap "Future Sight!"
	prompt

BattleText_MistFaded:
	text_ram wStringBuffer1
	text " #mon's"
	wrap "mist faded!"
	prompt

BattleText_SafeguardFaded:
	text_ram wStringBuffer1
	text " #mon's"
	wrap "Safeguard faded!"
	prompt

BattleText_LightScreenFell:
	text_ram wStringBuffer1
	text " #mon's"
	wrap "Light Screen fell!"
	prompt

BattleText_ReflectFaded:
	text_ram wStringBuffer1
	text " #mon's"
	wrap "Reflect faded!"
	prompt

BattleText_TheRainStopped:
	text "The rain stopped."
	prompt

BattleText_TheSunlightFaded:
	text "The sunlight faded."
	prompt

BattleText_TheSandstormSubsided:
	text "The sandstorm subsided."
	prompt

BattleText_TheHailStopped:
	text "The hail stopped."
	prompt

BattleText_EnemyPkmnFainted:
	text "The foe "
	text_ram wEnemyMonNickname
	wrap "fainted!"
	prompt

GotMoneyForWinningText:
	text "<PLAYER> got ¥"
	text_decimal wBattleReward, 3, 6
	wrap "for winning!"
	prompt

BattleText_EnemyWasDefeated:
	text "<ENEMY>"
	wrap "was defeated!"
	prompt

BattleText_EnemyWereDefeated:
	text "<ENEMY>"
	wrap "were defeated!"
	prompt

TiedAgainstText:
	text "Tied against"
	wrap "<ENEMY>!"
	prompt

SentSomeToMomText:
	text "<PLAYER> got ¥"
	text_decimal wBattleReward, 3, 6
	wrap "for winning!"
	wrap "Sent some to Mom!"
	prompt

SentHalfToMomText:
	text "Sent half to Mom!"
	prompt

SentAllToMomText:
	text "Sent all to Mom!"
	prompt

BattleText_PkmnFainted:
	text_ram wBattleMonNickname
	wrap "fainted!"
	prompt

BattleText_UseNextMon:
	text "Use next #mon?"
	done

LostAgainstText:
	text "Lost against"
	wrap "<ENEMY>!"
	prompt

BattleText_EnemyIsAboutToUseWillPlayerSwitchPkmn:
	text "<ENEMY>"
	wrap "is about to use"
	wrap ""
	text_ram wEnemyMonNickname
	text "."

	para "Will you switch your #mon?"
	done

BattleText_EnemyAreAboutToUseWillPlayerSwitchPkmn:
	text "<ENEMY>"
	wrap "are about to use"
	wrap ""
	text_ram wEnemyMonNickname
	text "."

	para "Will you switch your #mon?"
	done

BattleText_EnemyIsAboutToSwitchWillPlayerSwitchPkmn:
	text "<ENEMY>"
	wrap "is about to switch"
	wrap "#mon."

	para "Will you switch your #mon?"
	done

BattleText_EnemyAreAboutToSwitchWillPlayerSwitchPkmn:
	text "<ENEMY>"
	wrap "are about to"
	wrap "switch #mon."

	para "Will you switch your #mon?"
	done

BattleText_EnemySentOut:
	text "<ENEMY>"
	wrap "sent out"
	wrap ""
	text_ram wEnemyMonNickname
	text "!"
	done

BattleText_TheresNoWillToBattle:
	text "There's no will to battle!"
	prompt

BattleText_AnEGGCantBattle:
	text "A Digi-egg can't battle!"
	prompt

BattleText_CantEscape:
	text "Can't escape!"
	prompt

BattleText_AskForfeitTrainerBattle:
	text "Are you sure you"
	line "want to forfeit?"
	done

BattleText_GotAwaySafely:
	text "Got away safely!"
	prompt

BattleText_UserFledUsingAStringBuffer1:
	text "<USER>"
	wrap "fled using a"
	wrap ""
	text_ram wStringBuffer1
	text "!"
	prompt

BattleText_UserHurtBySpikes:
	text "<USER> is"
	wrap "hurt by spikes!"
	prompt

RecoveredUsingText:
	text "<USER>"
	wrap "recovered using a"
	wrap ""
	text_ram wStringBuffer1
	text "!"
	prompt

AirBalloonPoppedText:
	text "<TARGET>'s"
	wrap "Air Balloon"
	wrap "popped!"
	prompt

BattleText_UsersStringBuffer1Activated:
	text "<USER>'s"
	wrap ""
	text_ram wStringBuffer1
	wrap "activated!"
	prompt

BattleText_ItemsCantBeUsedHere:
	text "Items can't be used here."
	prompt

BattleText_PkmnIsAlreadyOut:
	text_ram wBattleMonNickname
	wrap "is already out."
	prompt

BattleText_PkmnCantBeRecalled:
	text_ram wBattleMonNickname
	wrap "can't be recalled!"
	prompt

BattleText_PkmnCantBeRecalledAbility:
	text_ram wEnemyMonNickname
	text "'s"
	wrap ""
	text_ram wStringBuffer1
	wrap "prevents escape!"
	prompt

BattleText_TheresNoPPLeftForThisMove:
	text "There's no PP left"
	line "for this move!"
	prompt

BattleText_ItemOnlyAllowsMove: ; choice items
	text "The "
	text_ram wStringBuffer1
	wrap "only allows use"
	wrap "of "
	text_ram wStringBuffer2
	text "!"
	prompt

BattleText_MonCanOnlyUseMove:
	text "<USER> can"
	wrap "only use"
	wrap ""
	text_ram wStringBuffer1
	text "!"
	prompt

BattleText_ItemPreventsStatusMoves: ; assault vest
	text "The "
	text_ram wStringBuffer1
	wrap "prevents usage"
	wrap "of status moves!"
	prompt

BattleText_TheMoveIsDisabled:
	text "The move is disabled!"
	prompt

BattleText_PkmnHasNoMovesLeft:
	text_ram wBattleMonNickname
	wrap "has no moves left!"
	done

BattleText_UserEncoreEnded:
	text "<USER>'s"
	wrap "encore ended!"
	prompt

BattleText_StringBuffer1GrewToLevel:
	text_ram wStringBuffer1
	text " grew to"
	wrap "level "
	text_decimal wCurPartyLevel, 1, 3
	text "!"
	text_sound SFX_DEX_FANFARE_50_79
	text_end

BattleText_WildPkmnIsEating:
	text "Wild "
	text_ram wEnemyMonNickname
	wrap "is eating!"
	prompt

BattleText_WildPkmnIsAngry:
	text "Wild "
	text_ram wEnemyMonNickname
	wrap "is angry!"
	prompt

BattleText_ThrewRock:
	text "<PLAYER> threw a"
	wrap "rock."
	prompt

BattleText_ThrewBait:
	text "<PLAYER> threw"
	wrap "some bait."
	prompt

FastAsleepText:
	text "<USER>"
	wrap "is fast asleep!"
	done

WokeUpText:
	text "<USER>"
	wrap "woke up!"
	prompt

WasFrozenText:
	text "<TARGET>"
	wrap "was frozen solid!"
	prompt

FrozenSolidText:
	text "<USER>"
	wrap "is frozen solid!"
	done

FlinchedText:
	text "<USER>"
	wrap "flinched!"
	prompt

MustRechargeText:
	text "<USER>"
	wrap "must recharge!"
	prompt

DisabledNoMoreText:
	text "<USER> is"
	wrap "disabled no more!"
	prompt

IsConfusedText:
	text "<USER>"
	wrap "is confused!"
	prompt

HurtItselfText:
	text "It hurt itself in its confusion!"
	prompt

ConfusedNoMoreText:
	text "<USER> is"
	wrap "confused no more!"
	prompt

BecameConfusedText:
	text "<TARGET>"
	wrap "became confused!"
	prompt

BecameConfusedDueToFatigueText:
	text "<TARGET>"
	wrap "became confused"
	wrap "due to fatigue!"
	prompt

AlreadyConfusedText:
	text "<TARGET> is"
	wrap "already confused!"
	prompt

BattleText_UsersHurtByStringBuffer1:
	text "<USER> is"
	wrap "hurt by"
	wrap ""
	text_ram wStringBuffer1
	text "!"
	prompt

BattleText_UserWasReleasedFromStringBuffer1:
	text "<USER>"
	wrap "was released from"
	wrap ""
	text_ram wStringBuffer1
	text "!"
	prompt

WhirlpoolTrapText:
	text "<TARGET>"
	wrap "was trapped!"
	prompt

FireSpinTrapText:
	text "<TARGET>"
	wrap "was trapped!"
	prompt

WrappedByText:
	text "<TARGET>"
	wrap "was wrapped by"
	wrap "<USER>!"
	prompt

HungOnText:
	text "<TARGET>"
	wrap "hung on with"
	wrap ""
	text_ram wStringBuffer1
	text "!"
	prompt

EnduredText:
	text "<TARGET>"
	wrap "endured the hit!"
	prompt

InLoveWithText:
	text "<USER>"
	wrap "is in love with"
	wrap "<TARGET>!"
	prompt

InfatuationText:
	text "<USER>'s"
	wrap "infatuation kept"
	wrap "it from attacking!"
	prompt

NoLongerInfatuatedText:
	text "<USER>'s"
	wrap "no longer"
	wrap "infatuated!"
	prompt

ObliviousPreventedDestinyKnot:
	text "<USER>'s"
	wrap ""
	text_ram wStringBuffer1
	wrap "prevents"
	wrap ""
	text_ram wStringBuffer2
	wrap "infatuating it!"
	prompt

DestinyKnotInfatuatedUser:
	text "<TARGET>'s"
	wrap ""
	text_ram wStringBuffer1
	wrap "infatuated"
	wrap "<USER>!"
	prompt

DisabledMoveText:
	text "<USER>'s"
	wrap ""
	text_ram wStringBuffer1
	text " is"
	wrap "disabled!"
	prompt

UsedMoveText:
	text "<USER>"
	wrap "used "
	text_ram wStringBuffer2
	text "!"
	done

UsedMoveInsteadText:
	text "<USER>"
	wrap "used "
	text_ram wStringBuffer2
	wrap "instead!"
	done

LoafingAroundText:
	text_ram wBattleMonNickname
	text " is"
	wrap "loafing around."
	prompt

BeganToNapText:
	text_ram wBattleMonNickname
	text " began"
	wrap "to nap!"
	prompt

WontObeyText:
	text_ram wBattleMonNickname
	text " won't"
	wrap "obey!"
	prompt

TurnedAwayText:
	text_ram wBattleMonNickname
	text " turned"
	wrap "away!"
	prompt

IgnoredOrdersText:
	text_ram wBattleMonNickname
	text " ignored"
	wrap "orders!"
	prompt

IgnoredSleepingText:
	text_ram wBattleMonNickname
	text " ignored"
	wrap "orders…sleeping!"
	prompt

NoPPLeftText:
	text "But no PP is left for the move!"
	prompt

HasNoPPLeftText:
	text "<USER>"
	wrap "has no PP left for"
	wrap ""
	text_ram wStringBuffer2
	text "!"
	prompt

WentToSleepText:
	text "<USER>"
	wrap "went to sleep!"
	done

RestedText:
	text "<USER>"
	wrap "fell asleep and"
	wrap "became healthy!"
	done

RegainedHealthText:
	text "<USER>"
	wrap "regained health!"
	prompt

IsHurtText:
	text "<USER>"
	wrap "is hurt!"
	prompt

IsTormentedText:
	text "<TARGET>"
	wrap "is tormented!"
	prompt

AttackMissedText:
	text "<USER>'s"
	wrap "attack missed!"
	prompt

CrashedText:
	text "<USER>"
	wrap "kept going and"
	wrap "crashed!"
	prompt

UnaffectedText:
	text "<TARGET> is"
	wrap "unaffected!"
	prompt

DoesntAffectText:
	text "It doesn't affect"
	wrap "<TARGET>!"
	prompt

CriticalHitText:
	text "A critical hit!"
	prompt

ExtremelyEffectiveText:
	text "It's extremely effective!"
	prompt

SuperEffectiveText:
	text "It's super effective!"
	prompt

NotVeryEffectiveText:
	text "It's not very effective…"
	prompt

MostlyIneffectiveText:
	text "It's mostly ineffective…"
	prompt

TookDownWithItText:
	text "<TARGET>'s"
	wrap "bond took"
	wrap "<USER>"
	wrap "down with it!"
	prompt

RageBuildingText:
	text "<USER>'s"
	wrap "rage is building!"
	prompt

GotAnEncoreText:
	text "<TARGET>"
	wrap "got an encore!"
	prompt

SharedPainText:
	text "The battlers shared pain!"
	prompt

SwappedAbilitiesText:
	text "The battlers swapped abilities!"
	prompt

SwappedItemsText:
	text "The battlers swapped items!"
	prompt

ChangeIntoTypeText:
	text "Change into what move's type?"
	prompt

InvalidTypeChangeText:
	text "You can't choose"
	line "that move's type!"
	prompt

SketchedText:
	text "<USER>"
	wrap "sketched"
	wrap ""
	text_ram wStringBuffer1
	text "!"
	prompt

DestinyBondEffectText:
	text "<USER> is"
	wrap "trying to take its"
	wrap "opponent with it!"
	prompt

BellChimedText:
	text "A bell chimed!"
	prompt

FellAsleepText:
	text "<TARGET>"
	wrap "fell asleep!"
	prompt

AlreadyAsleepText:
	text "<TARGET> is"
	wrap "already asleep!"
	prompt

WasPoisonedText:
	text "<TARGET>"
	wrap "was poisoned!"
	prompt

BadlyPoisonedText:
	text "<TARGET> is"
	wrap "badly poisoned!"
	prompt

AlreadyPoisonedText:
	text "<TARGET> is"
	wrap "already poisoned!"
	prompt

SuckedHealthText:
	text "Sucked health from"
	wrap "<TARGET>!"
	prompt

DreamEatenText:
	text "<TARGET>'s"
	wrap "dream was eaten!"
	prompt

WasBurnedText:
	text "<TARGET>"
	wrap "was burned!"
	prompt

AlreadyBurnedText:
	text "<TARGET> is"
	wrap "already burned!"
	prompt

WontRiseAnymoreText:
	text "<USER>'s"
	wrap ""
	text_ram wStringBuffer2
	text " won't go"
	wrap "any higher!"
	prompt

WontDropAnymoreText:
	text "<USER>'s"
	wrap ""
	text_ram wStringBuffer2
	text " won't go"
	wrap "any lower!"
	prompt

StatRoseText:
	text "<USER>'s"
	wrap ""
	text_ram wStringBuffer2
	text " rose!"
	prompt

StatRoseSharplyText:
	text "<USER>'s"
	wrap ""
	text_ram wStringBuffer2
	text " rose"
	wrap "sharply!"
	prompt

StatRoseDrasticallyText:
	text "<USER>'s"
	wrap ""
	text_ram wStringBuffer2
	text " rose"
	wrap "drastically!"
	prompt

StatFellText:
	text "<USER>'s"
	wrap ""
	text_ram wStringBuffer2
	text " fell!"
	prompt

StatHarshlyFellText:
	text "<USER>'s"
	wrap ""
	text_ram wStringBuffer2
	text " harshly"
	wrap "fell!"
	prompt

StatSeverelyFellText:
	text "<USER>'s"
	wrap ""
	text_ram wStringBuffer2
	text " severely"
	wrap "fell!"
	prompt

FledFromBattleText::
	text "<USER>"
	wrap "fled from battle!"
	prompt

FledInFearText:
	text "<TARGET>"
	wrap "fled in fear!"
	prompt

HitNTimesText:
	text "Hit "
	text_decimal wItemQuantityChangeBuffer, 1, 2
	text " time"
	text_plural
	text "!"
	prompt

MistText:
	text "<USER>'s"
	wrap "shrouded in mist!"
	prompt

ProtectedByItemText:
	text "<TARGET> is"
	wrap "protected by"
	wrap ""
	text_ram wStringBuffer1
	text "."
	prompt

ProtectedByMistText:
	text "<TARGET> is"
	wrap "protected by mist."
	prompt

GettingPumpedText:
	text_pause
	text "<USER> is"
	wrap "getting pumped!"
	prompt

RecoilText:
	text "<USER> is"
	wrap "hit with recoil!"
	prompt

MadeSubstituteText:
	text "<USER>"
	wrap "made a substitute!"
	prompt

HasSubstituteText:
	text "<USER>"
	wrap "has a substitute!"
	prompt

TooWeakSubText:
	text "Too weak to make a substitute!"
	prompt

SubTookDamageText:
	text "The substitute"
	wrap "took damage for"
	wrap "<TARGET>!"
	prompt

SubFadedText:
	text "<TARGET>'s"
	wrap "substitute faded!"
	prompt

WasSeededText:
	text "<TARGET>"
	wrap "was seeded!"
	prompt

EvadedText:
	text "<TARGET>"
	wrap "evaded the attack!"
	prompt

WasDisabledText:
	text "<TARGET>'s"
	wrap ""
	text_ram wStringBuffer2
	text " was"
	wrap "disabled!"
	prompt

CoinsScatteredText:
	text "Coins scattered everywhere!"
	prompt

TransformedTypeText:
	text "<USER>"
	wrap "became the"
	wrap ""
	text_ram wStringBuffer1
	text "-type!"
	prompt

EliminatedStatsText:
	text "All stat changes"
	line "were eliminated!"
	prompt

TransformedText:
	text "<USER>"
	wrap "transformed into"
	wrap ""
	text_ram wStringBuffer1
	text "!"
	prompt

TrickRoomText:
	text "<USER>"
	wrap "twisted the"
	wrap "dimensions!"
	prompt

TrickRoomEndedText:
	text "The twisted dimensions"
	line "returned to normal!"
	prompt

LightScreenEffectText:
	text "<USER>'s"
	wrap "Sp.Def rose!"
	prompt

ReflectEffectText:
	text "<USER>'s"
	wrap "Defense rose!"
	prompt

NothingHappenedText:
	text "But nothing happened."
	prompt

ButItFailedText:
	text "But it failed!"
	prompt

DidntAffectText:
	text "It didn't affect"
	wrap "<TARGET>!"
	prompt

HPIsFullText:
	text "<USER>'s"
	wrap "HP is full!"
	prompt

DraggedOutText:
	text "<USER>"
	wrap "was dragged out!"
	prompt

ParalyzedText:
	text "<TARGET> is"
	wrap "paralyzed! It"
	wrap "might not attack!"
	prompt

FullyParalyzedText:
	text "<USER> is"
	wrap "fully paralyzed!"
	done

AlreadyParalyzedText:
	text "<TARGET> is"
	wrap "already paralyzed!"
	prompt

ProtectedByText:
	text "<TARGET> is"
	wrap "protected by"
	wrap ""
	text_ram wStringBuffer1
	text "!"
	prompt

RegainedStatsWithItem:
	text "<USER>"
	wrap "regained stats"
	wrap "with "
	text_ram wStringBuffer1
	text "!"
	prompt

CuredInfatuationWithItem:
	text "<USER>"
	wrap "cured infatuation"
	wrap "with "
	text_ram wStringBuffer1
	text "!"
	prompt

CuredEncoreWithItem:
	text "<USER>"
	wrap "cured Encore"
	wrap "with "
	text_ram wStringBuffer1
	text "!"
	prompt

CuredDisableWithItem:
	text "<USER>"
	wrap "cured Disable"
	wrap "with "
	text_ram wStringBuffer1
	text "!"
	prompt

StoleText:
	text "<USER>"
	wrap "stole "
	text_ram wStringBuffer1
	wrap "from its foe!"
	prompt

KnockedOffItemText:
	text "<USER>"
	wrap "knocked off"
	wrap ""
	text_ram wStringBuffer1
	text "!"
	prompt

CantEscapeNowText:
	text "<TARGET>"
	wrap "can't escape now!"
	prompt

WasDefrostedText:
	text "<USER>"
	wrap "was defrosted!"
	prompt

PutACurseText:
	text "<USER>"
	wrap "cut its own HP and"
	wrap "put a curse on"
	wrap "<TARGET>!"
	prompt

ProtectedItselfText:
	text "<USER>"
	wrap "protected itself!"
	prompt

ProtectingItselfText:
	text "<TARGET> is"
	wrap "protecting itself!"
	done

SpikesText:
	text "Spikes scattered"
	wrap "all around"
	wrap "<TARGET>!"
	prompt

ToxicSpikesText:
	text "Toxic spikes"
	wrap "scattered around"
	wrap "<TARGET>!"
	prompt

IdentifiedText:
	text "<USER>"
	wrap "identified"
	wrap "<TARGET>!"
	prompt

StartPerishSongText:
	text "#mon that heard the"
	line "song will faint in 3 turns!"
	prompt

StartPerishBodyText:
	text "Both #mon will"
	line "faint in 3 turns!"
	prompt

SandstormBrewedText:
	text "A sandstorm brewed!"
	prompt

HailStartedText:
	text "It started to hail!"
	prompt

BracedItselfText:
	text "<USER>"
	wrap "braced itself!"
	prompt

FellInLoveText:
	text "<TARGET>"
	wrap "fell in love!"
	prompt

CoveredByVeilText:
	text "<USER> is"
	wrap "covered by a veil!"
	prompt

SafeguardProtectText:
	text "<TARGET>"
	wrap "is protected by"
	wrap "Safeguard!"
	prompt

MagnitudeText:
	text "Magnitude "
	text_decimal wTextDecimalByte, 1, 2
	text "!"
	prompt

ReleasedByText:
	text "<USER>"
	wrap "was released by"
	wrap "<TARGET>!"
	prompt

ShedLeechSeedText:
	text "<USER>"
	wrap "shed Leech Seed!"
	prompt

BlewSpikesText:
	text "<USER>"
	wrap "blew away Spikes!"
	prompt

BlewToxicSpikesText:
	text "<USER>"
	wrap "blew away Toxic"
	wrap "Spikes!"
	prompt

DownpourText:
	text "It started to rain!"
	prompt

SunGotBrightText:
	text "The sunlight turned harsh!"
	prompt

BellyDrumText:
	text "<USER>"
	wrap "cut its HP and"
	wrap "maximized Attack!"
	prompt

BellyDrumContraryText:
	text "<USER>"
	wrap "cut its HP and"
	wrap "minimized Attack!"
	prompt

ForesawAttackText:
	text "<USER>"
	wrap "foresaw an attack!"
	prompt

IgnoredOrders2Text:
	text "<USER>"
	wrap "ignored orders!"
	prompt

BecameHealthyText:
	text "<USER>"
	wrap "became healthy!"
	prompt

PlayerAffectionEndureText:
	text "<USER>"
	wrap "toughed it out so"
	wrap "<PLAYER>"
	wrap "wouldn't feel sad!"
	prompt

EnemyAffectionEndureText:
	text "<USER>"
	wrap "toughed it out so"
	wrap "<ENEMY>"
	wrap "wouldn't feel sad!"
	prompt

PlayerAffectionEvasionText:
	text "<USER>"
	wrap "avoided the move"
	wrap "in time with"
	wrap "<PLAYER>'s"
	wrap "shout!"
	prompt

EnemyAffectionEvasionText:
	text "<USER>"
	wrap "avoided the move"
	wrap "in time with"
	wrap "<ENEMY>'s"
	wrap "shout!"
	prompt

PlayerAffectionSelfCureText:
	text "<USER>"
	wrap "became healthy so"
	wrap "<PLAYER>"
	wrap "wouldn't worry!"
	prompt

EnemyAffectionSelfCureText:
	text "<USER>"
	wrap "became healthy so"
	wrap "<ENEMY>"
	wrap "wouldn't worry!"
	prompt

AffectionCriticalText: ; same for both player and enemy
	text "<USER>"
	wrap "landed a critical"
	wrap "hit, wishing to be"
	wrap "praised!"
	prompt

NotifyAirBalloonText:
	text "<USER>"
	wrap "floats in the air"
	wrap "with "
	text_ram wStringBuffer1
	text "!"
	prompt

TraceActivationText:
	text "<USER>"
	wrap "traced"
	wrap ""
	text_ram wStringBuffer1
	text "!"
	prompt

BattleText_IntimidateResisted:
	text "<TARGET>'s"
	wrap ""
	text_ram wStringBuffer1
	wrap "protects it from"
	wrap "Intimidate!"
	prompt

NotifyCloudNine:
	text "The weather was suppressed!"
	prompt

NotifyPressure:
	text "<USER> is"
	wrap "exerting its"
	wrap "pressure!"
	prompt

NotifyMoldBreaker:
	text "<USER>"
	wrap "breaks the mold!"
	prompt

NotifyUnnerve:
	text "<TARGET> is"
	wrap "too afraid to eat"
	wrap "Berries!"
	prompt

NotifyNeutralizingGas:
	text "Neutralizing gas filled the area!"
	prompt

FriskedItemText:
	text "<USER>"
	wrap "frisked its foe"
	wrap "and found a"
	wrap ""
	text_ram wStringBuffer1
	text "!"
	prompt

PickedItemText:
	text "<USER>"
	wrap "picked up"
	wrap ""
	text_ram wStringBuffer1
	text "!"
	prompt

HarvestedItemText:
	text "<USER>"
	wrap "harvested"
	wrap ""
	text_ram wStringBuffer1
	text "!"
	prompt

FirePoweredUpText:
	text "<USER>'s"
	wrap "Fire-type moves"
	wrap "were powered up!"
	prompt

AngerPointMaximizedAttackText:
	text "<USER>"
	wrap "maxed its Attack!"
	prompt

CannotUseText:
	text "<TARGET>"
	wrap "cannot use"
	wrap ""
	text_ram wStringBuffer1
	text "!"
	prompt

ShudderedText:
; since the ability works with the opponent move data,
; it is on the opponent turn mostly
	text "<TARGET>"
	wrap "shuddered!"
	prompt

ForewarnText:
	text "<TARGET>"
	wrap "has "
	text_ram wStringBuffer1
	text "!"
	prompt

BouncedBackText:
	text "<USER>"
	wrap "bounced the"
	wrap ""
	text_ram wStringBuffer1
	text " back!"
	prompt

ItemCantBeStolenText:
	text "<TARGET>'s"
	wrap "item cannot be"
	wrap "stolen!"
	prompt

SuckedUpOozeText:
	text "<USER>"
	wrap "sucked up the"
	wrap "liquid ooze!"
	prompt

BattleText_EnemyWithdrew::
	text "<ENEMY>"
	wrap "withdrew"
	wrap ""
	text_ram wEnemyMonNickname
	text "!"
	prompt

BattleText_WentBackToPlayer:
	text "<USER> went"
	wrap "back to <PLAYER>!"
	prompt

BattleText_WentBackToEnemy:
	text "<USER>"
	wrap "went back to"
	wrap "<ENEMY>!"
	prompt

ScaredText:
	text "<USER> is too"
	wrap "scared to move!"
	prompt

GetOutText:
	text "Ghost: Get out…"
	line "Get out…"
	prompt

CalFinalPkmnText:
CarrieFinalPkmnText:
JackyFinalPkmnText:
EunaFinalPkmnText:
	text "I still have one #mon!"
	prompt

FalknerFinalPkmnText:
	text "We can still do this! Girl power!"
	prompt

BugsyFinalPkmnText:
	text "I will see this through to the"
	line "very end!"
	prompt

WhitneyFinalPkmnText:
	text "Oh la la! Only one left?"

	para "A flower is strongest when it"
	line "blooms alone!"
	prompt

MortyFinalPkmnText:
	text "I won't give up on my partners,"
	line "ever again!"
	prompt

ChuckFinalPkmnText:
	text "Bottom of the ninth, two outs!"
	line "Swing for the fences!"
	prompt

JasmineFinalPkmnText:
	text "I've come back from worse than"
	line "this!"
	prompt

PryceFinalPkmnText:
	text "Last one? No sweat. Momentai!"
	prompt

ClairFinalPkmnText:
	text "Down to one? That's when we do"
	line "our best work!"
	prompt

WillFinalPkmnText:
	text "We Psychics don't give"
	line "up until we reach zero!"
	prompt

KogaFinalPkmnText:
	text "Fwahaha! I've been"
	line "counting on this one"
	cont "from the very beginning!"
	prompt

BrunoFinalPkmnText:
	text "Fight as hard as you"
	line "can 'til you faint!"
	prompt

KarenFinalPkmnText:
	text "This is far from being"
	line "backed into a corner!"
	prompt

ChampionFinalPkmnText:
	text "All right! I thought this"
	line "would never happen!"
	prompt

BrockFinalPkmnText:
	text "It's all right. I'm right here with"
	line "you!"
	prompt

MistyFinalPkmnText:
	text "I'm scared too, but everyone is"
	line "counting on us!"
	prompt

LtSurgeFinalPkmnText:
	text "One partner left? Then it's time"
	line "for plan B!"
	prompt

ErikaFinalPkmnText:
	text "Hey! Don't you dare mess up my"
	line "partner's hair!"
	prompt

JanineFinalPkmnText:
	text "It isn't over. There's always"
	line "hope!"
	prompt

SabrinaFinalPkmnText:
	text "Even a small light can push back"
	line "the darkness!"
	prompt

BlaineFinalPkmnText:
	text "We're not finished. My friends"
	line "wouldn't be, either!"
	prompt

BlueFinalPkmnText:
	text "This is where it gets good!"
	line "Show them your courage!"
	prompt

RedFinalPkmnText: ; text > text
LeafFinalPkmnText:
	text "………………"
	prompt

Rival1_1FinalPkmnText:
	text "…Humph! You're doing"
	line "OK for someone weak."
	prompt

Rival1_2FinalPkmnText:
	text "Say, you've got a lot"
	line "of nerve, coming here…"
	prompt

Rival1_3FinalPkmnText:
	text "Out of desperation,"
	line "weak people sometimes"
	cont "do OK at fighting back."
	prompt

Rival1_4FinalPkmnText:
	text "Hey, hey! Why so serious?"
	prompt

Rival1_5FinalPkmnText:
	text "I see. Seems like it wasn't just"
	line "luck that's gotten you this far."
	prompt

Rival2_1FinalPkmnText:
	text "I see. You weren't coming"
	line "to Kanto just to show off…"
	prompt

Rival2_2FinalPkmnText:
	text "Why?! I've still got one left!"
	prompt

Lyra1_1FinalPkmnText:
	text "You've never had a #mon"
	line "battle before, have you?"

	para "I could explain, but you'll"
	line "learn more from experience."

	para "Do your best,"
	wrap "<PLAYER>!"
	prompt

Lyra1_2FinalPkmnText:
	text "You're learning"
	wrap "quickly, <PLAYER>!"
	prompt

Lyra1_3FinalPkmnText:
	text "OK! Time for my last #mon!"
	prompt

Lyra1_4FinalPkmnText:
	text "Whether I win or lose,"
	line "this has been fun!"
	prompt

Lyra2_1FinalPkmnText:
	text "You've brought me down"
	line "to my last #mon…"
	prompt

Proton1FinalPkmnText:
	text "Seriously, you'd"
	line "chase me this far?"
	prompt

Proton2FinalPkmnText:
	text "Everywhere we go, someone"
	line "always disagrees with us…"
	prompt

Petrel1FinalPkmnText:
	text "What? Am I losing?"
	prompt

Petrel2FinalPkmnText:
	text "Hey, you're good!"
	prompt

Archer1FinalPkmnText:
	text "We can't have you getting in the"
	line "way before Giovanni rejoins us!"
	prompt

Archer2FinalPkmnText:
	text "Ah, you are indeed"
	line "strong, but… I wonder…"
	prompt

Ariana1FinalPkmnText:
	text "Wh… Wha… Why are"
	line "you so strong?!"
	prompt

Ariana2FinalPkmnText:
	text "Hey, what do you"
	line "think you're doing?!"
	prompt

Giovanni1FinalPkmnText:
	text "My #mon is invincible!"
	prompt

Giovanni2FinalPkmnText:
	text "Don't tell me some inexperienced"
	line "kid can possibly be that strong!"
	prompt

ProfOakFinalPkmnText:
	text "Hm! Excellent! But"
	line "we aren't done yet!"
	prompt

ProfElmFinalPkmnText:
	text "It's almost over…"
	prompt

ProfIvyFinalPkmnText:
	text "I'm down, but not out!"
	prompt

MysticalManFinalPkmnText:
	text "Time for a dramatic comeback!"
	prompt

KarateKingFinalPkmnText:
	text "Yaaarggh!"
	prompt

PalmerFinalPkmnText:
	text "Bravo!"
	prompt

ThortonFinalPkmnText:
	text "Wow!"
	prompt

JessieJamesFinalPkmnText:
	text "We have a proud tradition"
	line "of failure to uphold!"
	prompt

LoreleiFinalPkmnText:
	text "You only got a"
	line "taste of my power!"
	prompt

AgathaFinalPkmnText:
	text "Don't assume that"
	line "you've won, child!"
	prompt

StevenFinalPkmnText:
	text "I knew you would be strong…"
	prompt

CynthiaFinalPkmnText:
	text "I won't let this end yet!"
	prompt

InverFinalPkmnText:
	text "You're getting the hang of this!"
	prompt

CherylFinalPkmnText:
	text "I can't keep up with healing…"
	prompt

RileyFinalPkmnText:
	text "Your team! I sense"
	line "your strong aura!"
	prompt

BuckFinalPkmnText:
	text "Now this! This is a"
	line "smoking-hot situation!"
	prompt

MarleyFinalPkmnText:
	text "…My time with you is"
	line "drawing to a close."
	prompt

MiraFinalPkmnText:
	text "Oh, no! You're too much for me!"
	prompt

AnabelFinalPkmnText:
	text "Your talent… It's real."
	prompt

DarachFinalPkmnText:
	text "My last stand! Allez!"
	prompt

CaitlinFinalPkmnText:
	text "Even at this time, I should"
	line "stay cool and collected…"
	prompt

CandelaFinalPkmnText:
	text "Down to the wire! How exciting!"
	prompt

BlancheFinalPkmnText:
	text "I am certainly impressed so far."
	prompt

SparkFinalPkmnText:
	text "You're good! No doubt about it!"
	prompt

FlanneryFinalPkmnText:
	text "Um… what should I do now?"
	prompt

MayleneFinalPkmnText:
	text "This isn't the end, my friend!"
	prompt

MarlonFinalPkmnText:
	text "Awww, dude…"

	para "I know I'm about done, but"
	line "I'm still just so pumped up!"
	prompt

ValerieFinalPkmnText:
	text "Oh my…"
	prompt

KukuiFinalPkmnText:
	text "My soul burns hot, yeah!"
	prompt

PiersFinalPkmnText:
	text "I don't do encores,"
	line "get it?"

	para "Not songs…"
	line "Not moves…"
	cont "Not #mon!"
	prompt

LarryFinalPkmnText:
	text "I always output my best"
	line "results when it's crunch time."
	prompt

BillFinalPkmnText:
	text "Yeehah! What a battle!"
	prompt

YellowFinalPkmnText:
	text "My last #mon…"
	line "Lend me your power!"
	prompt

WalkerFinalPkmnText:
	text "We can still fly!"
	prompt

ImakuniFinalPkmnText:
	text "I'm running away! …I can't?"
	prompt

LawrenceFinalPkmnText:
	text "Inconceivable!"
	prompt

ReiFinalPkmnText:
	text "I'm not done yet."
	prompt
