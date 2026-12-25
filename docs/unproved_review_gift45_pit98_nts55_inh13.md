# 미증명 쟁점 재검토: gift45 · pit98 · nts55 · inh13

기준: `4a777008`을 병합한 `0d558e65`(시작 커밋 `b2c600a4`). 대장·규칙·Lean은 고치지 않았고 아래 내용은 모두 제안이다.

## 요약

미증명 152건(부분 증명 85건)을 모두 보았고 못 본 쟁점은 없다.

| 영역 | 본 것 | 맞음 | 보완 | 낡음 | 틀림·재검토 |
|---|---|---|---|---|---|
| gift45 | 71 | 55 | 2 | 14 | 0 |
| pit98 | 24 | 20 | 4 | 0 | 0 |
| nts55 | 29 | 25 | 2 | 0 | 2 |
| inh13 | 28 | 24 | 4 | 0 | 0 |

- **새 반대 결론: 없다.** 알려진 것(`docs/opposite_check_main22.md`)과의 대응:
  - nts55 6쟁점 가운데 85누147-1 · 89누923-1 · 99두1557-3은 미증명 목록에 있고 `Unlawful`이 선다. 나머지 2005두10170-1·-2 · 2009두13436-1은 증명됨이라 이번 범위 밖이다.
  - gift45 3쟁점 가운데 86누486-1(`¬ Deemed`) · 88누3925-1(`Deemed`)은 미증명 목록에 있다. 2019두36971-3은 지금 증명됨이다. 90누1441-1의 `Deemed`는 그 문서의 (라)(본문 요건 설계)로 3건과 따로 알려진 것이다.
  - pit98 1쟁점(2007두14107-1)은 증명됨이라 이번 범위 밖이다.
- **이유가 틀린 쟁점**
  - 96누17998-1: "법리가 규칙에 없다"(rule_gap)고 적었지만 `Excused.superseding`이 그 법리다. 빠진 것은 정기과세처분이 `supersedes`(증액경정·변경한 처분)인지다.
  - 99두1557-3: s19의 "전치절차를 적법하게 거쳐 … 국세청장과 국세심판소로 하여금 … 판단할 기회"를 `priorMerits`로 받지 않았는데, 96누17998 대장은 "적법한 전심절차를 거쳐"를 받았다. 기준이 다르다.
  - gift45 14건(낡음): 증명 부족을 `avoidance`로 받지 못한다고 적었지만 지금 규칙과 형제 쟁점은 받는다. 대부분 명의개서 구절이 없어 결론은 그대로다.
- **증명이 설 수 있는 쟁점**(모두 사람 결정이 필요하고, 이번에 대장에 넣지 않았다)

| 쟁점 | 필요한 것 | 문장 |
|---|---|---|
| gift45 2003두4300-1 · 2005두10200-3 | `¬ Converted` · `¬ Returned`를 허용 목표에 추가 | s10, s11 / s12 |
| gift45 2016두51689-1 | 지금 전제로 `Deemed`(법원은 결론 미확정) | s21, s23 |
| gift45 90누3942-1 | 취득 시기 상한(1988.2)을 Findings에 추가하면 `Deemed`(법원은 결론 미확정) | s9 |
| pit98 2001두11144-1 · 99두4310-4 | 전제만으로 `Timing.payment`(2001두11144는 법원 결론 없음, 99두4310은 법원이 그 규정의 적용을 배척) | 표 참조 |
| pit98 2001두2133-3 | `paid := 1989.4.3`(원고 주장 절의 날짜)이면 `Lawful` | s17 |
| pit98 83누78-1 | 약정 잔금일을 `firstPartDue`로 받으면 `Unlawful` | a8 |
| pit98 2010두12033-1 | `memberHousing`과 전제를 더하면 `Lawful` | a38, a44 |
| pit98 99두1731-4 · 2000두6282-1 | `regBeforePay`(판단)와 `regIsNominee = false`를 받으면 At registration | s12(99두1731) |
| nts55 96누17998-1 | `supersedes = true`(시험함) 또는 `opportunity`·`harsh`를 받으면 `ExhaustOk` | s6, s7, s8 |
| nts55 99두1557-3 | `priorMerits = true`면 `ExhaustOk`(대장의 부분 증명). `Unlawful`도 함께 선다 | s19 |
| nts55 85누147-1 · 89누923-1 | 85누147은 `priorMerits`·`supersedes`, 89누923은 `priorMerits`·`opportunity`·`harsh`를 받으면 `ExhaustOk`. `Unlawful`이 함께 선다 | s16, s19, s20 / s10, s17, s22 |
| inh13 2008두4275-1 | `inBusinessBooks = false`(Bool의 false = 인정하지 않음)면 `¬ Deductible`(시험함) | s9, a12, a35, a39 |
| inh13 94누9719-1 | `actTiming = .before 2`면 `¬ Presumed`(시험함). 문맥에서 읽는 값 | s7, s8 |

## 값이 `none`이면 부정이 증명되는 꼴

네 영역 모두에 있다. "값을 모른다"를 `none`으로 전제하면 미정이 아니라 부정이 증명된다. 필드를 그냥 말하지 않으면(전제에 없으면) 증명되지 않는다.

| 영역 | 전제 | 증명되는 것 | 확인 |
|---|---|---|---|
| gift45 | `lawBefore`·`lawAs`·`regDate` 모두 `none`, `record ≠ stale` | `¬ Deemed`, `¬ NoAvoidance` | 임시 g45b.lean |
| gift45 | 동의 `none` / 명부 유무 `none` | `¬ Unilateral` / `¬ StatementCounts` | g45b.lean |
| pit98 | `premise = none` | `¬ Lawful ∧ ¬ Unlawful` | p3.lean |
| pit98 | 취득 사실이 있고 `transferDate`·버전 `none`, 1983년 전 | `¬ NewAct ∧ ¬ OldAct` | p3.lean |
| pit98 | `nInst = none` | `¬ Installment` | p3.lean |
| nts55 | `suitFiled`·`suitAmended = none` | `¬ SuitTimely ∧ ¬ SuitLate` | nts55d.lean `noSuit` |
| nts55 | 청구의 `filed = none` | `¬ ClaimTimely ∧ ¬ ClaimLate` | `noClaim` |
| nts55 | 결정 통지·후속 통지·`correction = none` | `¬ SuitTimely ∧ ¬ SuitLate`(국세) | `noStart` |
| inh13 | `lawBefore`·`death = none` | `¬ Presumed`, `¬ GiftInPeriod`, `¬ ExcessIgnoredWrongly` | 부록 |
| inh13 | `donee = none` / `resident = none` | `¬ GiftInPeriod` / `¬ Deductible` | 부록 |
| inh13 | 금액 또는 인출 뒤 재예입액 `none` | `¬ ThresholdMet` | 부록 |

- 2006두9207-1은 `lawBefore = none`이 이미 전제다. `death = none`까지 전제하면 `¬ ExcessIgnoredWrongly`가 증명되는데 법원 결론(위법)과 반대다. 지금 전제에는 `death`가 없어 증명되지 않는다.
- 반대 방향으로 `none`을 "없었다"로 읽는 곳도 있다. nts55 `holidays = none`은 빈 목록이고, pit98 `Earliest`는 `none`인 날을 일어나지 않은 것으로 본다.
- 함께 본 것: nts55의 `made`·`reinvest`·`priorMerits`는 기본값이 `false`라 `none`이 없다. 전제에서 말하지 않으면 증명에 쓰이지 않는다.

## 읽는 법

- 이유 판정: 맞음 = 적힌 이유와 분류가 원문·규칙과 맞음. 보완 = 결론은 같지만 빠진 근거가 있음. 낡음 = 이유가 지금 규칙·관례와 다름. 틀림 = 사실과 다름. 재검토 = 같은 종류의 표현을 다른 쟁점과 다르게 처리함.
- 증명 가능: 지금 규칙과 원문 사실만으로 서는지. 판단이나 결론을 전제로 받아야 서는 것은 증명으로 치지 않았다.
- 반대 결론 시험: "반례: X"는 전제를 모두 만족하면서 X가 거짓인 모형을 Lean으로 확인했다는 뜻, 곧 X는 전제에서 증명되지 않는다. 모형의 나머지 값은 자유롭게 골랐으므로 판결문과 어울리지 않는 값일 수 있다. nts55는 전제가 말하지 않는 심사·심판청구를 "했다"로 둔 모형을 썼다. 전제가 없는 쟁점은 시험하지 않았다(gift45 1, nts55 1, inh13 2). inh13 97누5480-2는 반대 목표가 없어 시험하지 않았다.

## 시험 명령과 종료 코드

`source <cache>/vjk/env.sh; LEAN_NUM_THREADS=2; lake env lean <파일>`. 파일은 임시 폴더에 두었다가 지웠다. 부록의 `step.lean`·`claims.lean`만 문서에서 다시 돌릴 수 있고, 반례 모형 파일(`*_opp.lean`, `nts55d.lean`)은 남아 있지 않다.

| 파일 | 종료 | 내용 |
|---|---|---|
| gift45_opp.lean | 1 | 반례 216개 중 210 성공, 실패 6은 아래 파일에서 확인 |
| g45b.lean | 0 | gift45 남은 6건과 `none` 꼴 |
| pit98_opp.lean | 1 | 24건 중 19건은 어떤 `Timing`도 강제되지 않음. 나머지는 p3.lean |
| p3.lean | 0 | pit98 남은 5건, 증명 후보, `none` 꼴 |
| nts55c_opp.lean | 1 | 일반 보조정리로 반례. 실패분은 nts55d.lean |
| nts55d.lean | 0 | nts55 남은 반례, 알려진 반대 결론 3건, `none` 보조정리 |
| inh13_opp.lean | 0 | 반례 33개 |
| step.lean | 0 | 부록 A |
| claims.lean | 0 | 부록 B: 알려진 반대 결론, 증명이 설 수 있는 쟁점, `none` 꼴 |
| `lake build`(네 영역 `.Cases`) | 0 | 병합 뒤 산출물 확인 |

먼저 만든 nts55 일괄 `simp` 시험은 시간 초과가 많아(78개 중 68개 실패) 결과로 쓰지 않았다.

## 제안

1. 96누17998-1 `unproved_reason`·`unproved_kind` 정정, 99두1557-3과 `priorMerits` 기준 통일.
2. gift45 낡음 14건의 이유 문구 갱신.
3. pit98 2008두5650-1의 `lawBefore 10408`은 법인세법 번호다. 전제 정정.
4. gift45 90누3942-1에 취득 시기 상한 추가.
5. 값 미정(`none`)에서 부정이 서는 것을 허용할지, 예외 부재를 요구할지는 사람이 정한다.

## gift45: 미증명 71건(부분 증명 53), 본 것 71, 못 본 것 0

| 쟁점 | 분류 / 법원 결론 | 부분 | 이유 판정 | 근거 문장 | 증명 가능 | 반대 결론 시험 | 메모 |
|---|---|---|---|---|---|---|---|
| 2003두13649-1 | rule_gap / deemed | 예 | 낡음 | s8,s12 | 아니오(결론 전제) | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | 증명 부족은 이제 avoidance로 받는 관례라 "추정을 옮기지 않아" 이유는 낡음. Deemed 불가(명의개서 구절 없음)는 맞음 |
| 2003두4300-1 | rule_gap / deemed | 예 | 맞음 | s10,s11 | 목표 추가 시 | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | ¬Converted는 사실 전제만으로 부분 증명돼 있음. 허용 목표에 넣을지는 사람 |
| 2003두4300-2 | rule_gap / deemed | 예 | 낡음 | s15,s16 | 아니오(결론 전제) | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | avoidance 이유만 낡음. 명의개서 구절 없음은 맞음 |
| 2004두11220-1 | rule_gap / deemed | 예 | 낡음 | s11 | 아니오(결론 전제) | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | 사유 안에 "아직 옮기지 않았다"고 적혀 있음 |
| 2004두11220-2 | rule_gap / deemed |  | 맞음 | s12 | 아니오 | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | 추정 번복 법리가 규칙에 없음 |
| 2005두10200-3 | other / deemed | 예 | 맞음 | s12 | 목표 추가 시 | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | ¬Returned는 returnKind=proceeds 사실만으로 섬. 허용 목표에 없음 |
| 2005두14714-1 | court_undetermined / undetermined |  | 맞음 | s47,s48,s50 | 아니오 | 반례: Deemed,¬Deemed | 파기환송. 명의개서 구절 없음 |
| 2007두15780-1 | court_undetermined / undetermined |  | 맞음 | s14 | 아니오 | 반례: Deemed,¬Deemed | 일방 개설 "볼 여지"뿐 |
| 2007두17175-1 | rule_gap / deemed | 예 | 보완 | s10,s13,s14 | Deemed만(다툰 점 밖) | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | 부분 NameLent에서 Deemed가 바로 섬. 무효 논점은 규칙에 없어 증명으로 세면 다툰 점이 빠짐 |
| 2009두5404-1 | court_undetermined / undetermined | 예 | 맞음 | s10,s11 | 아니오 | 반례: Deemed,¬Deemed | 실제소유자 여부 미판단 |
| 2010두24968-2 | no_facts / deemed | 예 | 낡음 | s9,s13 | 아니오(결론 전제) | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | 같은 판결 -1은 s13을 avoidance로 받아 ¬NoAvoidance를 증명. 명의개서 구절 없음 |
| 2011두10232-1 | rule_gap / deemed | 예 | 맞음 | s14,s16 | 아니오 | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | ¬Unilateral은 consent=none이면 전제 없이 증명되므로 목표로 삼으면 안 됨 |
| 2011두10232-2 | no_facts / deemed | 예 | 낡음 | s23,s24 | 아니오(결론 전제) | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | 같은 판결 -3은 s23을 avoidance로 받음 |
| 2011두10232-4 | court_undetermined / undetermined | 예 | 맞음 | s31,s32 | 아니오 | 반례: Deemed,¬Deemed | 파기환송 |
| 2011두181-3 | no_facts / deemed | 예 | 낡음 | s25 | 아니오 | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | 명의개서 구절 없음은 맞음. "회피할 수 있게 되었으므로 … 보기도 어렵다"는 avoidance 관례 대상 |
| 2011두8765-1 | no_facts / deemed | 예 | 낡음 | s10,s15 | 아니오 | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | 명의개서 구절 없음은 맞음(-2는 명의신탁일을 regDate로 받음). avoidance 이유는 관례와 다름 |
| 2012두13207-2 | vocab_gap / deemed | 예 | 맞음 | s14,s15 | Deemed만(다툰 점 밖) | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | 다른 수탁자 매각대금이라는 유래 값과 ¬Repeated 목표가 없음 |
| 2012두5848-1 | no_facts / deemed |  | 맞음 | s10,s16 | 아니오 | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | 1차분 실제소유자 상이는 s16·쟁점2에 있음 |
| 2012두5848-3 | court_undetermined / undetermined | 예 | 맞음 | s16,s17 | 아니오 | 반례: Deemed,¬Deemed | 파기환송 |
| 2012두8151-1 | rule_gap / deemed | 예 | 맞음 | s10,s18 | Deemed만(다툰 점 밖) | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | 원상회복 배제 여부가 규칙에 없음 |
| 2013두16982-2 | rule_gap / deemed | 예 | 낡음 | s16,s17 | 아니오(결론 전제) | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | 같은 판결 -1이 avoidance로 증명 |
| 2014두2331-2 | rule_gap / deemed | 예 | 낡음 | s21,s22 | 아니오(결론 전제) | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | 같은 판결 -1이 avoidance로 증명 |
| 2014두2331-5 | court_undetermined / undetermined |  | 맞음 | s49,s51 | 아니오 | 반례: Deemed,¬Deemed | 파기환송 |
| 2014두42117-1 | court_undetermined / undetermined |  | 맞음 | s10,s11 | 아니오 | 반례: Deemed,¬Deemed | "해당할 여지" |
| 2016두1165-3 | court_undetermined / undetermined | 예 | 맞음 | s30,s31,s32 | 아니오 | 반례: Deemed,¬Deemed | 최초 전환사채 과세 가능 여부를 조건으로만 말함 |
| 2016두46380-1 | rule_gap / deemed | 예 | 낡음 | s10,s17 | 아니오 | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | 명의개서 구절 없음("자신의 명의로 배정")은 맞음. avoidance 이유는 낡음 |
| 2016두50792-3 | rule_gap / deemed | 예 | 낡음 | s28,s29 | 아니오(결론 전제) | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | Deemed는 부분 증명에 있음. 남은 것은 avoidance뿐 |
| 2016두50792-5 | rule_gap / deemed | 예 | 맞음 | s35,s36 | Deemed만(다툰 점 밖) | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | 수탁자 사이 이중과세 법리 없음 |
| 2016두51689-1 | court_undetermined / undetermined | 예 | 맞음 | s21,s23 | 아니오 | Deemed 증명됨(법원은 결론 미확정이라 반대는 아님) | "볼 여지가 크다" |
| 2016두55049-1 | court_undetermined / undetermined | 예 | 맞음 | s28,s30 | 아니오 | 반례: Deemed,¬Deemed | 주주명부 존부 미판단. registerExists=none이면 ¬StatementCounts가 증명됨(4번 꼴) |
| 2017두39419-2 | court_undetermined / undetermined |  | 맞음 | s32,s33 | 아니오 | 반례: Deemed,¬Deemed | 파기환송 |
| 2018두35025-2 | rule_gap / notDeemed |  | 맞음 | s15,s17 | 아니오 | 반례: Deemed | 국조법 준용 범위가 규칙에 없음 |
| 2018두36172-1 | no_facts / deemed | 예 | 맞음 | s11,s18 | 아니오 | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | 주주명부 미작성 인정 구절 없음(s18은 제3항 적용 결론) |
| 2018두37755-2 | no_facts / notDeemed | 예 | 맞음 | s18,s21 | 아니오 | 반례: Deemed | 기존 주식이 과세 대상이었다는 구절 없음 |
| 2018두37755-6 | rule_gap / notDeemed |  | 맞음 | s64,s66 | 아니오 | 시험 안 함(전제 없음) | ¬ownerDiffers를 받으면 결론을 전제로 받음 |
| 2020두32227-1 | rule_gap / notDeemed |  | 맞음 | s9,s10 | 아니오 | 반례: Deemed | 증명책임 규칙 없음 |
| 84누510-1 | no_facts / notDeemed |  | 맞음 | s8,s10 | 아니오 | 반례: Deemed | 등기일 없음(1978.9.은 착수 시점) |
| 85누313-1 | rule_gap / notDeemed |  | 맞음 | s8,s9 | 아니오 | 반례: Deemed | 원인무효 등기 법리 없음 |
| 85누677-1 | court_undetermined / undetermined | 예 | 맞음 | s16,s17 | 아니오 | 반례: Deemed,¬Deemed | 파기환송 |
| 85누934-1 | rule_gap / notDeemed |  | 맞음 | s13,s15 | 아니오 | 반례: Deemed | 양도담보 법리 없음 |
| 86누382-2 | court_undetermined / undetermined | 예 | 맞음 | s14,s17 | 아니오 | 반례: Deemed(lawBefore := some 0, lawAs와 어긋나는 값이라 약한 반례). lawBefore 미정이면 Deemed가 섬 | 파기환송 |
| 86누486-1 | rule_conflict / deemed | 예 | 맞음 | s17 | 아니오 | **알려진 반대 결론** ¬Deemed 증명됨 | 알려진 충돌(회원권은 대상 아님) |
| 87누1052-1 | no_facts / deemed | 예 | 맞음 | s10,s13 | 아니오 | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | 등기일·번호 없음. 그 결과 반대(¬Deemed)가 증명되는지 시험 대상 |
| 87누512-1 | no_facts / notDeemed | 예 | 맞음 | s19 | 아니오 | 반례: Deemed | 신탁법상 신탁 부정 구절 없음 |
| 88누2632-2 | no_facts / deemed | 예 | 맞음 | s17 | 아니오 | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | 부분 증명 ¬Unilateral은 consent=none에서 저절로 나옴 |
| 88누27-1 | no_facts / deemed | 예 | 맞음 | s11,s12 | 아니오 | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | 등기일·번호 없음 |
| 88누3925-1 | rule_gap / notDeemed | 예 | 맞음 | s13,s14 | 아니오 | **알려진 반대 결론** Deemed 증명됨 | 알려진 반대(Deemed) |
| 88누4997-1 | court_undetermined / undetermined |  | 맞음 | s7,s8 | 아니오 | 반례: Deemed,¬Deemed | 파기환송 |
| 88누5464-1 | no_facts / notDeemed | 예 | 맞음 | s7,s10 | 아니오 | 반례: Deemed | 등기일·번호 없음 |
| 89누3465-1 | no_facts / deemed |  | 맞음 | s8,s9 | 아니오 | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | 등기일·장부 없음 |
| 89누4857-1 | court_undetermined / undetermined | 예 | 맞음 | s8,s12 | 아니오 | 반례: Deemed,¬Deemed | 파기환송 |
| 89누7832-1 | vocab_gap / notDeemed | 예 | 맞음 | s8 | 아니오 | 반례: Deemed | 수탁자 쪽 일방 등기를 적을 값 없음 |
| 89누8224-1 | rule_gap / deemed | 예 | 보완 | s9,s14 | 아니오 | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | "소외 1의 소유권취득을 위하여"가 실제소유자 상이의 간접 근거(사람 확인). 원인무효·신의칙은 규칙에 없음 |
| 89누8224-2 | no_facts / deemed | 예 | 낡음 | s14 | 아니오(결론 전제) | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | avoidance 관례와 다른 이유 |
| 90누1403-1 | no_facts / notDeemed | 예 | 맞음 | s11 | 아니오 | 반례: Deemed | 등기일·번호 없음 |
| 90누1441-1 | no_facts / notDeemed | 예 | 맞음 | s8,s9 | 아니오 | **알려진 반대 결론** Deemed 증명됨(Excepted는 전제에서 서지 않음) | "있었다고 단정할 수 없다"만 있음 |
| 90누2062-1 | no_facts / deemed | 예 | 낡음 | s8,s12 | 아니오 | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | 버전 조건 부재는 맞음. avoidance 이유는 낡음 |
| 90누2291-1 | no_facts / notDeemed |  | 맞음 | s9 | 아니오 | 반례: Deemed | 등기일·번호·등기 구절 없음 |
| 90누2321-1 | no_facts / notDeemed |  | 맞음 | s9 | 아니오 | 반례: Deemed | 등기일·번호·등기 구절 없음 |
| 90누240-1 | no_facts / notDeemed | 예 | 맞음 | s8,s9 | 아니오 | 반례: Deemed | 등기일·번호 없음 |
| 90누3430-1 | no_facts / deemed |  | 맞음 | s10,s14,s15 | 아니오 | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | 등기일·번호 없음, 실제소유자 판단 구절 없음 |
| 90누3461-1 | no_facts / notDeemed | 예 | 맞음 | s7 | 아니오 | 반례: Deemed | 등기일·번호 없음 |
| 90누3942-1 | court_undetermined / undetermined | 예 | 맞음 | s10 | 아니오 | 반례: regDate 19980101. s9의 취득 시기 상한(1988.2)을 Findings에 넣으면 Deemed가 섬(법원 미확정) | 파기환송 |
| 90누4143-1 | no_facts / notDeemed | 예 | 맞음 | s9 | 아니오 | 반례: Deemed | 1982.8.13.은 영업 개시일 |
| 90누424-1 | no_facts / notDeemed | 예 | 맞음 | s8 | 아니오 | 반례: Deemed | 명의개서일 없음 |
| 90누5023-1 | no_facts / deemed | 예 | 맞음 | s8 | 아니오 | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | 실제소유자 판단·등기일 없음 |
| 90누530-1 | court_undetermined / undetermined | 예 | 맞음 | s8,s9 | 아니오 | 반례: Deemed,¬Deemed | 파기환송 |
| 90누8329-1 | no_facts / notDeemed | 예 | 맞음 | s8 | 아니오 | 반례: Deemed | 버전 조건 없음 |
| 90누9322-1 | no_facts / notDeemed | 예 | 맞음 | s8,s9 | 아니오 | 반례: Deemed | s8의 "1990.12.31. 법률 제3474호"는 날짜와 번호가 어긋남(4283 오기로 보임, 사람 확인) |
| 91누1868-1 | court_undetermined / undetermined | 예 | 맞음 | s25,s26,s27 | 아니오 | 반례: Deemed,¬Deemed | 파기환송 |
| 94누11729-1 | rule_gap / deemed | 예 | 낡음 | s8,s12,a13 | Deemed만(다툰 점 밖) | 반례: ¬Deemed,Excepted,Unilateral,Repeated,Returned | avoidance 이유 낡음. s8의 "법률 제4283호로 개정된 것"(lawAs)이 전제에 없음 |

## pit98: 미증명 24건(부분 증명 6), 본 것 24, 못 본 것 0

| 쟁점 | 분류 / 법원 결론 | 부분 | 이유 판정 | 근거 문장 | 증명 가능 | 반대 결론 시험 | 메모 |
|---|---|---|---|---|---|---|---|
| 2000두5852-2 | no_facts / unlawful | 예 | 맞음 | s7,s10 | 아니오(결론 전제) | 반례: 어떤 Timing도 없음 | 출자 이행일은 결론 절(s10)에만 있음 |
| 2000두6282-1 | no_facts / lawful |  | 맞음 | s8,s9 | At registration만(판단을 전제로 받을 때) | 반례: 어떤 Timing도 없음 | regBeforePay는 '제2호 적용' 결론. 99두1731과 같은 꼴이므로 한쪽으로 맞출지 사람 |
| 2001두11144-1 | court_undetermined / undetermined | 예 | 보완 | s6,s7 | At payment(전제만) | Timing.payment 증명됨(법원 결론 없음, premise 없음) | 전제만으로 Timing.payment 1994.8.30.이 섬. 법원은 결론을 내지 않았고, '각 호가 아니다'를 안 넣은 본문 설계 때문. 사유에 적혀 있지 않음 |
| 2001두2133-3 | no_facts / lawful | 예 | 보완 | s17,s18 | 예(당사자 주장 절의 날짜를 받으면 Lawful) | 전제의 paid는 값 미정: 반례(1980년)로 강제 안 됨. 1989.4.3.이면 Lawful(법원과 같음) | 1989.4.3.은 s17의 원고 주장 절에 있고 법원이 '그 대금청산일'로 받음. 받을지는 사람 |
| 2002두6422-1 | no_facts / lawful |  | 맞음 | s8,s9 | 아니오 | 반례: 어떤 Timing도 없음 | 날짜 없음 |
| 2004두1520-2 | vocab_gap / unlawful |  | 맞음 | s12 | 아니오 | 반례: 어떤 Timing도 없음 | '1998. 6.경' |
| 2007두146-2 | vocab_gap / unlawful | 예 | 맞음 | s11 | 아니오 | 반례: 어떤 Timing도 없음 | '2003. 11.' |
| 2008두5650-1 | no_facts / unlawful |  | 맞음 | s12,s13,s16 | 아니오(결론 전제) | 반례: 어떤 Timing도 없음 | 전제 lawBefore 10408은 법인세법 번호로 이 필드(소득세법 번호)의 뜻과 다름(m1): 대장 정정 제안 |
| 2010두12033-1 | rule_gap / lawful |  | 맞음 | a35,a38,a44,b21 | 조건부(memberHousing·premise를 더하면 Lawful) | 반례: 어떤 Timing도 없음 | a44에 처분이 본 기산일(사용승인일)이 있음. 분양권 대금일(b18)을 paid로 안 적는 선택이 다툼의 답이라 사람 확인 |
| 80누303-1 | court_undetermined / undetermined |  | 맞음 | s8,s16 | 아니오 | 반례: 어떤 Timing도 없음 | 파기환송 |
| 83누78-1 | rule_gap / unlawful |  | 보완 | s10,s11,a8,a14 | 예(a8 약정 잔금일을 firstPartDue로 받으면 Unlawful) | 반례: 어떤 Timing도 없음 | 잔금이 '계약금 이외 대가의 일부'라는 법리를 필드 배정으로 받는 것이라 사람 확인. 30일 의제는 규칙에 없어 반대 결론은 서지 않음 |
| 87누711-1 | vocab_gap / lawful | 예 | 맞음 | s8,s11 | 아니오 | 반례: 어떤 Timing도 없음 | 불확정일을 적을 값 없음 |
| 89누4710-1 | no_facts / unlawful |  | 맞음 | s9,s10 | 아니오 | 반례: 어떤 Timing도 없음 | 양도일 없음 → 버전이 정해지지 않음(4번 꼴) |
| 91누7439-2 | rule_gap / unlawful |  | 맞음 | s12 | 아니오 | 반례: 어떤 Timing도 없음 | '시기 미도래'를 말할 목표 없음 |
| 92누19651-1 | court_undetermined / undetermined |  | 맞음 | s10,s12 | 아니오 | 반례: 어떤 Timing도 없음 | 파기환송 |
| 92누8194-1 | no_facts / unlawful | 예 | 맞음 | s8,s9 | 아니오 | 반례: 어떤 Timing도 없음 | '늦어도 1975.5.5.' 상한만 있음 |
| 94누14827-1 | rule_gap / unlawful |  | 맞음 | s8,s9 | 아니오 | 반례: 어떤 Timing도 없음 | 잔여재산분배 법리 없음 |
| 95누3527-1 | no_facts / lawful |  | 맞음 | s9 | 아니오 | 반례: 어떤 Timing도 없음 | 날짜·횟수 없음 |
| 95누3527-2 | no_facts / lawful |  | 맞음 | s13 | 아니오 | 반례: 어떤 Timing도 없음 | 날짜 없음. 지분별 시기를 적을 수 없음 |
| 96누16377-1 | no_facts / lawful |  | 맞음 | s9,s10 | 아니오 | 반례: 어떤 Timing도 없음 | 거래 사실 없음 |
| 97누13863-1 | rule_gap / lawful |  | 맞음 | s8 | 아니오 | 반례: 어떤 Timing도 없음 | 조합의 취득일(1990.11.30.)을 적을 필드 없음. s8의 원고 잔대금 납부일 1992.11.16.은 분양대금이라 paid에서 뺀 것으로 보임 |
| 98두5279-1 | rule_gap / lawful |  | 맞음 | s10,s14 | 아니오 | 반례: 어떤 Timing도 없음 | 날짜 없음 |
| 99두1731-4 | no_facts / lawful |  | 보완 | s8,s12,s29 | At registration(s12를 판단 전제로 받으면) | 반례: 어떤 Timing도 없음 | World 문서는 청산일이 없을 때 '청산 전 등기' 판단을 받게 함. s12가 이 사건 판단인지(원심의 전제 꼴)는 사람. s8은 처분이 등기일 당시 가액으로 과세했다고 해 premise 근거가 될 수 있음 |
| 99두4310-4 | rule_gap / unlawful |  | 맞음 | s26,s27 | At payment(전제만, 법원이 배척한 조문) | Timing.payment 증명됨(법원과 같은 날, premise 없음) | 전제만으로 Timing.payment 1996.5.9.가 섬. 법원과 날은 같음. 법원이 소득세법 규정을 그대로 적용할 수 없다고 해 증명으로 세지 않은 것은 타당 |

## nts55: 미증명 29건(부분 증명 14), 본 것 29, 못 본 것 0

| 쟁점 | 분류 / 법원 결론 | 부분 | 이유 판정 | 근거 문장 | 증명 가능 | 반대 결론 시험 | 메모 |
|---|---|---|---|---|---|---|---|
| 2001두3525-1 | no_facts / unlawful | 예 | 맞음 | s11 | 아니오 | 반례: Lawful(¬SuitTimely 모형). ExhaustOk는 전제에서 섬(Optional, 판결과 어긋나지 않음) | 심판청구를 하지 않았다는 구절 없음. 사람이 문맥으로 받으면 HsaLate가 섬 |
| 2005두3585-1 | rule_gap / unlawful | 예 | 맞음 | s11,s12 | 아니오 | 반례: Lawful, SuitTimely, ExhaustOk | 재조사 결정서 송달일 기산의 옛 법리. 규칙은 2007두12514만 |
| 2006두16403-1 | rule_gap / unlawful | 예 | 맞음 | s10,s11 | 아니오 | 반례: Lawful, SuitTimely, ExhaustOk | 같은 사정 |
| 2007두25817-1 | no_facts / unlawful | 예 | 맞음 | s13 | 아니오 | 반례: Lawful, SuitTimely, ExhaustOk | 청구를 하지 않았다는 구절은 결론 구절뿐 |
| 2011두25005-1 | vocab_gap / lawful | 예 | 맞음 | s20,s26,s28 | 아니오 | 반례: Unlawful | 다투는 처분에 대한 심사청구 사실 없음 |
| 2023두39939-2 | no_facts / lawful | 예 | 맞음 | s11,s18 | 아니오 | 반례: Unlawful | 심판청구일 없음 |
| 79누51-1 | rule_gap / lawful |  | 맞음 | s11,s20 | 아니오 | 반례: Unlawful | 보정 불응 각하의 법리 없음 |
| 82누315-2 | no_facts / lawful | 예 | 맞음 | s9 | 아니오 | 반례: Unlawful | 심판청구일·보정기간 없음 |
| 82누399-1 | no_facts / lawful |  | 맞음 | s9 | 아니오 | 반례: Unlawful | 심사청구일 없음 |
| 84누175-1 | no_facts / unlawful |  | 맞음 | s8,s9 | 아니오 | 시험 안 함(전제 없음) | 날짜 없음 |
| 85누147-1 | no_facts / lawful |  | 보완 | s16,s19,s20 | 조건부(priorMerits를 s16 '적법한 전심절차를 거쳐'에서) | **알려진 반대 결론** Unlawful 증명됨(f2·f3) | 96누17998 대장은 같은 꼴의 표현을 priorMerits로 받음. 받아도 Unlawful이 함께 증명되는 상태 |
| 85누848-1 | no_facts / unlawful | 예 | 맞음 | s13,s14 | 아니오 | 반례: Lawful(¬SuitTimely 모형) | 파기환송 사유가 보정요구 미심리 |
| 86누490-1 | no_facts / unlawful |  | 맞음 | s10 | 아니오 | 반례: Lawful, SuitTimely, ExhaustOk | 날짜 없음 |
| 86누805-1 | court_undetermined / undetermined | 예 | 맞음 | s13,s14 | 아니오 | 반례: Unlawful, Lawful(¬SuitTimely 모형) | 보정기간 미심리 |
| 88누3758-1 | rule_gap / lawful |  | 맞음 | s15 | 아니오 | 반례: Unlawful | 각하를 기각으로 보는 법리·어휘 없음 |
| 89누923-1 | no_facts / lawful |  | 보완 | s10,s17,s22 | 조건부(priorMerits·harsh 판단 필요) | **알려진 반대 결론** Unlawful 증명됨 | '거쳤' 표현을 본안 결정으로 받을지. 알려진 Unlawful도 함께 섬 |
| 90누10216-1 | vocab_gap / lawful |  | 맞음 | s8,s24,s26 | 아니오 | 반례: Unlawful | 처분 전 청구의 해석 법리 없음 |
| 90누5108-1 | court_undetermined / undetermined |  | 맞음 | s7,s9 | 아니오 | 반례: Unlawful, Lawful, SuitTimely, ExhaustOk | 파기환송 |
| 90누6712-1 | court_undetermined / undetermined | 예 | 맞음 | s8,s9 | 아니오 | 반례: Unlawful, Lawful, SuitTimely, ExhaustOk | 파기환송 |
| 91누10695-1 | vocab_gap / lawful |  | 맞음 | s10,s12,s15 | 아니오 | 반례: Unlawful | 청구 취지 해석 어휘 없음 |
| 95누14220-1 | court_undetermined / undetermined |  | 맞음 | s8,s9 | 아니오 | 반례: Unlawful, Lawful, SuitTimely, ExhaustOk | 파기환송 |
| 95누6328-1 | rule_gap / unlawful | 예 | 맞음 | s10,s17 | 아니오 | 반례: Lawful, SuitTimely, ExhaustOk | 경정기준 제시 결정의 기산 법리 |
| 96누17998-1 | rule_gap / lawful |  | **틀림** | s6,s7,s8 | 조건부(supersedes 또는 opportunity·harsh를 받으면 ExhaustOk) | 반례: Unlawful | '법리가 규칙에 없다'는 틀림: Excused.superseding이 그 법리. 빠진 것은 정기과세처분이 supersedes(증액경정·변경)인지. rule_gap 아님 |
| 96누7045-1 | court_undetermined / undetermined |  | 맞음 | s9,s11,s12 | 아니오 | 반례: Unlawful, ExhaustOk | 통지일 미확정 파기환송 |
| 97누16329-1 | rule_gap / lawful |  | 맞음 | s8,s9,s14 | 아니오 | 반례: Unlawful | 소송 대상 처분 법리 |
| 98두3211-1 | rule_gap / unlawful | 예 | 맞음 | s8,s12 | 아니오 | 반례: Lawful, SuitTimely, ExhaustOk | 옛 재조사 법리 |
| 99두1557-3 | no_facts / lawful | 예 | **재검토** | s17,s19 | 예(priorMerits를 s19에서 받으면 ExhaustOk, 부분 증명 있음) | **알려진 반대 결론** Unlawful 증명됨(f1·f5·f6) | s19는 '국세청장과 국세심판소로 하여금 … 판단할 기회'까지 말함. 96누17998은 '적법한 전심절차를 거쳐'를 priorMerits로 받아 기준이 다름 |
| 99두8039-1 | no_facts / unlawful |  | 맞음 | s9,s12 | 아니오 | 반례: Lawful, SuitTimely, ExhaustOk | 원고 2의 청구·날짜 없음 |
| 99두9346-2 | no_facts / unlawful | 예 | 맞음 | s14,s15,s20 | 아니오 | 반례: Lawful, SuitTimely, ExhaustOk | reinvest=false를 말하는 구절 없음 |

## inh13: 미증명 28건(부분 증명 12), 본 것 28, 못 본 것 0

| 쟁점 | 분류 / 법원 결론 | 부분 | 이유 판정 | 근거 문장 | 증명 가능 | 반대 결론 시험 | 메모 |
|---|---|---|---|---|---|---|---|
| 2005두13148-3 | rule_gap / lawful |  | 맞음 | s37,s38 | ResidentDeduction만(결론 아님) | 반례: ¬ Deductible | 공제는 인정하면서 처분은 적법. owed 판단(s37)으로 ResidentDeduction은 서지만 '적법'을 말할 목표가 없음 |
| 2005두5604-1 | no_facts / lawful |  | 맞음 | s20 | 아니오 | 반례: ¬ GiftAdded | 증여시기·상속개시일·상속인 여부 없음 |
| 2005두5604-2 | no_facts / lawful |  | 맞음 | s24,s25 | 아니오 | 반례: ¬ Presumed | 금액·시기·판 없음 |
| 2006두9207-1 | vocab_gap / unlawful | 예 | 맞음 | s7,s10,s11 | 아니오 | 반례: ¬ ExcessIgnoredWrongly | 판결문이 조문 내용으로만 판을 드러내고 World에 옮길 값이 없음 |
| 2008두4275-1 | no_facts / lawful | 예 | 보완 | s9,a12,a35,a39 | 조건부(inBusinessBooks=false면 ¬Deductible) | 반례: Deductible | Rules 머리말은 Bool false를 '법원이 인정하지 않았다'로 정의함. 그 관례를 받으면 전제만으로 섬. 문장을 요구할지는 사람 |
| 2011두10959-1 | court_undetermined / undetermined |  | 맞음 | s10,s11 | 아니오 | 반례: GiftAdded,¬ GiftAdded | 파기환송 |
| 77누304-1 | no_facts / lawful | 예 | 맞음 | s11,s12,s27 | 아니오 | 반례: ¬ GiftAdded | 판(법률 제2319호까지)은 원문 s12에 있으나 lawBefore(개정 전 표기)로 옮길 수 없음. 2006두9207과 같은 어휘 문제인데 분류는 no_facts |
| 83누710-3 | no_facts / lawful |  | 맞음 | s14,s15 | 아니오 | 시험 안 함(전제 없음) | 날짜·판·수증자 지위 없음. 조건부 추정 |
| 83누710-4 | court_undetermined / undetermined |  | 맞음 | s19,s20 | 아니오 | 시험 안 함(전제 없음) | 파기환송 |
| 85누760-3 | no_facts / unlawful | 예 | 맞음 | s13 | 아니오 | 반례: ¬ Deductible | 구상권 주체가 상속인들로 적혀 owed를 말하는 구절 없음 |
| 89누1490-1 | court_undetermined / undetermined |  | 맞음 | s17,s19 | 아니오 | 반례: ¬ Presumed,Presumed | 파기환송 |
| 89누510-1 | no_facts / lawful | 예 | 보완 | s9,s11 | 아니오 | 반례: ¬ Presumed | 합계 정확액은 없지만 s11에서 하한(∃ n, amt1y = some n ∧ 109041373 ≤ n)은 적을 수 있음. 다만 상속개시일·법률 번호가 없어 판이 정해지지 않으므로 결론은 그대로 |
| 89누5577-1 | no_facts / lawful |  | 맞음 | s13 | 아니오 | 반례: ¬ Presumed | 판·시기·합계 없음 |
| 89누6402-2 | no_facts / lawful |  | 맞음 | s9,s10 | 아니오 | 반례: ¬ Presumed | 판·시기 없음 |
| 92누4413-2 | no_facts / lawful | 예 | 맞음 | s8,s10 | 아니오 | 반례: ¬ Presumed | 금액·상속개시일 없음 |
| 94누15929-1 | court_undetermined / undetermined | 예 | 맞음 | s12,s14,s15 | 아니오 | 반례: ¬ Presumed,Presumed | 파기환송. 예입액을 말하는 구절 없음 |
| 94누9719-1 | no_facts / unlawful | 예 | 보완 | s7,s8 | 조건부(actTiming=.before 2를 s8에서 받으면 ¬Presumed) | 반례: Presumed | 상고 논지가 '2년 이내 수령분만은 산입'이라 계약일이 2년 밖임이 문맥상 분명. 받을지는 사람 |
| 95누13821-1 | no_facts / lawful |  | 맞음 | s10,s11 | 아니오 | 반례: Deductible | 다툰 채무가 특정되지 않음 |
| 95누13821-2 | no_facts / lawful | 예 | 맞음 | s13,s15 | 아니오 | 반례: ¬ Presumed | 시기·합계 없음 |
| 95누15285-1 | court_undetermined / undetermined | 예 | 맞음 | s8,s9 | 아니오 | 반례: ¬ Presumed,Presumed | 파기환송 |
| 97누20335-2 | court_undetermined / undetermined |  | 맞음 | s13,s14 | 아니오 | 반례: ¬ Presumed,Presumed | 파기환송 |
| 97누20335-3 | court_undetermined / undetermined |  | 맞음 | s17,s18 | 아니오 | 반례: ¬ Presumed,Presumed | 파기환송 |
| 97누3651-1 | no_facts / lawful |  | 맞음 | s8,s9 | 아니오 | 반례: ¬ Presumed | 금액·상속개시일 없음 |
| 97누3651-2 | court_undetermined / undetermined |  | 맞음 | s13,s14 | 아니오 | 반례: Deductible,¬ Deductible | 판단유탈 파기 |
| 97누5480-1 | no_facts / lawful | 예 | 맞음 | s8 | 아니오 | 반례: ¬ Presumed | 처분금액·용도 판단 없음 |
| 97누5480-2 | rule_gap / unlawful | 예 | 보완 | s12,s13 | Presumed·순인출액까지(산입액은 결론 전제) | 법원과 반대 목표 없음. Presumed는 전제에서 섬(법원과 어긋나지 않음) | '규칙이 일부 금액을 말하지 못한다'는 목표 목록 얘기임. 규칙에는 PresumedAmount가 있으나 unexplained 1,077,642,405를 받으면 결론 금액을 전제로 받음 |
| 97누669-2 | no_facts / unlawful |  | 맞음 | s13,s14 | 아니오 | 반례: ¬ Deductible | 지출·범위를 이 사건에 대해 말하는 구절 없음 |
| 99두1540-1 | court_undetermined / undetermined |  | 맞음 | s9,s10 | 아니오 | 반례: ¬ Presumed,Presumed | 파기환송 |

## 부록 A: step.lean

```lean
import VerifiedJudgeKr.Gift.EstateBase.Cases.C2008Du4275
import VerifiedJudgeKr.Gift.EstateBase.Cases.C94Nu9719
import VerifiedJudgeKr.Gift.EstateBase.Cases.C97Nu5480
import VerifiedJudgeKr.Gift.EstateBase.Cases.C2006Du9207
import VerifiedJudgeKr.NTS.Appeal.Cases.C96Nu17998
open VJK.Gift.EstateBase

-- 조건부 증명 후보
example (w : World) (h : Cases.C2008Du4275.I1.Findings w) (hb : w.inBusinessBooks = false) : ¬ Deductible w := by
  rintro (⟨hr, _⟩ | ⟨_, _, h'⟩)
  · rw [h.f3] at hr; cases hr
  · simp only [h.f4] at h'
    rcases h' with ⟨s, hs, ok⟩ | hbb
    · rw [h.f5] at hs; cases hs; exact ok
    · rw [hb] at hbb; cases hbb
example (w : World) (h : Cases.C94Nu9719.I1.Findings w) (ht : w.actTiming = .before 2) : ¬ Presumed w := by
  have h1 := h.f1; have h2 := h.f2
  simp [Presumed, ThresholdMet, Old0, Old1, Act97, Act2000, verIn, ActWithin, InYears, h1, h2, ht]
  all_goals (first | decide | omega)
example (w : World) (h : Cases.C97Nu5480.I2.Findings w) (a : Cases.C97Nu5480.I2.Assessments w) : Presumed w := by
  refine ⟨?_, a.a1⟩
  refine Or.inr (Or.inl ⟨?_, ?_, 1077642405, ?_, by decide⟩)
  · simp [Old1, verIn, h.f1]
  · simp [ActWithin, InYears, h.f3]
  · simp [Net2, Net, h.f2, h.f4, h.f5]

-- 4번: 값 미정(none)에서 부정이 증명되는 꼴
example (w : World) (h1 : w.lawBefore = none) (h2 : w.death = none) :
    ¬ Presumed w ∧ ¬ GiftInPeriod w ∧ ¬ ExcessIgnoredWrongly w := by
  refine ⟨?_, ?_, ?_⟩
  · simp [Presumed, ThresholdMet, Old0, Old1, Act97, Act2000, verIn, h1, h2]
  · simp [GiftInPeriod, GiftOld0, Gift53, Gift105, verIn, h1, h2]
  · simp [ExcessIgnoredWrongly, FloorOff, verIn, h1, h2]
example (w : World) (h : w.donee = none) : ¬ GiftInPeriod w := by simp [GiftInPeriod, h]
example (w : World) (h : w.resident = none) : ¬ Deductible w := by simp [Deductible, h]
example (w : World) (h1 : w.source = .withdrawal) (h2 : w.redeposit1y = none) (h3 : w.redeposit2y = none) :
    ¬ ThresholdMet w := by simp [ThresholdMet, Net1, Net2, Net, h1, h2, h3]
example (w : World) (h1 : w.amt1y = none) (h2 : w.amt2y = none) : ¬ ThresholdMet w := by
  simp [ThresholdMet, Net1, Net2, Net, h1, h2]
  all_goals (cases w.source <;> simp)

-- 96누17998: supersedes를 받으면 섬
example (w : VJK.NTS.Appeal.World) (h : VJK.NTS.Appeal.Cases.C96Nu17998.I1.Findings w)
    (a : VJK.NTS.Appeal.Cases.C96Nu17998.I1.Assessments w) (hs : w.supersedes = true) : VJK.NTS.Appeal.ExhaustOk w :=
  VJK.NTS.Appeal.exhaustOk_of_excused w (.superseding hs h.f3 a.a1)
```

## 부록 B: claims.lean

```lean
import VerifiedJudgeKr.NTS.Appeal.Cases.C85Nu147
import VerifiedJudgeKr.NTS.Appeal.Cases.C89Nu923
import VerifiedJudgeKr.NTS.Appeal.Cases.C99Du1557
import VerifiedJudgeKr.Gift.NomineeTrust.Cases.C86Nu486
import VerifiedJudgeKr.Gift.NomineeTrust.Cases.C88Nu3925
import VerifiedJudgeKr.Gift.NomineeTrust.Cases.C90Nu1441
import VerifiedJudgeKr.Gift.NomineeTrust.Cases.C90Nu3942
import VerifiedJudgeKr.Gift.NomineeTrust.Cases.C2016Du51689
import VerifiedJudgeKr.Gift.NomineeTrust.Cases.C2003Du4300
import VerifiedJudgeKr.Gift.NomineeTrust.Cases.C2005Du10200
import VerifiedJudgeKr.PIT.TransferDate.Cases.C2001Du11144
import VerifiedJudgeKr.PIT.TransferDate.Cases.C2001Du2133
import VerifiedJudgeKr.PIT.TransferDate.Cases.C83Nu78
import VerifiedJudgeKr.PIT.TransferDate.Cases.C99Du1731
import VerifiedJudgeKr.PIT.TransferDate.Cases.C2000Du6282
import VerifiedJudgeKr.PIT.TransferDate.Cases.C2010Du12033
import VerifiedJudgeKr.PIT.TransferDate.Cases.C99Du4310

section NTS
open VJK.NTS.Appeal
-- 알려진 반대 결론(미증명 목록에 남은 3건)
example (w : World) (h : Cases.C85Nu147.I1.Findings w) : Unlawful w :=
  Or.inl (notExhausted_of_none w h.f1 h.f2 h.f3)
example (w : World) (h : Cases.C89Nu923.I1.Findings w) : Unlawful w :=
  Or.inl (notExhausted_of_none w h.f1 h.f2 h.f3)
example (w : World) (h : Cases.C99Du1557.I3.Findings w) : Unlawful w :=
  Or.inl (notExhausted_of_none w h.f1 h.f5 h.f6)
-- 85누147: priorMerits·supersedes를 받으면
example (w : World) (a : Cases.C85Nu147.I1.Assessments w) (hp : w.priorMerits = true) (hs : w.supersedes = true) :
    ExhaustOk w := exhaustOk_of_excused w (.superseding hs hp a.a1)
-- 89누923: priorMerits·opportunity·harsh를 받으면
example (w : World) (hp : w.priorMerits = true) (ho : w.opportunity) (hh : w.harsh) : ExhaustOk w :=
  exhaustOk_of_excused w (.general hp ho hh)
-- 값 미정
example (w : World) (h1 : w.suitFiled = none) (h2 : w.suitAmended = none) : ¬SuitTimely w ∧ ¬SuitLate w := by
  have hL : ∀ f, ¬SuitDateL w f := fun f h => by cases h <;> simp_all
  have hU : ∀ f, ¬SuitDateU w f := fun f h => by cases h <;> simp_all
  constructor
  · rintro (⟨_, b, f, hd, _⟩ | ⟨_, f, hd, _⟩) <;> exact hL f hd
  · rintro (⟨_, b, f, hd, _⟩ | ⟨_, f, hd, _⟩) <;> exact hU f hd
example (w : World) (h : ∀ s, (w.claim s).filed = none) (s : Stage) : ¬ClaimLate w s ∧ ¬ClaimTimely w s := by
  constructor
  · rintro ⟨b, f, hf, _⟩; simp [h s] at hf
  · intro hc; cases hc <;> simp_all
end NTS

section Gift
open VJK.Gift.NomineeTrust
-- 알려진 반대 결론
example (w : World) (h : Cases.C86Nu486.I1.Findings w) : ¬ Deemed w := by
  simp [Deemed, NameLent, Neglect, OldTrust, Target, Recorded, Has, Lacks, citeHas, h.f1, h.f2, h.f3, h.f4]
example (w : World) (h : Cases.C88Nu3925.I1.Findings w) (a : Cases.C88Nu3925.I1.Assessments w) : Deemed w :=
  Or.inl (Cases.C88Nu3925.I1.partial_holding w h a)
example (w : World) (h : Cases.C90Nu1441.I1.Findings w) (a : Cases.C90Nu1441.I1.Assessments w) : Deemed w :=
  Or.inl (Cases.C90Nu1441.I1.partial_holding w h a).1
-- 90누1441: Excepted는 전제에서 서지 않는다(반례)
example : ∃ w : World, Cases.C90Nu1441.I1.Findings w ∧ Cases.C90Nu1441.I1.Assessments w ∧ ¬ Excepted w := by
  refine ⟨{ Cases.C90Nu1441.I1.model with avoidance := True, giftTaxAvoidance := True },
    ⟨rfl, rfl, rfl, rfl, rfl⟩, ⟨trivial⟩, ?_⟩
  simp [Excepted, NoAvoidance, Has, Lacks, Cases.C90Nu1441.I1.model, World.base]
-- 목표를 추가하면 서는 것(대장의 부분 증명)
example := @Cases.C2003Du4300.I1.partial_holding
example := @Cases.C2005Du10200.I3.partial_holding
-- 값 미정
example (w : World) (h1 : w.lawBefore = none) (h2 : w.lawAs = none) (h3 : w.regDate = none) (h4 : w.record ≠ .stale) :
    ¬ Deemed w ∧ ¬ NoAvoidance w := by
  constructor
  · simp [Deemed, NameLent, Neglect, OldTrust, Has, Lacks, h1, h2, h3, h4]
  · simp [NoAvoidance, Has, h1, h2, h3]
example (w : World) (h : w.consent = none) : ¬ Unilateral w := by simp [Unilateral, h]
example (w : World) (h : w.registerExists = none) : ¬ StatementCounts w := by simp [StatementCounts, h]
-- 90누3942: 취득 시기 상한을 더하면
example (w : World) (h : Cases.C90Nu3942.I1.Findings w) (a : Cases.C90Nu3942.I1.Assessments w)
    (hu : ∀ d, w.regDate = some d → d ≤ 19880229) : Deemed w := by
  obtain ⟨d, hd, hge⟩ := h.f6
  have hl : d < 19910101 := Nat.lt_of_le_of_lt (hu d hd) (by decide)
  have hl7 : d < 19970101 := Nat.lt_of_le_of_lt (hu d hd) (by decide)
  have p := Cases.C90Nu3942.I1.partial_holding w h a
  refine Or.inl ⟨p.1, ?_, p.2.1, p.2.2⟩
  simp [Target, Lacks, h.f1, h.f3, hd, hl, hl7]
-- 2016두51689: 지금 전제로 Deemed(법원은 결론 미확정)
example (w : World) (h : Cases.C2016Du51689.I1.Findings w) (a : Cases.C2016Du51689.I1.Assessments w) : Deemed w :=
  (Cases.C2016Du51689.I1.partial_holding w h a).1
end Gift

section PIT
open VJK.PIT.TransferDate
example (w : World) (h : Cases.C2001Du11144.I1.Findings w) : Timing w .payment 19940830 := by
  refine Timing.payment _ ⟨?_, ?_, Or.inl (by decide)⟩ h.f10
  · simp [h.f1]
  · simp [decreeAllows, h.f2]
example (w : World) (h : Cases.C99Du4310.I4.Findings w) : Timing w .payment 19960509 := by
  refine Timing.payment _ ⟨?_, ?_, Or.inl (by decide)⟩ h.f5
  · simp [h.f1]
  · simp [decreeAllows, h.f2]
example (w : World) (h : Cases.C2001Du2133.I3.Findings w) (hp : w.paid = some 19890403)
    (hq : w.premise = some (.on 19890403)) : Lawful w :=
  Timing.lawful (Cases.C2001Du2133.I3.partial_holding w h _ hp (by decide)) hq rfl
-- 83누78: 약정 잔금일을 firstPartDue로 받으면
example (w : World) (h : Cases.C83Nu78.I1.Findings w) (hd : w.firstPartDue = some 19791231) : Unlawful w := by
  refine ⟨.firstPartDue, 19791231, .on 19790601, Timing.oldFirstPartDue _ (Or.inr (Or.inr (Or.inl ⟨h.f3, by decide⟩))) hd, h.f5, ?_⟩
  simp [Premise.Fits]
-- 2010두12033: memberHousing과 전제를 더하면
example (w : World) (h : Cases.C2010Du12033.I1.Findings w) (hm : w.memberHousing = true)
    (hp : w.premise = some (.on 20060127)) : Lawful w := by
  refine Timing.lawful (Timing.built _ ⟨?_, ?_, Or.inl (by decide)⟩ (Or.inr hm) h.f4) hp rfl
  · simp [h.f1]
  · simp [decreeAllows, h.f2]
-- 99두1731, 2000두6282: regBeforePay를 판단 전제로 받으면(등기 명의가 명의신탁이 아니라는 값도 필요)
example (w : World) (h : Cases.C99Du1731.I4.Findings w) (hn : w.regIsNominee = false) (hb : w.regBeforePay) :
    Timing w .registration 19890628 := by
  refine Timing.regBeforePay _ ⟨?_, Or.inl ?_⟩ ⟨h.f5, hn, Or.inl hb⟩
  · simp [decreeAllows, h.f2]
  · simp [h.f3]
example (w : World) (h : Cases.C2000Du6282.I1.Findings w) (hn : w.regIsNominee = false) (hb : w.regBeforePay) :
    Timing w .registration 19970107 := by
  refine Timing.regBeforePay _ ⟨?_, Or.inr (by decide)⟩ ⟨h.f5, hn, Or.inl hb⟩
  simp [decreeAllows, h.f1]
-- 값 미정
example (w : World) (h : w.premise = none) : ¬ Lawful w ∧ ¬ Unlawful w := by
  constructor <;> rintro ⟨_, _, _, _, hp, _⟩ <;> simp [h] at hp
example (w : World) (d : VJK.Date) (h1 : w.acquisition = true) (h2 : w.transferDate = none) (hd : d < 19830101)
    (h3 : w.lawBefore = none) (h4 : w.decreeBefore = none) : ¬ NewAct w d ∧ ¬ OldAct w d := by
  have : ¬ (19830101 : Nat) ≤ d := Nat.not_le.mpr hd
  constructor
  · simp [NewAct, Has, keyOnOrAfter, h1, h2, h3, VJK.Date, this]
    all_goals (intros; unfold VJK.Date at *; omega)
  · simp [OldAct, Lacks, keyBefore, decreeLacks, h1, h2, h3, h4]
example (w : World) (d : VJK.Date) (h : w.nInst = none) : ¬ Installment w d := by
  simp [Installment, InstCount, h]
end PIT
```
