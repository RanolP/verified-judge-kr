# 규칙 추가 2027-01 (규칙 공백 1,741쟁점)

> 추가할 때의 기록이다. 그 뒤의 강도 점검(`proof_strength_2027-01.md`)에서 규칙 이름과 목표, 증명 여부가 바뀐 것이 있다.

`unproved_kind = rule_gap`인 1,725쟁점과, 하급심 보강(`lower_court_2027-01.md`)에서 규칙 공백으로 넘어온 16쟁점을 영역별로 다시 보았다. 영역마다 에이전트 한 명이 `Rules.lean`과 `rules.json`에 일반 규칙을 더하고 증명했고, 만들지 않은 에이전트가 새 규칙과 증명을 전부 다시 보았다. **사람 검토 전이다.**

- 새 증명 480건. 작업자가 증명한 548건 가운데 검토에서 68건을 내렸다.
- 판단 전제 없음 414, 있음 66.

| 결론을 가르는 새 규칙의 근거 | 증명 | 그중 약한 목표 |
|---|---:|---:|
| 조문 | 55 | 38 |
| 다른 판결의 법리 | 156 | 86 |
| 이 판결에만 있는 법리 | 269 | 134 |
| 합계 | 480 | 258 |

- "이 판결에만 있는 법리"로 한 증명은 법리와 결론이 같은 판결에서 나왔으므로 독립한 검증이 아니다.
- "다른 판결"에는 그 판결을 인용한 뒤의 판결을 근거로 삼은 것도 있다. 영역별 `rules_notes.md`에 적었다.
- 검증용·hold-out 판결을 보고 규칙을 더했으므로 세트 이름과 관계없이 모두 사후 검증이다.
- 규칙은 판결이나 조문이 말한 범위로 좁혀 적었다. 조문 원문이나 근거 판결을 찾지 못한 곳은 `rules_notes.md`의 "2027-01 규칙 추가" 절에 "원문 미확인"으로 적었다.

미증명으로 남은 1193쟁점: 결정적 단계가 평가라 규칙으로 끌어낼 수 없음 948, 폐기된 법리·파기된 판결·영역 밖 127, 규칙은 쓸 수 있으나 사실이 없음 116, 근거는 있으나 증명하지 않음 2.

## 영역별

| 영역 | 본 쟁점 | 새 증명 | 조문 | 다른 판결 | 이 판결뿐 |
|---|---:|---:|---:|---:|---:|
| shmeet376 | 58 | 33 | 5 | 14 | 14 |
| inh60 | 63 | 28 | 3 | 16 | 9 |
| lease3 | 42 | 24 | 0 | 10 | 14 |
| rent21 | 36 | 21 | 0 | 9 | 12 |
| cit40 | 35 | 21 | 3 | 11 | 7 |
| gift38 | 32 | 20 | 5 | 8 | 7 |
| acq7 | 25 | 16 | 3 | 2 | 11 |
| seiz246 | 25 | 13 | 3 | 4 | 6 |
| vat17 | 34 | 13 | 4 | 2 | 7 |
| nts45 | 17 | 13 | 0 | 4 | 9 |
| cit28 | 37 | 13 | 1 | 3 | 9 |
| cba32 | 25 | 12 | 0 | 2 | 10 |
| pit96 | 21 | 12 | 3 | 3 | 6 |
| coown265 | 24 | 11 | 0 | 9 | 2 |
| broker33 | 30 | 11 | 1 | 1 | 9 |
| metro13 | 17 | 10 | 2 | 3 | 5 |
| vat6 | 67 | 9 | 3 | 4 | 2 |
| pit_onehouse | 13 | 9 | 2 | 1 | 6 |
| devcharge5 | 26 | 9 | 0 | 3 | 6 |
| plan48 | 36 | 9 | 1 | 1 | 7 |
| prov288 | 39 | 9 | 0 | 1 | 8 |
| guar428 | 11 | 7 | 0 | 4 | 3 |
| mort360 | 14 | 6 | 0 | 1 | 5 |
| empins70 | 13 | 6 | 0 | 4 | 2 |
| ntc9 | 14 | 6 | 1 | 5 | 0 |
| pit98 | 7 | 5 | 0 | 1 | 4 |
| tort766 | 16 | 5 | 0 | 1 | 4 |
| parent847 | 16 | 5 | 1 | 3 | 1 |
| minwage6 | 13 | 5 | 0 | 2 | 3 |
| cit52 | 15 | 5 | 0 | 1 | 4 |
| pit88 | 12 | 5 | 0 | 2 | 3 |
| nts26 | 6 | 5 | 1 | 0 | 4 |
| stateprop72 | 7 | 5 | 0 | 0 | 5 |
| med66 | 40 | 4 | 1 | 0 | 3 |
| corpnull429 | 10 | 4 | 1 | 1 | 2 |
| jeop326 | 4 | 4 | 0 | 1 | 3 |
| copyright | 83 | 4 | 1 | 0 | 3 |
| nts39 | 11 | 4 | 0 | 2 | 2 |
| vat29 | 20 | 4 | 1 | 2 | 1 |
| pit104 | 6 | 4 | 1 | 0 | 3 |
| badcheck2 | 9 | 4 | 0 | 3 | 1 |
| gift45 | 21 | 4 | 0 | 0 | 4 |
| overt56 | 21 | 4 | 0 | 1 | 3 |
| nts15 | 5 | 3 | 0 | 0 | 3 |
| rehab152 | 3 | 3 | 0 | 1 | 2 |
| defamation | 93 | 3 | 0 | 1 | 2 |
| pit127 | 40 | 3 | 1 | 0 | 2 |
| gift48 | 7 | 3 | 0 | 0 | 3 |
| cit67 | 23 | 3 | 0 | 2 | 1 |
| pit17 | 7 | 3 | 0 | 0 | 3 |
| nts47 | 14 | 3 | 1 | 1 | 1 |
| cit25 | 27 | 3 | 2 | 0 | 1 |
| prop107 | 9 | 2 | 0 | 1 | 1 |
| cit93 | 39 | 2 | 0 | 0 | 2 |
| nts55 | 8 | 2 | 0 | 0 | 2 |
| pit39 | 6 | 2 | 0 | 0 | 2 |
| admappeal27 | 8 | 2 | 1 | 1 | 0 |
| pit20 | 28 | 2 | 0 | 1 | 1 |
| vat21 | 7 | 2 | 1 | 1 | 0 |
| opens65 | 5 | 2 | 0 | 0 | 2 |
| admproc21 | 4 | 2 | 0 | 0 | 2 |
| cit41 | 15 | 2 | 0 | 0 | 2 |
| cit19 | 30 | 1 | 0 | 1 | 0 |
| nts14 | 68 | 1 | 1 | 0 | 0 |
| farm69 | 2 | 1 | 0 | 0 | 1 |
| gift2 | 5 | 1 | 0 | 0 | 1 |
| inh13 | 2 | 1 | 0 | 1 | 0 |
| nts81 | 6 | 1 | 0 | 0 | 1 |
| mil88 | 20 | 1 | 0 | 0 | 1 |
| agg3 | 27 | 1 | 0 | 0 | 1 |
| wage36 | 4 | 1 | 1 | 0 | 0 |
| pit101 | 11 | 1 | 0 | 0 | 1 |
| pit80 | 7 | 1 | 0 | 0 | 1 |
| nts48 | 50 | 1 | 0 | 0 | 1 |
| design33 | 2 | 0 | 0 | 0 | 0 |
| traffic3 | 2 | 0 | 0 | 0 | 0 |
| vat26 | 41 | 0 | 0 | 0 | 0 |
| dui44 | 9 | 0 | 0 | 0 | 0 |
| acq10 | 1 | 0 | 0 | 0 | 0 |
| vat3 | 11 | 0 | 0 | 0 | 0 |
| gift35 | 1 | 0 | 0 | 0 | 0 |
| sale573 | 1 | 0 | 0 | 0 | 0 |
| nts22 | 2 | 0 | 0 | 0 | 0 |
| adm19 | 1 | 0 | 0 | 0 | 0 |
| cit34 | 11 | 0 | 0 | 0 | 0 |
| confisc48 | 3 | 0 | 0 | 0 | 0 |
| pit94 | 2 | 0 | 0 | 0 | 0 |
| ltx106 | 3 | 0 | 0 | 0 | 0 |

## 새 증명

| 영역 | 쟁점 | 목표 | 근거 | 판단 전제 | 비고 |
|---|---|---|---|---:|---|
| acq7 | 2003두13342-1 | `TimeBarred w` | 이 판결뿐 | 1 | 검토에서 고침 |
| acq7 | 2004두6426-1 | `¬ VehicleNotEndUser w` | 이 판결뿐 | 0 | 약함 |
| acq7 | 2008두19468-1 | `¬ DeemedMembers w` | 조문 | 0 | 약함 |
| acq7 | 2010두1804-1 | `PurchasedAllNonMember w` | 이 판결뿐 | 0 | 약함 |
| acq7 | 2011두27551-1 | `Acquired w ∧ ClaimStands w` | 다른 판결 | 0 | 약함, 검토에서 고침, 하급심 사실 |
| acq7 | 2011두532-1 | `¬ Liable w ∧ ¬ InspectionTiming w` | 이 판결뿐 | 0 |  |
| acq7 | 2012두19229-1 | `CorpHeldAtShareDay w` | 이 판결뿐 | 0 | 약함 |
| acq7 | 2015두57345-1 | `Acquired w ∧ ClaimStands w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| acq7 | 2017두74672-1 | `InheritanceRate w 28 ∧ ¬ BaseRateSpecial w` | 조문 | 0 | 약함, 검토에서 고침 |
| acq7 | 2019두53075-1 | `AcquiredOn w w.date ∧ WithinPeriod w` | 이 판결뿐 | 0 | 약함 |
| acq7 | 2025두33508-1 | `AcquiredOn w w.date` | 이 판결뿐 | 0 | 약함 |
| acq7 | 78누204-1 | `ClaimStands w` | 이 판결뿐 | 0 | 약함 |
| acq7 | 82누515-1 | `TaxableTrees w` | 다른 판결 | 0 | 약함 |
| acq7 | 85누10-1 | `LuxuryAttributed w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| acq7 | 91누6399-1 | `¬ GroupedWithHolder w` | 조문 | 0 | 약함, 검토에서 고침 |
| acq7 | 92누11138-1 | `ReorgBlocked w` | 이 판결뿐 | 0 | 검토에서 고침 |
| admappeal27 | 2019구단1835-1 | `IacPast w` | 조문 | 0 | 약함, 검토에서 고침 |
| admappeal27 | 94누12852-1 | `DocIsAppeal w` | 다른 판결 | 0 | 약함 |
| admproc21 | 2012두5756-1 | `¬ Covered w` | 이 판결뿐 | 0 |  |
| admproc21 | 2016두57564-1 | `w.unfitExcluded = false → ¬ ReasonUnlawfulX w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| agg3 | 97도2429-1 | `WithholderExcluded w` | 이 판결뿐 | 0 | 검토에서 고침 |
| badcheck2 | 2007도727-1 | `¬ Offense w` | 이 판결뿐 | 0 |  |
| badcheck2 | 65도324-1 | `Amnestied w` | 다른 판결 | 0 |  |
| badcheck2 | 78도2623-1 | `LimitationPassed w` | 다른 판결 | 0 | 약함, 검토에서 고침 |
| badcheck2 | 83도340-2 | `NoPlaceInScope w` | 다른 판결 | 0 | 검토에서 고침 |
| broker33 | 2006도9334-2 | `Violation w` | 이 판결뿐 | 0 |  |
| broker33 | 2009다78863-1 | `DutyBreach w ∧ PaperForeseeable w` | 이 판결뿐 | 0 | 약함 |
| broker33 | 2011도6873-1 | `ProsecutionBarred w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| broker33 | 2012다74236-1 | `SmallerReduction w 0` | 이 판결뿐 | 0 | 약함 |
| broker33 | 2013도3246-1 | `¬ Violation w ∧ ¬ JointlyGuilty w` | 이 판결뿐 | 0 |  |
| broker33 | 2013도3246-2 | `¬ Violation w ∧ ¬ JointlyGuilty w` | 이 판결뿐 | 0 |  |
| broker33 | 2015다242429-3 | `LighterLimitAllowed w` | 이 판결뿐 | 1 | 약함 |
| broker33 | 2016다259677-1 | `DealSurvives w` | 이 판결뿐 | 0 | 검토에서 고침 |
| broker33 | 90누4464-1 | `GroundMet w` | 조문 | 0 | 약함 |
| broker33 | 93도773-2 | `¬ Violation w` | 다른 판결 | 0 |  |
| broker33 | 94다47261-2 | `¬ IntentDefense w` | 이 판결뿐 | 0 | 검토에서 고침 |
| cba32 | 2003다27429-1 | `FormMet w` | 이 판결뿐 | 0 |  |
| cba32 | 2005도8005-2 | `CannotApplyMediation w` | 이 판결뿐 | 0 | 약함 |
| cba32 | 2007도5204-2 | `UnreportedOk w` | 이 판결뿐 | 0 | 하급심 사실 |
| cba32 | 2010마1193-1 | `BargainingDespiteExtension w` | 이 판결뿐 | 1 | 검토에서 고침, 하급심 사실 |
| cba32 | 2010마1193-2 | `SeparateBargaining w` | 이 판결뿐 | 1 | 검토에서 고침, 하급심 사실 |
| cba32 | 2012다72063-1 | `OfficerPayKept w` | 이 판결뿐 | 0 | 하급심 사실 |
| cba32 | 2013두3160-1 | `TerminationClauseVoid w` | 이 판결뿐 | 0 |  |
| cba32 | 2024구합52434-1 | `OfficeSurvivesLapse w` | 다른 판결 | 0 | 약함 |
| cba32 | 91누10787-1 | `RatifyClauseVoid w` | 다른 판결 | 0 |  |
| cba32 | 91누12257-1 | `RatifyClauseVoid w` | 이 판결뿐 | 0 |  |
| cba32 | 92도859-1 | `AddedNoNewMediation w` | 이 판결뿐 | 1 | 약함 |
| cba32 | 99다72422-3 | `ReceiverDefect w` | 이 판결뿐 | 0 | 검토에서 고침 |
| cit19 | 83누84-3 | `NotDeductible w` | 다른 판결 | 0 | 하급심 사실 |
| cit25 | 2018두37472-2 | `LimitBaseRight w` | 조문 | 0 | 약함, 하급심 사실 |
| cit25 | 80누527-2 | `CapitalCeilingWrong w` | 조문 | 0 |  |
| cit25 | 96누10119-1 | `IsDesignated w` | 이 판결뿐 | 0 | 약함 |
| cit28 | 2000두5968-1 | `GolfBody w ∧ ¬ MandatoryArea w` | 이 판결뿐 | 0 | 약함, 하급심 사실 |
| cit28 | 2005두9552-1 | `CountedRevaluedShare w` | 다른 판결 | 1 | 약함 |
| cit28 | 2007두18017-1 | `LetOut w` | 이 판결뿐 | 0 | 약함 |
| cit28 | 2014두44342-1 | `¬ WholeHoldingCounted w` | 이 판결뿐 | 0 | 약함 |
| cit28 | 91누1950-1 | `¬ LeasedBareLand w` | 이 판결뿐 | 0 | 약함, 하급심 사실 |
| cit28 | 96누4886-1 | `¬ RealtyTargetExceptPermit w` | 이 판결뿐 | 0 |  |
| cit28 | 97누10154-1 | `¬ LowRentRealty w` | 이 판결뿐 | 0 | 약함 |
| cit28 | 97누3736-2 | `¬ Transition1991 w` | 이 판결뿐 | 0 | 약함 |
| cit28 | 97누4036-1 | `¬ TerminalExempt w` | 이 판결뿐 | 0 | 약함 |
| cit28 | 98두2539-1 | `JudgedPerBuilding w ∧ ¬ HeavyDebtLeaseOnly w` | 이 판결뿐 | 0 |  |
| cit28 | 98두2539-2 | `HeavyDebtLeaseOnly w` | 조문 | 0 | 약함 |
| cit28 | 99두3379-1 | `JudgedPerBuilding w` | 다른 판결 | 0 | 약함 |
| cit28 | 99두4006-1 | `¬ CourtUseBanned w ∧ ¬ JustifiedExcuse w` | 다른 판결 | 0 | 약함, 하급심 사실 |
| cit40 | 2003두278-2 | `StruckX w` | 조문 | 0 | 검토에서 고침 |
| cit40 | 2003두6870-2 | `UpheldX w` | 다른 판결 | 0 | 검토에서 고침 |
| cit40 | 2004두8170-2 | `BaseUnaffected w` | 조문 | 2 | 약함, 검토에서 고침 |
| cit40 | 2007두1439-2 | `Outside w` | 이 판결뿐 | 0 | 약함 |
| cit40 | 2007두19683-1 | `UpheldX w` | 다른 판결 | 0 | 검토에서 고침 |
| cit40 | 2008두12320-2 | `UpheldX w` | 다른 판결 | 0 | 검토에서 고침 |
| cit40 | 2008두2330-1 | `Outside w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| cit40 | 2010두17847-1 | `StruckX w` | 이 판결뿐 | 0 | 검토에서 고침 |
| cit40 | 2011두1245-2 | `Outside w` | 다른 판결 | 0 | 약함 |
| cit40 | 2012두10611-1 | `StruckX w` | 다른 판결 | 0 |  |
| cit40 | 2012두16299-1 | `UpheldX w` | 이 판결뿐 | 0 |  |
| cit40 | 2016두60201-1 | `StruckX w` | 다른 판결 | 0 | 검토에서 고침, 하급심 사실 |
| cit40 | 2017두169-2 | `StruckX w` | 이 판결뿐 | 0 |  |
| cit40 | 2017두51983-1 | `UpheldX w` | 다른 판결 | 0 |  |
| cit40 | 2017두52719-1 | `UpheldX w` | 다른 판결 | 0 |  |
| cit40 | 2018두39027-1 | `UpheldX w` | 다른 판결 | 0 |  |
| cit40 | 81누347-1 | `Outside w` | 조문 | 0 | 약함 |
| cit40 | 83누11-1 | `UpheldX w` | 다른 판결 | 0 | 검토에서 고침 |
| cit40 | 88누6412-2 | `UpheldX w` | 이 판결뿐 | 0 | 검토에서 고침 |
| cit40 | 89누5744-1 | `Outside w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| cit40 | 90누943-2 | `w.errorName = some 1983 → Outside w` | 다른 판결 | 0 | 약함, 검토에서 고침 |
| cit41 | 2008두5650-1 | `ExchangeDateWrong w` | 이 판결뿐 | 0 | 검토에서 고침, 하급심 사실 |
| cit41 | 2012두4111-1 | `ReserveDenialBarred w` | 이 판결뿐 | 0 | 약함 |
| cit52 | 2005두9415-2 | `LoanProviso w` | 이 판결뿐 | 1 | 약함, 하급심 사실 |
| cit52 | 2006두1647-2 | `LoanProviso w` | 이 판결뿐 | 1 | 약함 |
| cit52 | 2013두10335-1 | `UnitMismatch w` | 다른 판결 | 0 | 약함, 검토에서 고침, 하급심 사실 |
| cit52 | 2014두14228-1 | `EarningsValueBarred w` | 이 판결뿐 | 0 | 약함 |
| cit52 | 95누3589-1 | `Art47Inapplicable w` | 이 판결뿐 | 0 | 약함 |
| cit67 | 2001두403-1 | `¬ RetainedIncomeDeductible w ∧ ¬ OfficialViewPossible w` | 이 판결뿐 | 1 | 약함, 검토에서 고침 |
| cit67 | 85누556-1 | `GrossAmountProper w` | 다른 판결 | 0 | 약함, 검토에서 고침 |
| cit67 | 91누5303-1 | `RevenueDespiteBreach w ∧ BookingOutflow w` | 다른 판결 | 0 | 약함 |
| cit93 | 2022두51031-1 | `¬ ShippingAllSource w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| cit93 | 85누880-1 | `¬ Taxable .territorial w` | 이 판결뿐 | 0 |  |
| coown265 | 2000다13948-2 | `JointGainWhole w` | 다른 판결 | 1 |  |
| coown265 | 2000다33638_33645-1 | `PrescriberKeeps w` | 다른 판결 | 1 | 약함, 검토에서 고침 |
| coown265 | 2002다4580-2 | `BeyondCommon w` | 다른 판결 | 0 |  |
| coown265 | 2003다44615_44622-1 | `AppealTrialUnlawful w` | 다른 판결 | 0 |  |
| coown265 | 2011다69190-1 | `AuctionUnavailable w` | 이 판결뿐 | 0 | 검토에서 고침 |
| coown265 | 2014다49425-1 | `SoloOthersPart w` | 다른 판결 | 1 | 약함 |
| coown265 | 2018다261889-2 | `DepositBarred w` | 다른 판결 | 0 | 하급심 사실 |
| coown265 | 2022다217506-1 | `AppealTrialUnlawful w` | 다른 판결 | 0 |  |
| coown265 | 2023다300962-1 | `CancelOrderUnlawful w` | 다른 판결 | 0 |  |
| coown265 | 91다23639-1 | `DepositBarred w` | 이 판결뿐 | 0 |  |
| coown265 | 91다44216-2 | `OpponentPartKept w` | 다른 판결 | 0 |  |
| copyright | 2003다41555-1 | `NotNewDerivativeRecord w` | 이 판결뿐 | 0 | 약함 |
| copyright | 2011도12131-1 | `NotSingleOffense w` | 이 판결뿐 | 0 | 약함 |
| copyright | 2013다56167-2 | `OldRecordTransmissionRight w ∧ NoRentalRight w` | 이 판결뿐 | 1 | 약함 |
| copyright | 2021다272001-1 | `Infringes w .interactiveTransmission ∧ ExamExemptionInapplicable w` | 조문 | 1 | 검토에서 고침 |
| corpnull429 | 2008가합57925-2 | `ReorgImproperForm w` | 조문 | 0 | 검토에서 고침 |
| corpnull429 | 2017나23555-2 | `ReturnsToTransferor w` | 다른 판결 | 0 |  |
| corpnull429 | 2021다238711-3 | `AttachmentReaches w` | 이 판결뿐 | 0 | 약함 |
| corpnull429 | 87다카2316-2 | `FreeOfNullitySuit w` | 이 판결뿐 | 0 |  |
| defamation | 2010도2877-2 | `¬ G307Fact w ∧ ¬ G307False w` | 다른 판결 | 0 |  |
| defamation | 2018도4200-1 | `¬ G307Fact w ∧ ¬ G307False w` | 이 판결뿐 | 0 | 검토에서 고침 |
| defamation | 2022도5937-1 | `¬ G64Insult w` | 이 판결뿐 | 0 | 검토에서 고침 |
| devcharge5 | 2002두8411-1 | `JointDevEnd w` | 다른 판결 | 0 | 약함 |
| devcharge5 | 2006두13473-1 | `CoopLawFirst w` | 이 판결뿐 | 0 |  |
| devcharge5 | 2006두750-1 | `TaxBasePurchase w` | 다른 판결 | 0 | 약함 |
| devcharge5 | 2007두5103-1 | `InPurchasePrice w` | 이 판결뿐 | 0 | 약함 |
| devcharge5 | 2008두19321-1 | `SuccessorBound w` | 다른 판결 | 0 | 약함, 검토에서 고침 |
| devcharge5 | 2010누32534-1 | `FreeSupplyExempt w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| devcharge5 | 2010두18734-1 | `NoStatutoryDeal w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| devcharge5 | 2014두2737-1 | `RentalLandOut w` | 이 판결뿐 | 1 | 약함, 검토에서 고침, 하급심 사실 |
| devcharge5 | 94누4981-1 | `OthersLandRoadCost w` | 이 판결뿐 | 1 |  |
| empins70 | 2006두2121-1 | `w.paidOnStandard ∨ BaseWageRight w` | 이 판결뿐 | 0 | 약함 |
| empins70 | 2011두7175-2 | `NoGround w` | 다른 판결 | 0 | 하급심 사실 |
| empins70 | 2011두7564-2 | `NoGround w` | 다른 판결 | 0 |  |
| empins70 | 2012두24764-1 | `NoGround w` | 이 판결뿐 | 0 | 검토에서 고침 |
| empins70 | 2015두48976-1 | `SavedByPartClaim w` | 다른 판결 | 0 | 약함 |
| empins70 | 2015두49481-1 | `SavedByPartClaim w` | 다른 판결 | 0 | 약함 |
| farm69 | 2005두3899-1 | `ExcludedByFirstDesignation w` | 이 판결뿐 | 0 | 약함, 검토에서 고침, 하급심 사실 |
| gift2 | 2015두3096-1 | `¬ IncomeTaxBar w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| gift38 | 2004두4727-1 | `DeemedByRelief w` | 조문 | 1 | 약함 |
| gift38 | 2004두4734-1 | `DeemedByRelief w` | 조문 | 1 | 약함 |
| gift38 | 2007두7949-1 | `PaymentDateRight w` | 이 판결뿐 | 0 | 약함, 하급심 사실 |
| gift38 | 2013두22437-1 | `PaymentDateRight w` | 다른 판결 | 0 | 약함, 하급심 사실 |
| gift38 | 2014두14976-2 | `w.certBefore ∨ PaymentDateRight w` | 조문 | 0 | 약함, 검토에서 고침 |
| gift38 | 2014두5392-1 | `w.suspended ∨ ¬ Lawful w` | 이 판결뿐 | 0 | 약함 |
| gift38 | 2015두3096-1 | `¬ IncomeTaxBar w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| gift38 | 2016두39726-2 | `PaidAcquisition w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| gift38 | 2017두45742-1 | `NotSelfGift w` | 다른 판결 | 0 | 약함 |
| gift38 | 2017두52795-1 | `NotSelfGift w` | 다른 판결 | 0 | 약함 |
| gift38 | 2017두66244-1 | `NotSelfGift w` | 다른 판결 | 0 | 약함 |
| gift38 | 2018두65538-1 | `ConversionTaxed w` | 이 판결뿐 | 2 | 검토에서 고침 |
| gift38 | 2020두51181-1 | `NotSelfGift w` | 다른 판결 | 0 | 약함 |
| gift38 | 2020두52214-1 | `w.counterpartyExcluded ∨ (RelatedSalesReqs w ∧ NotSelfGift w)` | 다른 판결 | 0 | 약함, 검토에서 고침, 하급심 사실 |
| gift38 | 2020두52214-2 | `IndirectDominant w ∧ NotSelfGift w` | 다른 판결 | 0 | 약함, 하급심 사실 |
| gift38 | 2022두42228-1 | `¬ ReturnExempt w` | 조문 | 0 | 약함 |
| gift38 | 2022두51567-1 | `¬ NeedsStepDoctrine w` | 이 판결뿐 | 0 | 약함 |
| gift38 | 2023두32839-1 | `w.exceptional ∨ ¬ Lawful w` | 다른 판결 | 0 | 약함 |
| gift38 | 2025두34823-1 | `DeemedSaleDate w 20190517` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| gift38 | 2025두35812-1 | `ForfeiterRelated w` | 조문 | 0 | 약함 |
| gift45 | 2007두17175-1 | `Deemed w ∧ ¬ VoidExcluded w` | 이 판결뿐 | 1 |  |
| gift45 | 2012두8151-1 | `Deemed w ∧ RescissionKeeps w ∧ ¬ Returned w` | 이 판결뿐 | 1 |  |
| gift45 | 2018두35025-2 | `IntlNotCovered w` | 이 판결뿐 | 0 |  |
| gift45 | 85누934-1 | `SecurityOnly w` | 이 판결뿐 | 0 | 검토에서 고침 |
| gift48 | 2012두22706-1 | `¬ (TimelyRoute w ∨ TrustRoute w)` | 이 판결뿐 | 0 | 약함 |
| gift48 | 2025두30806-1 | `ForeignReligiousExempt w` | 이 판결뿐 | 1 | 약함 |
| gift48 | 96누3494-1 | `RecognitionStands w` | 이 판결뿐 | 0 | 약함 |
| guar428 | 2002다59764-1 | `ExtendedDueOutside w` | 다른 판결 | 0 | 약함 |
| guar428 | 2003가합14244-2 | `EquityDeducts w` | 다른 판결 | 0 | 약함, 검토에서 고침 |
| guar428 | 2006다83130-1 | `¬ LaterCutReaches w` | 이 판결뿐 | 0 | 검토에서 고침 |
| guar428 | 2014다228099-1 | `¬ RulingBinds w` | 이 판결뿐 | 0 | 약함 |
| guar428 | 2015다218785-1 | `¬ ForfeitureReaches w` | 다른 판결 | 0 |  |
| guar428 | 2019다227190-1 | `GuarantorPlanCapped w` | 이 판결뿐 | 0 | 약함 |
| guar428 | 98다19578-1 | `w.extensionNeedsConsent = false → ¬ ExtensionDischarges w` | 다른 판결 | 1 | 약함 |
| inh13 | 97누5480-2 | `GrossWithdrawalOvercounts w` | 다른 판결 | 0 | 약함 |
| inh60 | 2000두5180-1 | `FutureTaxNotDebt w` | 다른 판결 | 0 | 약함 |
| inh60 | 2002두9322-2 | `SubsidiaryGoodwillCounts w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| inh60 | 2003두4249-1 | `ForgivenessMisvalued w` | 다른 판결 | 0 |  |
| inh60 | 2003두6153-1 | `SuitClaimCounts w` | 다른 판결 | 0 | 약함, 검토에서 고침 |
| inh60 | 2003두8838-3 | `OtcPriceBarred w` | 조문 | 0 | 약함, 검토에서 고침 |
| inh60 | 2005두15144-1 | `ConvertedCostBarred w` | 조문 | 0 | 검토에서 고침 |
| inh60 | 2005두2063-2 | `PreIssueValueRight w` | 이 판결뿐 | 0 | 약함, 하급심 사실 |
| inh60 | 2008두4275-2 | `ProfitBasisRight w` | 조문 | 1 | 약함 |
| inh60 | 2013두1850-1 | `PledgedProperty w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| inh60 | 2015두49986-1 | `PolicyValuedWrong w` | 다른 판결 | 0 |  |
| inh60 | 2015두51613-1 | `PolicyValuedRight w` | 다른 판결 | 0 |  |
| inh60 | 2015두53046-1 | `PolicyValuedWrong w` | 다른 판결 | 0 |  |
| inh60 | 2016두39726-3 | `ReferenceDateRight w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| inh60 | 2020두54265-1 | `DepositGapNotDebt w` | 이 판결뿐 | 0 | 약함, 검토에서 고침, 하급심 사실 |
| inh60 | 2024두54348-1 | `OfficeAppraisalAllowed w` | 다른 판결 | 1 | 약함, 검토에서 고침 |
| inh60 | 2024두61780-1 | `OfficeAppraisalAllowed w` | 다른 판결 | 1 | 약함, 검토에서 고침 |
| inh60 | 2025두32147-1 | `DeterminedValueContestable w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| inh60 | 86누200-1 | `PriorAppraisalServes w` | 다른 판결 | 1 | 약함, 검토에서 고침 |
| inh60 | 89누6457-1 | `¬ ClaimValueApplies w` | 다른 판결 | 1 | 약함 |
| inh60 | 89누7481-1 | `PledgedProperty w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| inh60 | 90누1106-1 | `PledgeMisused w` | 다른 판결 | 0 |  |
| inh60 | 90누4136-1 | `FutureTaxNotDebt w` | 다른 판결 | 0 | 약함, 검토에서 고침 |
| inh60 | 90누5795-2 | `HardshipUnproved w` | 다른 판결 | 0 |  |
| inh60 | 91누2137-1 | `¬ ClaimValueApplies w` | 이 판결뿐 | 1 | 약함 |
| inh60 | 91누4348-1 | `ZoneRatioTimely w` | 다른 판결 | 0 | 약함, 검토에서 고침 |
| inh60 | 91누5891-1 | `PledgedProperty w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| inh60 | 92누4840-3 | `ValuedTooLate w` | 다른 판결 | 0 |  |
| inh60 | 94누3032-2 | `HardshipUnproved w` | 다른 판결 | 0 |  |
| jeop326 | 2003도2735-1 | `LateFiling w` | 이 판결뿐 | 0 |  |
| jeop326 | 2019도16259-1 | `SealMissingOk w` | 이 판결뿐 | 1 |  |
| jeop326 | 2023도6106-1 | `DismissOnCounselAppeal w` | 이 판결뿐 | 0 |  |
| jeop326 | 93도2178-1 | `JointlyTriedParts w` | 다른 판결 | 1 | 검토에서 고침 |
| lease3 | 2000다55645-1 | `OppBarred w ∧ PriBarred w` | 이 판결뿐 | 0 |  |
| lease3 | 2000다70460-1 | `LessorSucceeds w` | 다른 판결 | 1 | 약함, 검토에서 고침 |
| lease3 | 2001다84824-1 | `SmallBarred w` | 이 판결뿐 | 0 |  |
| lease3 | 2002다20957-2 | `Perfected w ∧ CancelCured w` | 다른 판결 | 0 | 약함 |
| lease3 | 2007다54023-1 | `CancelCured w` | 다른 판결 | 0 | 약함 |
| lease3 | 2008다65617-1 | `RescissionSafe w` | 다른 판결 | 1 | 약함 |
| lease3 | 2010다10276-1 | `PriBarred w` | 이 판결뿐 | 0 | 하급심 사실 |
| lease3 | 2010다12753-1 | `IncreaseBar w` | 이 판결뿐 | 0 | 검토에서 고침 |
| lease3 | 2010다43801-1 | `OppBarred w` | 이 판결뿐 | 0 |  |
| lease3 | 2014다32014-1 | `RehabSurvive w` | 이 판결뿐 | 0 | 약함, 하급심 사실 |
| lease3 | 2016다255361-3 | `IsTransferee w ∧ Perfected w` | 다른 판결 | 0 | 약함, 검토에서 고침 |
| lease3 | 2021다238650-1 | `CoTenantPerfected w` | 이 판결뿐 | 0 | 약함 |
| lease3 | 2023다226866-1 | `OppBarred w` | 이 판결뿐 | 0 | 검토에서 고침 |
| lease3 | 2025다210305-1 | `OppBarred w ∧ PriBarred w` | 이 판결뿐 | 0 | 검토에서 고침 |
| lease3 | 2025다211354-1 | `CorpPerfected w` | 이 판결뿐 | 0 | 약함 |
| lease3 | 2025다213466-1 | `OppBarred w ∧ PriBarred w` | 이 판결뿐 | 0 | 검토에서 고침 |
| lease3 | 83다카2131-1 | `¬ Opposable w` | 이 판결뿐 | 0 |  |
| lease3 | 87다카2509-1 | `KeptBySublet w` | 다른 판결 | 2 | 약함, 검토에서 고침 |
| lease3 | 93다4083-1 | `NotTransferee w` | 이 판결뿐 | 1 |  |
| lease3 | 94다3155-1 | `ViaRequisites w` | 다른 판결 | 0 | 약함 |
| lease3 | 96다53628-2 | `Residual w` | 다른 판결 | 2 | 약함, 검토에서 고침 |
| lease3 | 97다11195-1 | `NoResidual w` | 이 판결뿐 | 1 | 약함, 검토에서 고침 |
| lease3 | 98다4552-1 | `PriBarred w` | 다른 판결 | 0 | 검토에서 고침 |
| lease3 | 99다25532-1 | `LandBar w` | 다른 판결 | 0 |  |
| med66 | 2007두10051-2 | `¬ DoublePunished w` | 이 판결뿐 | 0 |  |
| med66 | 2008구합48374-1 | `QuasiBeyond w` | 조문 | 0 | 약함, 검토에서 고침 |
| med66 | 2009구합28766-1 | `¬ RetentionBreach w` | 이 판결뿐 | 0 | 약함 |
| med66 | 2014도12608-2 | `CertHandedBreach w` | 이 판결뿐 | 0 | 약함 |
| metro13 | 2010두19812-1 | `Removed w` | 이 판결뿐 | 0 | 검토에서 고침 |
| metro13 | 80누98-1 | `Removed w` | 이 판결뿐 | 0 |  |
| metro13 | 81누189-1 | `Removed w` | 이 판결뿐 | 0 | 검토에서 고침 |
| metro13 | 82누321-1 | `Removed w` | 다른 판결 | 0 |  |
| metro13 | 84누185-1 | `Removed w` | 다른 판결 | 0 |  |
| metro13 | 84누444-1 | `FactoryExclusion w` | 조문 | 0 | 약함 |
| metro13 | 88누6955-1 | `ForeignInvested w` | 이 판결뿐 | 0 | 약함 |
| metro13 | 88누7149-1 | `¬ FactoryExclusion w` | 조문 | 0 | 약함 |
| metro13 | 88누9527-1 | `ForeignInvested w` | 다른 판결 | 0 | 약함 |
| metro13 | 95누2395-1 | `Removed w` | 이 판결뿐 | 1 | 검토에서 고침 |
| mil88 | 2008두5414-2 | `CancelAfterCompletion w` | 이 판결뿐 | 0 | 약함, 하급심 사실 |
| minwage6 | 2004다48836-1 | `NoticeRateOff w` | 이 판결뿐 | 1 | 약함, 검토에서 고침 |
| minwage6 | 2004다48836-2 | `ComparedMonthly w` | 이 판결뿐 | 0 |  |
| minwage6 | 2012다70388-1 | `SeveranceCutWrong w` | 이 판결뿐 | 0 | 하급심 사실 |
| minwage6 | 2017다33759-1 | `MonthHoursConfirmed w` | 다른 판결 | 0 |  |
| minwage6 | 2023다292955-3 | `EvasionTestWrong w` | 다른 판결 | 0 | 약함 |
| mort360 | 2010다46756-2 | `TaxDistributionExcluded w` | 이 판결뿐 | 0 | 검토에서 고침 |
| mort360 | 2017다256668-1 | `AccessoryThroughDividend w` | 이 판결뿐 | 1 | 약함 |
| mort360 | 2020다258893-1 | `ProRata w ∧ ∀ rest c, w.jointClaim = some c → DividendBase w rest (rest * c / (c + 600000000))` | 이 판결뿐 | 0 |  |
| mort360 | 2021다247258-1 | `SubrogeeYields w 230000000` | 이 판결뿐 | 0 |  |
| mort360 | 2022다279788-2 | `VehicleLienLost w` | 이 판결뿐 | 0 | 검토에서 고침 |
| mort360 | 2023다202532-2 | `ExtensionBarred w` | 다른 판결 | 0 |  |
| ntc9 | 2003두14116-1 | `ReductionNoticeOk w` | 다른 판결 | 0 | 약함 |
| ntc9 | 2003두14604-2 | `DueDateImproper w` | 조문 | 0 | 약함 |
| ntc9 | 78누143-2 | `NoDisposition w` | 다른 판결 | 0 |  |
| ntc9 | 82누420-1 | `LateSupplyUncured w` | 다른 판결 | 0 | 약함 |
| ntc9 | 83누393-1 | `LateSupplyUncured w` | 다른 판결 | 0 | 약함 |
| ntc9 | 86누109-1 | `NoDisposition w` | 다른 판결 | 0 |  |
| nts14 | 84누505-2 | `CoOwnerIncomeByShare w` | 조문 | 0 | 약함, 검토에서 고침 |
| nts15 | 2000두2952-1 | `¬ TaxpayerBreachE w` | 이 판결뿐 | 0 | 약함 |
| nts15 | 2001두10066-1 | `WriteoffRetroBreach w` | 이 판결뿐 | 0 | 검토에서 고침 |
| nts15 | 95누18383-1 | `¬ TaxpayerBreachE w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| nts26 | 2016두62726-1 | `Expired w` | 이 판결뿐 | 0 | 검토에서 고침 |
| nts26 | 2016두62726-2 | `Expired w` | 이 판결뿐 | 0 | 검토에서 고침 |
| nts26 | 2016두62726-3 | `Within w` | 이 판결뿐 | 0 | 검토에서 고침 |
| nts26 | 2023두41314-4 | `Within w` | 조문 | 1 |  |
| nts26 | 2024두57262-1 | `Expired w` | 이 판결뿐 | 0 | 검토에서 고침, 하급심 사실 |
| nts39 | 2003두13083-1 | `CapLaw w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| nts39 | 2004두3656-3 | `ShareCapped w` | 다른 판결 | 1 | 약함, 검토에서 고침 |
| nts39 | 2005두8498-1 | `ShareCapped w` | 다른 판결 | 0 | 약함, 검토에서 고침 |
| nts39 | 95누15704-1 | `WithinAssets41 w` | 이 판결뿐 | 0 | 약함 |
| nts45 | 2001두10721-1 | `¬ ClaimUnderArticle w` | 이 판결뿐 | 0 |  |
| nts45 | 2002두9261-1 | `PleaOpen w` | 이 판결뿐 | 0 | 약함 |
| nts45 | 2007두1781-1 | `ReviewableSubject w` | 이 판결뿐 | 0 | 약함 |
| nts45 | 2007두18284-1 | `RefusalNotDisposition w` | 다른 판결 | 0 | 검토에서 고침, 하급심 사실 |
| nts45 | 2007두21297-1 | `ReviewableSubject w` | 다른 판결 | 0 | 약함 |
| nts45 | 2010두13425-1 | `PleaOpen w` | 다른 판결 | 0 | 약함 |
| nts45 | 2012두12822-1 | `OriginalOpenNoPeriod w` | 이 판결뿐 | 0 | 검토에서 고침, 하급심 사실 |
| nts45 | 2014두44830-1 | `RefusalNotDisposition w` | 이 판결뿐 | 0 | 검토에서 고침 |
| nts45 | 2015두36003-1 | `OverstatedPrice w` | 다른 판결 | 0 | 약함, 검토에서 고침 |
| nts45 | 2017두38812-2 | `WrongStart w` | 이 판결뿐 | 0 | 약함 |
| nts45 | 2017두73068-1 | `ExclusionFilerClaim w` | 이 판결뿐 | 0 |  |
| nts45 | 2020두53699-1 | `¬ SubsequentOk w` | 이 판결뿐 | 0 | 검토에서 고침 |
| nts45 | 2021두39997-1 | `PleaOpen w` | 이 판결뿐 | 0 | 약함 |
| nts47 | 2019두58896-3 | `NomineePaymentExcluded w` | 다른 판결 | 0 | 약함 |
| nts47 | 2024두57262-1 | `PeriodFiveExpired w` | 이 판결뿐 | 0 | 검토에서 고침, 하급심 사실 |
| nts47 | 98두1253-1 | `Imposable w` | 조문 | 0 | 약함 |
| nts48 | 95누3596-1 | `NotExcusing w .deferralRequest` | 이 판결뿐 | 0 | 약함 |
| nts55 | 88누3758-1 | `TreatedAsRejected w .review` | 이 판결뿐 | 0 | 약함 |
| nts55 | 96누17998-1 | `InterimExcused w` | 이 판결뿐 | 1 | 약함 |
| nts81 | 2025두34254-1 | `ClawbackWaitDefect w` | 이 판결뿐 | 0 | 검토에서 고침 |
| opens65 | 95누14046-1 | `ReducibleAtDisposition w` | 이 판결뿐 | 0 | 약함 |
| opens65 | 99두7258-1 | `¬ Withheld w ∧ ¬ MilitaryClawback w` | 이 판결뿐 | 0 | 검토에서 고침 |
| overt56 | 2018다239110-2 | `LeavePayOnOrdinary w` | 이 판결뿐 | 0 | 약함 |
| overt56 | 2018다296472-3 | `NotWage w` | 다른 판결 | 0 | 검토에서 고침 |
| overt56 | 2021도11886-1 | `NoGrant w` | 이 판결뿐 | 2 | 검토에서 고침 |
| overt56 | 71다1713-2 | `NightSurcharge w 4797` | 이 판결뿐 | 0 | 약함, 검토에서 고침, 하급심 사실 |
| parent847 | 2006드단22397-1 | `ConsentBarsDenial w` | 다른 판결 | 0 |  |
| parent847 | 2017드단213414-1 | `AdoptiveClockOff w` | 다른 판결 | 0 | 약함, 검토에서 고침 |
| parent847 | 4291민상359-1 | `DenialPeriodOff w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| parent847 | 93르202-1 | `ProsecutorProper w` | 다른 판결 | 0 | 약함 |
| parent847 | 93므119-1 | `OldAdoptionCancelLapsed w` | 조문 | 0 | 약함 |
| pit101 | 2014두44847-1 | `w.negativeNetAsset = some true ∧ w.actDate ≠ none ∧ ¬ NetAssetFloor w` | 이 판결뿐 | 0 | 약함 |
| pit104 | 2010두12033-1 | `ShortTermBuilt w .under1y` | 이 판결뿐 | 0 | 하급심 사실 |
| pit104 | 2010두17281-1 | `UrbanFarmNonBiz w` | 조문 | 0 | 하급심 사실 |
| pit104 | 2012두17520-1 | `GraceLowRate w` | 이 판결뿐 | 1 | 검토에서 고침, 하급심 사실 |
| pit104 | 2026두30895-1 | `MultiHouse w 2 ∧ ¬ ForcedMoveTwoHouses w` | 이 판결뿐 | 0 | 검토에서 고침, 하급심 사실 |
| pit127 | 2014두8650-2 | `StatementPenalty w` | 이 판결뿐 | 1 | 약함, 검토에서 고침, 하급심 사실 |
| pit127 | 2016두39290-1 | `DonorCostBasis w` | 이 판결뿐 | 0 | 약함, 검토에서 고침, 하급심 사실 |
| pit127 | 2022두31112-2 | `CombinedReliefTax w` | 조문 | 0 | 약함, 하급심 사실 |
| pit17 | 2000두3924-1 | `KrwBasis w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| pit17 | 2012두8977-1 | `PartnershipExitIncome w` | 이 판결뿐 | 0 |  |
| pit17 | 2013두21038-2 | `PartnershipExitIncome w` | 이 판결뿐 | 0 |  |
| pit20 | 2003두4089-1 | `EmploymentIncome w` | 다른 판결 | 0 |  |
| pit20 | 2014두205-2 | `BusinessIncome w` | 이 판결뿐 | 0 |  |
| pit39 | 2008두20871-1 | `Upheld w` | 이 판결뿐 | 0 | 검토에서 고침, 하급심 사실 |
| pit39 | 97누10369-1 | `InterestReduced w` | 이 판결뿐 | 1 | 약함, 검토에서 고침 |
| pit80 | 2003두14284-3 | `RateBeyondText w` | 이 판결뿐 | 0 |  |
| pit88 | 2013두12652-1 | `TransferMet w ∧ SeparateBuyback w` | 이 판결뿐 | 0 |  |
| pit88 | 2020두53699-1 | `TransferMet w ∧ ¬ BasisMoved w` | 이 판결뿐 | 0 | 검토에서 고침 |
| pit88 | 83누665-1 | `TransferMet w ∧ ¬ TaxedTwice w` | 이 판결뿐 | 0 |  |
| pit88 | 95누4599-1 | `w.hardshipMove = false → TransferMet w ∧ ResaleNotExempt w` | 다른 판결 | 0 | 약함 |
| pit88 | 96누16704-1 | `TransferMet w ∧ (w.exchangePurpose = some .mergeParcels → MergeExchange w)` | 다른 판결 | 0 | 검토에서 고침 |
| pit96 | 2003두10350-1 | `PairOk w` | 조문 | 0 | 약함 |
| pit96 | 2006두7171-1 | `GiftEstimateOpen w ∧ PairOk w` | 이 판결뿐 | 0 | 약함, 검토에서 고침, 하급심 사실 |
| pit96 | 2009두14088-1 | `¬ Special85 w` | 이 판결뿐 | 0 | 약함 |
| pit96 | 2012두5770-1 | `NewActualEra w ∧ AcqCountsActual w` | 조문 | 0 | 약함, 검토에서 고침 |
| pit96 | 2013두9618-1 | `Lawful w ∧ ¬ Special85 w` | 이 판결뿐 | 0 |  |
| pit96 | 85누332-2 | `NotStdValue w` | 조문 | 1 | 약함 |
| pit96 | 89누3717-2 | `AcqOnlyCosts w` | 이 판결뿐 | 0 | 약함 |
| pit96 | 89누8149-2 | `CitedItemVoid w` | 이 판결뿐 | 0 | 약함, 하급심 사실 |
| pit96 | 90누3102-1 | `CitedItemVoid w` | 다른 판결 | 0 | 약함 |
| pit96 | 93누852-1 | `StdDespiteSpec w` | 이 판결뿐 | 0 | 약함 |
| pit96 | 94누6840-3 | `¬ CeilingDue w` | 다른 판결 | 0 | 약함 |
| pit96 | 95누18567-1 | `ClaimableUntilTrial w` | 다른 판결 | 0 | 약함 |
| pit98 | 2010두12033-1 | `Lawful w ∧ HouseHeldFrom w` | 이 판결뿐 | 0 | 검토에서 고침, 하급심 사실 |
| pit98 | 83누78-1 | `Unlawful w` | 이 판결뿐 | 0 | 하급심 사실 |
| pit98 | 91누7439-2 | `NotArrived w` | 이 판결뿐 | 0 | 약함 |
| pit98 | 94누14827-1 | `Unlawful w` | 이 판결뿐 | 0 | 검토에서 고침 |
| pit98 | 99두4310-4 | `NotYetHeld w 1991 ∧ NotYetHeld w 1992` | 다른 판결 | 0 | 약함 |
| pit_onehouse | 2004누662-1 | `InheritedSaleBarred w` | 다른 판결 | 0 | 약함 |
| pit_onehouse | 2009두13702-1 | `RightDenied w` | 조문 | 0 | 약함, 하급심 사실 |
| pit_onehouse | 2010두13807-1 | `¬ OneHouse w ∧ RightSaleDenied w` | 이 판결뿐 | 0 |  |
| pit_onehouse | 2021구단7055-1 | `¬ OneHouse w` | 이 판결뿐 | 0 |  |
| pit_onehouse | 2023두53799-1 | `¬ OneHouse w` | 이 판결뿐 | 0 | 하급심 사실 |
| pit_onehouse | 91누5693-1 | `LandShort w` | 이 판결뿐 | 0 |  |
| pit_onehouse | 94누15530-1 | `OneHouseByHousehold w` | 이 판결뿐 | 0 |  |
| pit_onehouse | 97누13306-1 | `DeemedOwnerOther w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| pit_onehouse | 97누19199-1 | `SplitSoldFirst w` | 조문 | 0 |  |
| plan48 | 2003두9312-4 | `ApproverCompetent w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| plan48 | 2007두19317-1 | `RoadEiaNotDue w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| plan48 | 2012두12884-2 | `UnlawfulUnlessSpecial w` | 이 판결뿐 | 0 | 약함 |
| plan48 | 2012두21796-1 | `SportsClauseApplies w` | 다른 판결 | 0 | 약함, 검토에서 고침 |
| plan48 | 2015두39590-1 | `¬ StatusByBasis w` | 이 판결뿐 | 0 | 약함 |
| plan48 | 2016두38792-1 | `RatioNotRequired w` | 조문 | 0 | 검토에서 고침 |
| plan48 | 2020다280890-1 | `¬ Implementer w` | 이 판결뿐 | 0 |  |
| plan48 | 93누9927-1 | `PlanUnlawful w` | 이 판결뿐 | 0 |  |
| plan48 | 97누2191-1 | `PartTakingAllowed w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| prop107 | 2016두56790-1 | `Liable w` | 다른 판결 | 0 | 하급심 사실 |
| prop107 | 93누1022-2 | `¬ UserLiable w` | 이 판결뿐 | 0 | 약함 |
| prov288 | 2003다18005-1 | `¬ CancelGround w` | 이 판결뿐 | 0 |  |
| prov288 | 2003마1209-1 | `ServiceValid w ∧ ProofMissed w` | 이 판결뿐 | 0 | 약함 |
| prov288 | 2006다24568-2 | `EffectRemains w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| prov288 | 2008마950-1 | `NoInterest w` | 이 판결뿐 | 0 | 검토에서 고침 |
| prov288 | 2010마818-2 | `CancelGround w` | 이 판결뿐 | 0 |  |
| prov288 | 2020카단50162-3 | `¬ StageMoots w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| prov288 | 93므1259-1 | `CancelGround w` | 이 판결뿐 | 0 |  |
| prov288 | 93카기120-1 | `w.injunctionFirst = false → ¬ CancelGround w` | 다른 판결 | 0 | 약함 |
| prov288 | 95카단8516-1 | `¬ CancelGround w` | 이 판결뿐 | 0 |  |
| rehab152 | 2004다3512-1 | `CommonClaim w` | 다른 판결 | 0 |  |
| rehab152 | 2012다12870-1 | `CommonClaim w` | 이 판결뿐 | 1 |  |
| rehab152 | 2016두59102-1 | `Rehab118 w` | 이 판결뿐 | 0 | 약함, 하급심 사실 |
| rent21 | 2009다97079-4 | `LandCostIs w .discountedSupply` | 이 판결뿐 | 0 | 검토에서 고침, 하급심 사실 |
| rent21 | 2010다55309-1 | `EstimateHarmless w` | 다른 판결 | 0 | 약함, 검토에서 고침 |
| rent21 | 2010다55309-2 | `w.land = some .supplied ∧ w.landItem ≠ none ∧ ¬ LandAddable w` | 이 판결뿐 | 0 | 검토에서 고침 |
| rent21 | 2012두20304-1 | `w.lossGround = some .listedAsWaived ∧ ¬ LostBy w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| rent21 | 2012두20304-2 | `w.objection ≠ none ∧ ¬ ObjectionRelevant w` | 이 판결뿐 | 0 | 검토에서 고침 |
| rent21 | 2013다206795-2 | `LandCostIs w .actualDevCost` | 다른 판결 | 0 |  |
| rent21 | 2013다211193-1 | `LandCostIs w .actualDevCost` | 이 판결뿐 | 0 | 검토에서 고침 |
| rent21 | 2013다211193-2 | `CapAreaOk w` | 이 판결뿐 | 0 |  |
| rent21 | 2013다211193-3 | `CostItemsIn w` | 다른 판결 | 0 |  |
| rent21 | 2014다17206-1 | `LandCostIs w .discountedSupply ∧ RateAtFirstApproval w` | 다른 판결 | 0 |  |
| rent21 | 2014다17206-2 | `EstimateHarmless w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| rent21 | 2014다17206-4 | `CostItemsOut w` | 이 판결뿐 | 0 |  |
| rent21 | 2016다26198-1 | `CapBasisOk w` | 다른 판결 | 0 |  |
| rent21 | 2017다211481-3 | `LandCostIs w .paidPrice` | 다른 판결 | 0 | 검토에서 고침, 하급심 사실 |
| rent21 | 2017다211481-4 | `¬ w.reappraisalUnfit → UseReappraisal w` | 이 판결뿐 | 0 | 약함 |
| rent21 | 2017다48218-2 | `OperatorBuyerNoTitle w` | 이 판결뿐 | 0 | 검토에서 고침 |
| rent21 | 2020다265143-2 | `AgreementYields w` | 다른 판결 | 0 |  |
| rent21 | 2024다214396-1 | `Governs w .act2008` | 이 판결뿐 | 0 |  |
| rent21 | 2024다225976-3 | `w.leftoverCall = some false ∧ FirstComeMethod w` | 다른 판결 | 0 |  |
| rent21 | 2024다230251-2 | `w.over85 = some true ∧ ¬ AppraisalProcedure w` | 이 판결뿐 | 0 |  |
| rent21 | 2025두31007-4 | `w.objection ≠ none ∧ ¬ ObjectionRelevant w` | 다른 판결 | 0 |  |
| seiz246 | 2000다2443-1 | `WageDefenceAvails w` | 다른 판결 | 0 |  |
| seiz246 | 2001다10748-1 | `SeizuresReachAll w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| seiz246 | 2012다105161-1 | `InsuranceClaimGone w` | 다른 판결 | 1 | 약함 |
| seiz246 | 2013다203833-1 | `TaxSeizerShares w` | 이 판결뿐 | 0 | 약함 |
| seiz246 | 2013다40476-1 | `CollectionDismissed w` | 이 판결뿐 | 0 | 하급심 사실 |
| seiz246 | 2013다71180-1 | `Exempt w` | 이 판결뿐 | 0 |  |
| seiz246 | 2017다256668-1 | `FullAccessoryPriority w` | 이 판결뿐 | 1 |  |
| seiz246 | 2017도6229-1 | `NotEvasionObject w` | 다른 판결 | 0 | 약함 |
| seiz246 | 2021다264253-1 | `NoEffectOnCoCreditor w` | 조문 | 1 |  |
| seiz246 | 2023다240466-1 | `PartExempt w` | 이 판결뿐 | 0 | 하급심 사실 |
| seiz246 | 83다카450-1 | `OverlapVoid w` | 조문 | 0 |  |
| seiz246 | 97마966_967-1 | `NotExempt w` | 다른 판결 | 0 |  |
| seiz246 | 99마4857-2 | `ModifyBarred w` | 조문 | 0 |  |
| shmeet376 | 2001다12973-1 | `ChairReplaced w ∧ QuorumMet w` | 다른 판결 | 0 | 약함, 검토에서 고침 |
| shmeet376 | 2001다12973-2 | `ProxyNotAcquisition w` | 이 판결뿐 | 0 | 약함 |
| shmeet376 | 2002다54691-1 | `Cured w ∧ RightsKept w` | 이 판결뿐 | 0 | 약함 |
| shmeet376 | 2003다29616-1 | `ProxyRefusal w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| shmeet376 | 2003다29616-2 | `ProxyPaperLacking w` | 이 판결뿐 | 0 | 약함 |
| shmeet376 | 2003다41715-1 | `EitherRoute w ∧ ¬ SecuritiesRoute w` | 이 판결뿐 | 0 | 약함 |
| shmeet376 | 2004다44575_44582-1 | `ClassVoteOutside w` | 이 판결뿐 | 0 | 약함, 하급심 사실 |
| shmeet376 | 2006다62362-1 | `ActingDefect w` | 이 판결뿐 | 0 | 약함 |
| shmeet376 | 2007다51505-2 | `RegisterStanding w` | 다른 판결 | 0 | 약함 |
| shmeet376 | 2009다3920-1 | `EnjoinedQuorum w` | 이 판결뿐 | 0 | 약함, 하급심 사실 |
| shmeet376 | 2009다51820-1 | `PoolClauseVoid w` | 이 판결뿐 | 0 | 약함 |
| shmeet376 | 2009다51820-2 | `PoolOverLimited w` | 이 판결뿐 | 0 | 약함, 하급심 사실 |
| shmeet376 | 2015다255258-1 | `ClaimFails w ∧ ¬ w.renameRefused` | 조문 | 1 |  |
| shmeet376 | 2015다66397-1 | `BenefitRejected w .wealthOfOwned` | 다른 판결 | 0 | 약함, 검토에서 고침 |
| shmeet376 | 2018다261322-1 | `MajorHolderOmitted w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| shmeet376 | 2018다261322-2 | `NoTrace w` | 다른 판결 | 0 |  |
| shmeet376 | 2020다285406-1 | `HoldoverRemoval w` | 이 판결뿐 | 0 |  |
| shmeet376 | 2020마5263-1 | `RegisterMinority w` | 다른 판결 | 0 | 약함 |
| shmeet376 | 2022그501-1 | `AgendaBarred w` | 조문 | 0 | 약함 |
| shmeet376 | 2022다223273-1 | `PayFloor w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| shmeet376 | 2024다222861-1 | `Reconfirmed w` | 다른 판결 | 1 |  |
| shmeet376 | 63다670-1 | `StrayMeeting w ∧ Uncured w` | 다른 판결 | 0 |  |
| shmeet376 | 79다1322-1 | `ClaimFails w` | 다른 판결 | 0 | 약함 |
| shmeet376 | 79다2267-1 | `ClaimFails w` | 다른 판결 | 0 | 약함 |
| shmeet376 | 81다358-1 | `RemovedMaySue w` | 다른 판결 | 0 | 약함, 검토에서 고침 |
| shmeet376 | 81다358-2 | `LiquidatorInterest w` | 다른 판결 | 0 | 약함 |
| shmeet376 | 87다카3200-1 | `Continuation w` | 조문 | 1 | 약함 |
| shmeet376 | 90다6774-1 | `ClaimFails w` | 조문 | 0 | 약함 |
| shmeet376 | 91다22131-1 | `NoOfficeLeft w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| shmeet376 | 91다45141-2 | `ClaimFails w` | 다른 판결 | 0 | 약함 |
| shmeet376 | 92다32876-1 | `NoTrace w` | 다른 판결 | 0 |  |
| shmeet376 | 93다61338-2 | `NoHolderMeeting w ∧ Uncured w` | 다른 판결 | 0 |  |
| shmeet376 | 96다32768_32775_32782-1 | `OmissionHarmless w` | 조문 | 0 | 약함, 검토에서 고침 |
| stateprop72 | 2007두21853-1 | `FeeReductionBarred w` | 이 판결뿐 | 0 | 검토에서 고침 |
| stateprop72 | 2012두5688-1 | `RemainderDue w` | 이 판결뿐 | 0 | 약함 |
| stateprop72 | 2018두48298-2 | `AreaOvercharged w` | 이 판결뿐 | 0 | 약함, 검토에서 고침 |
| stateprop72 | 94누7249-1 | `FirstYearUnadjusted w` | 이 판결뿐 | 0 | 검토에서 고침 |
| stateprop72 | 98두7831-2 | `StationRateWrong w` | 이 판결뿐 | 0 |  |
| tort766 | 2009다33754-1 | `¬ w.abductedSpecial → NotRunFromTort w` | 이 판결뿐 | 1 | 약함, 검토에서 고침 |
| tort766 | 2011다54686-2 | `RefiledInterrupted w` | 이 판결뿐 | 2 |  |
| tort766 | 2021다220642-2 | `¬ CommercialMayApply w` | 다른 판결 | 0 | 약함 |
| tort766 | 96다1733-2 | `JointInterrupted w` | 이 판결뿐 | 1 |  |
| tort766 | 98다7001-2 | `RefiledInTime w` | 이 판결뿐 | 1 | 약함 |
| vat17 | 2002두1717-1 | `DuplicateInvoice w` | 이 판결뿐 | 0 | 검토에서 고침 |
| vat17 | 2002두4761-1 | `WrongUsablePeriod w` | 조문 | 0 | 검토에서 고침 |
| vat17 | 2004두13288-1 | `MixedNonTaxable w` | 다른 판결 | 1 | 약함 |
| vat17 | 2005두14608-1 | `WrongRentalOffice w` | 이 판결뿐 | 0 | 검토에서 고침 |
| vat17 | 2007두18017-1 | `ApportionedBy w` | 조문 | 1 | 약함, 검토에서 고침 |
| vat17 | 2007두4896-2 | `SmallExemptShare w` | 다른 판결 | 1 | 약함 |
| vat17 | 2010두4810-1 | `ApportionedBy w` | 조문 | 1 | 약함, 검토에서 고침, 하급심 사실 |
| vat17 | 2013두11796-1 | `WrongImportOffice w` | 이 판결뿐 | 0 |  |
| vat17 | 2013두14887-1 | `EntertainmentCost w` | 이 판결뿐 | 0 | 검토에서 고침 |
| vat17 | 2016두39849-2 | `ImportVatMismatch w` | 이 판결뿐 | 0 | 검토에서 고침 |
| vat17 | 2016두57175-1 | `JointCostExcess w` | 이 판결뿐 | 0 |  |
| vat17 | 2016두62726-2 | `BorrowedNumber w` | 이 판결뿐 | 1 | 약함 |
| vat17 | 99두11615-1 | `ApportionedBy w` | 조문 | 1 | 약함, 검토에서 고침 |
| vat21 | 2003두9718-3 | `SpecialZeroRated w` | 조문 | 0 | 약함, 하급심 사실 |
| vat21 | 2026두30500-1 | `WrongRateInvoice w` | 다른 판결 | 0 | 약함, 검토에서 고침 |
| vat29 | 2004두11299-2 | `Included w` | 다른 판결 | 0 |  |
| vat29 | 2019두58766-1 | `¬ Included w` | 다른 판결 | 0 |  |
| vat29 | 86누874-1 | `Included w` | 이 판결뿐 | 0 |  |
| vat29 | 90누9339-1 | `Included w` | 조문 | 0 |  |
| vat6 | 2006두446-2 | `¬ TransferTaxedByOption w` | 조문 | 0 | 약함 |
| vat6 | 2006두8372-3 | `ClosureSupply w` | 다른 판결 | 0 | 검토에서 고침 |
| vat6 | 2014두13393-1 | `¬ Supplied w` | 이 판결뿐 | 0 | 검토에서 고침 |
| vat6 | 81누93-1 | `¬ Supplied w` | 조문 | 0 |  |
| vat6 | 90누6972-2 | `¬ Supplied w` | 조문 | 0 |  |
| vat6 | 90누7272-1 | `¬ Supplied w` | 이 판결뿐 | 0 |  |
| vat6 | 94누15752-1 | `Supplied w` | 다른 판결 | 0 | 약함, 검토에서 고침 |
| vat6 | 96누16834-1 | `¬ Supplied w` | 다른 판결 | 0 | 검토에서 고침 |
| vat6 | 98두16675-1 | `¬ Supplied w` | 다른 판결 | 0 | 검토에서 고침 |
| wage36 | 2005도8364-2 | `¬ AgreedInTime w → TimeBarred w` | 조문 | 0 | 약함, 검토에서 고침 |

## 검토에서 내린 것

| 영역 | 쟁점 | 이유 |
|---|---|---|
| acq7 | 2001두2638-1 | 남의 명의 신고·납부가 그 명의인의 채무라는 말은 적용 문장(s7 뒷부분)뿐이고 96다3807은 거기까지 말하지 않는다. 원고 명의의 제2차 신고도 있어 필드가 모호했다. DischargedByFiling·필드·법리·목표 삭제. |
| acq7 | 98두11731-2 | 처분이 본 1995. 12. 14. 취득은 주주에게서 양도받은 것(a10)인데 fromShareholder를 거짓으로 두었다. 다툼(시행령 제78조 제1항의 효력)의 답이 값에 숨는다. 법리 삭제. |
| broker33 | 92누2806-1 | 갱신도 허가에 든다는 근거가 적용 문장뿐이고, 사실 필드가 결론을 되풀이하며, 다툰 2년 경과 문제는 목표에 없음. 규칙·필드 삭제 |
| cit19 | 85누821-1 | 피고가 다툰 회수불능 확정(s17 "손금으로 확정되었다")을 전제로 받아 순환. secondaryTaxLoss·법리 삭제 |
| cit28 | 97누11812-2 | '금융기관 상호 간' 구절이 원심이 소개한 원고 주장이고, lender를 둘로 나눈 어휘가 다툼의 답을 숨김. 규칙·필드·법리 삭제 |
| cit28 | 97누14163-1 | 유예기간 6월이 구절(토지 및 그 지상 건물)보다 더 말함(공장용 부지 2년). 규칙·필드·법리 삭제, f2는 buildingOnLand로 바꿈 |
| cit40 | 92누13622-1 | 다툰 핵심은 나중에 감정가액으로 정할 대금이 계약일에 확정됐는지다. 다른 판결의 법리는 "계약상 확정된 매매대금"을 요건으로 하고, 이 약정도 된다는 것은 이 판결 적용 문장(s19)뿐이다. creditPriceInterest·PriceTerm·관련 필드 삭제. |
| cit41 | 2008두17479-2 | 근거인 2007두19799 s12와 이 판결 s16이 모두 그 사건에 대한 적용 문장이다. 다툰 결론(소득이 조합에 귀속)을 규칙으로 옮긴 것이라 내리고 UnionHasIncome과 필드 넷을 지웠다. |
| cit93 | 2018두58332-1 | '지점이 차입금 이자로 지급했으면 고정사업장이 부담'은 s21의 이 사건 적용 문장에서 만든 규칙이고 상고이유 제2점의 다툼 자체다. 관련 규칙·필드·목표 삭제. |
| cit93 | 2019두47100-2 | 제8호 문언의 요건(국내 사용 또는 국내 지급, 후문의 국내 제조·판매 사용)을 빼고 권리 대가이면 모두 제8호 소득이라고 한 규칙이라 조문보다 넓다. 남는 근거는 이 판결 적용 문장(s28)뿐이다. ListedRightFee·rightFee 삭제. |
| cit93 | 2019두50946-3 | 2019두47100-2와 같다(적용 문장 s37). |
| cit93 | 95누15438-1 | relatedAsset = damagesClaim은 '손해배상청구권뿐'이라는 뜻인데 구절(국내에 소송을 제기하여)은 그렇게 말하지 않는다. 다툰 핵심(국내 자산 관련성)을 사실로 넣은 것이다. |
| copyright | 2011다101148-3 | 허락 범위(처분문서 해석)가 다툼인데 "매체가 다르면 범위 밖"은 근거(제46조 제2항, 2006다21002의 종합 해석)보다 넓다. 매체 enum의 구분이 원심 평가(a78)를 대신한다. outsideMedium·Medium·필드·법리·목표 삭제. |
| copyright | 2015다5170-1 | s12는 "특별한 사정이 없는 한"의 추정인데 규칙이 예외를 빠뜨렸다. 법원은 관계 등을 더 종합해 추단했다(s35). 남은 전제 s34도 원심과 갈린 평가의 핵심. Plagiarism 규칙·필드·법리 삭제. |
| devcharge5 | 2013두26507-1 | 법 시행 전에 끝난 앞 사업도 '부과대상 개발사업'인지가 원심(2013누13817)과 대법원이 갈린 핵심인데 그 판단(s10)을 전제로 받아 순환이다. PreparedLandHousing·필드 3개·법리 삭제. 이 규칙은 Covered와 함께 설 수도 있었다. |
| empins70 | 2013구합2840-1 | 전적의 법리는 근로자가 동의한 유효한 전적을 요건으로 하는데 규칙에 없었고, 필드가 다툰 점(적을 옮겼는가)을 사실로 받았다. 규칙·필드도 지웠다 |
| gift38 | 2018두33449-1 | 판 자의 투자 목적이 곧 인수인인가라는 다툰 평가이고, 필드가 구절에 없는 "취득시킬 목적 없음"까지 말했다. 원심과 갈린 점이다. 규칙·필드도 지웠다 |
| gift45 | 2003두4300-1 | 앞선 독립 검토가 뺀 목표 ¬ Converted에 증명에 쓰이지 않는 사실 하나를 묶어 되살린 것이다. convertedToTrustor = none을 되풀이해 닫힌다. ThirdPartySaleOnly·soldToThird·목표를 지웠다. |
| gift48 | 91누9046-1 | 개인통장 입금+늦은 장부 기장→사용 아님은 이 사건 적용 문장(s9)을 규칙으로 옮긴 것. 규칙·필드 삭제. |
| inh60 | 2004두14373-1 | 다툰 점은 중복과세금지·실질과세인데 목표가 답하지 않고, 사망 당시 자산이라는 구절도 가정형이다. |
| inh60 | 86누361-1 | 공동저당이 아니라는 판단(다툰 핵심)을 전제로 받아 순환이고, 추가담보 사실은 주장·가정뿐이다. |
| inh60 | 90누2062-2 | 다툰 점은 시행령 규정의 효력인데 목표는 근저당권이 있었다는 사실에서 나오는 자명한 말이다. |
| med66 | 2017도10007-1 | 징후 확인+진단서 발급=사망의 진단은 적용 문장(s26·s27)에만 있음. NurseDeathDx·필드·시험·법리 삭제 |
| mort360 | 2005다38300-2 | 법리(s12)는 채권최고액을 말하는데 넘는다고 인정된 것은 정리계획으로 줄어든 책임한도다. restOverCap 뜻이 이 사건 적용(s13)을 숨김. 규칙·필드 삭제 |
| nts14 | 94누6840-3 | 사실로 받은 구절이 "가치적 교환이 아닌"이라는 성격 판단이고 목표는 전제 셋을 묶은 것뿐이다. 실지양도가액이 있으면 GainExceedsActualPrice와 반대 결론이 함께 선다. 사람이 정할 항목(7번)으로 되돌림. |
| nts26 | 2007두16974-1 | 상고심이 다툰 "포탈세액은 존재하지 아니하므로"를 전제로 받아 순환이고, 무신고가 아니라는 전제의 구절은 결론 문장("제3호에 의하여 5년")이다. Period.otherBase·residual_five를 지웠다. |
| nts39 | 95누14770-4 | 다툰 점은 과점주주가 여럿일 때 분별의 이익인데 목표 NoShareLimit은 옛 법이 적용되는 주주라는 전제를 되풀이할 뿐이다. 규칙·법리·목표를 지웠다. |
| nts48 | 93누15939-1 | "법령에 어긋남이 명백"(s8)은 원심을 뒤집은 바로 그 평가라 순환이다. 목표는 그 판단을 묶은 모양이고 일반 문장은 이 판결을 참조한 96누15404에 있다. 원래의 미증명 상태로 되돌림. |
| overt56 | 88다카2974-1 | 근거 s16~s18은 이 사건 원고들에 대한 적용 문장이고 일반 법리로 말한 다른 판결이 없다(2009다51158은 사안이 다르다고만 함). NoExtraPay·extraPayRule·법리를 지웠다. |
| pit101 | 86누13-1 | 다른 판결(88누5273·99두1731·2010두1484)의 기준은 대금을 확정지은 때인데 대금은 1981. 5. 6. 약정에서 정해졌다. 1982. 7. 3. 계약을 거래로 본 것은 이 판결의 적용 판단이고 필드 주석에 숨어 있었다. AppraisalFitsDeal·필드 4개·목표·법리를 지웠다. |
| pit104 | 2016두43091-1 | 명의신탁자가 계약당사자라는 판단은 상고이유 제1점(s9~s11)의 다툼이라 전제로 받으면 순환. NomineeMultiHouse·NomineeHeld·필드·법리·목표 삭제. |
| pit20 | 96누16315-2 | 결론 문장이 곧 법리 문장(s13)이고 사건 사실은 법정이자라는 이름뿐이다. 결론을 규칙 모양으로 옮긴 증명이라 미증명으로 되돌리고 InterestNature·정리·법리를 지웠다. |
| pit39 | 2010두22597-1 | 판결 확정일 귀속은 적용 문장(s13·s14)뿐이고 일반 법리(s9)는 종합 판단. 2010두9372 원문 없음, 시행령 단서는 2015년 신설. 규칙·필드 삭제 |
| pit80 | 81누244-1 | "인정할 만한 자료가 없으므로"라는 증명 부족의 평가를 받아 합리성 결여를 되풀이했다. 근거 판결들도 일반 법리 문장이 아니다 |
| pit80 | 81누48-2 | "아무런 입증을 발견할 수 없으므로"가 결론을 정하는 평가다. HighRateUnsupported를 지웠다 |
| pit80 | 98두1581-1 | 96누14227은 총액 확인서를 배척했다. 비율로 산출한 월별 금액 확인이면 실지조사라는 말은 이 판결의 적용 s9뿐이다 |
| pit88 | 98두199-1 | 다툼이 명의 회복·무상이라는 특별한 사정뿐인데 그것이 없다는 조건을 목표에 두어 비켜 갔다. 남는 것은 기존 Onerous 정의를 펼친 것이다. MutualSettlement·mutualConcession·목표 삭제. |
| pit96 | 81누393-3 | 가까운 매매대금이 정상가액이라는 규칙은 적용 문장 s23뿐이고 상고이유 제3점이 다툰 평가다. 규칙·필드·법리를 지웠다 |
| pit96 | 84누402-1 | 정상가액 3,120,000원이 '상당하다'는 평가가 상고이유 제1점의 다툼이라 순환이다. AcqStdWrong을 지웠다 |
| pit96 | 93누15090-1 | 금액 관계가 원고의 주장("주장하고 있는 터")뿐이고 인정사실이 아니다 |
| plan48 | 2005두9583-2 | 다툰 점이 권한 있는 관할청의 인가·고시인지인데, 고시 사무를 위임받았다는 답을 사실로 받았다. 규칙과 필드를 지웠다. |
| plan48 | 2021다283520-2 | 뒤의 고시가 시행자와 관련이 없다는 s20은 원심과 갈린 핵심 평가다. 목표도 두 전제를 묶은 것뿐이었다. 규칙과 필드를 지웠다. |
| plan48 | 90누9971-2 | 87누1141은 토지세목만 말한다. 소유자·관계인까지 넓힌 근거는 적용 문장(s16)뿐이고, 당초 고시와 같다는 취지의 생략이라는 사정이 빠졌다. |
| plan48 | 90누9971-3 | -2와 같은 규칙에 기댄다. 쟁점인 불가쟁력(s17)도 말하지 않는다. |
| prop107 | 2005두15045-1 | 제73조 준용 판결은 종합토지세 사건이고 증여가 아니다. 증여계약만으로 재산세의 사실상 소유자라 한 규칙은 판결이 든 가등기와 사용·수익·처분권을 빠뜨려 넓다. donee 갈래와 필드 삭제. |
| prov288 | 2014라453-1 | 농지취득자격증명이 없으면 장애라는 말은 이 결정의 적용 문장(s17)뿐이고 제1심과 갈린 다툼의 핵심이다. 84다카2331의 예외(정당한 이유 없이 게을리한 때)도 빠졌다. 규칙·법리·목표를 지웠다. |
| rent21 | 2025두31007-2 | 목표가 앞선 제1항 승인을 말하지 않아 다툼(재차 승인)과 떨어져 있고, 부도 등은 같은 판결 쟁점 3에서 다툰 평가인데 사실로 받았다. DefaultApprovalGround와 법리를 지웠다. |
| seiz246 | 2008마1774-1 | "선처를 바란다"를 압류에서 풀어 달라는 것으로 옮겨 구절보다 더 말했고, 법리(s14)의 특별한 사정 예외가 규칙에 없었다. 규칙·필드 삭제, 결론 키는 undetermined로 되돌림. |
| seiz246 | 2012다203461-1 | stateGrant가 s9보다 넓고, 성질상 국가와 보유자 사이에서만 수수·결제되어야 한다는 다툰 평가를 규칙에 숨겼다. 규칙·필드 삭제. |
| shmeet376 | 2020다285697-1 | SeatTermUnset의 핵심(지위마다 임기를 본다)은 적용 문장 s20뿐. 규칙·필드·법리 삭제 |
| shmeet376 | 2024다321829-2 | 청구 없는 명부 기재는 적법하지 않다는 규칙(noRequest)을 말한 판결이 없음. 2017다231980은 청구에 따른 심사만 말하고, 대법원 이유는 작성 권한(s53). WrittenDefect 등 삭제 |
| stateprop72 | 2012두23358-1 | 다툰 권한 이전을 규칙으로 옮김. 근거 두 판결 모두 여러 사정을 종합한 적용 문장이고 조문만으로는 나오지 않음. 규칙·필드 삭제 |
| vat17 | 2000두79-1 | 공동매수인이 각자 부담 부분만큼 공급받은 자라는 규칙은 조문에 없고 이 사건 적용 문장(s8)뿐이다. 다툰 공동사업자 점도 규칙이 지나쳤다. 규칙·필드·목표 삭제. |
| vat26 | 95누1071-4 | 92누9715의 문장도 그 사건 적용 문장이고, 시행령 제35조 본문 괄호의 예외(부수되지 않는 용역의 독립 공급)가 규칙에 빠져 있다. 규칙·필드 삭제. |
| vat29 | 2001두3105-2 | 부담금 전가가 대가라는 말은 원심의 적용(s11)뿐이다. 공공요금 대행 판결들은 이를 말하지 않는다 |
| vat29 | 2017두69977-1 | 차이가 있는데 그대로 쓰면 틀렸다는 규칙은 근거보다 넓고 전대료를 시가로 본 96누13과 어긋난다. 유사성은 종합 평가 |
| vat29 | 89누169-4 | 같은 규칙. 사소한 차이만 있어도 방법이 틀렸다고 나오고 "시가로 삼을 수 없다"는 종합 평가다 |
| vat29 | 91누8104-1 | 영 제48조 제1항의 대가관계(누구의 용역인가)가 다툼인데 규칙이 건너뛰었다. 항목과 규칙을 지웠다 |
| vat6 | 2001두6586-2 | 새 용도 값(판매)의 배타성에 답이 숨어 있다. |
| vat6 | 2011두3623-1 | 귀속 이행 요구를 채납의 의사표시로 본 대법원 평가를 사실로 받았고, 앞선 검토가 사람 결정으로 남겨 둔 옮김이다. |
| vat6 | 83누104-1 | 근거가 적용 문장(위 인정과 같이)뿐이고 LineTransferOk는 사실을 되풀이할 뿐 규칙으로 일하지 않는다. |
| vat6 | 83누30-1 | 적용 문장(이 판결 s18, 90누2383 s20)에서 만든 규칙이다. |
| vat6 | 86누422-1 | 있던 규칙의 직접 근거가 이 사건 적용 문장뿐이고 법원의 둘째 이유가 빠졌다. 사람 결정으로 남겨 둔 것이다. |
| vat6 | 90누2383-4 | 적용 문장(83누30 s18, 이 판결 s20)에서 만든 규칙이다. |
| vat6 | 90누7104-2 | 목표가 전제를 되풀이하고 closedOn=none이 판결문의 침묵에서 왔다. |
| vat6 | 93누14134-1 | 규칙이 법인·불특정 다수인·광고선전 요건을 뺐고, 그 요건의 구절은 다툰 평가뿐이다. |
| vat6 | 97누12082-2 | 규칙이 두 판결의 적용 문장에서 나왔고 2004두534의 예외보다 넓다. |
| vat6 | 97누6100-1 | '조합 자체의 독립한 계산'은 원심을 뒤집은 다툰 평가라 순환이고 규칙도 이 사건 적용 문장이다. |
