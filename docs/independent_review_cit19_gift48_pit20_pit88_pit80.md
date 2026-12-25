# 독립 검토: cit19, gift48, pit20, pit88, pit80 (ct_5f721aaf, 2026-12-25)

비교 기준은 `e79c61a5`, 검토한 변경은 `git diff 8fccb986 e79c61a5`와 그 다섯 영역의 증명 전부다.

## 결과

- 증명 144개(cit19 30, gift48 8, pit20 21, pit88 59, pit80 26). 수는 전후가 같고 내린 증명은 없다.
- 규칙 수정 1건: pit80 `ProcedureSkipped`에 94누15202의 생략 예외를 넣었다. 증명 6개가 평가 전제 하나를 더 받는다.
- 대장 메모 수정 1건: gift48 90누1062-2의 평가 근거가 "원심 판단"으로 적혀 있었으나 s12 뒷부분은 이 법원의 판단이다.
- 앞 작업자가 8fccb986 뒤에 넣은 조건은 아래 "앞 변경 대조"와 같이 유지했다.
- 법원과 반대 결론이 증명되는 것을 확인한 것은 pit80 `ProcedureSkipped` 한 건이다(94누15202의 사실로 만든 세계, 수정 전). 원문을 읽어 찾았고, 대장 모델로 돌린 자동 시험에서는 나오지 않는다.

## pit80 수정

- 문제 신호: 94누15202의 사실(추계, 서류 제출, 증빙 허위, 흠 미지적)을 가진 세계에서 수정 전 `ProcedureSkipped`(절차를 빠뜨려 위법)가 증명됐다. 법원은 생략이 위법하지 않다고 했다. 수정 뒤에는 `¬ ProcedureSkipped`가 증명된다.
- 근거: 94누15202 원문(대법원 1996. 7. 30.). 흠을 지적하고 새 자료를 받아도 결정할 수 없음이 명백하면 절차를 생략해도 된다. 이 판결은 부가가치세 사건이고, 같은 추계 법리를 소득세 규칙에 옮긴 것이다.
- 모양: `futilityNotShown`(명백하다는 사정이 인정되지 않음). 추계의 필요는 과세관청이 증명하므로 "명백하지 않다"는 사실을 만들지 않았다. 설계는 `docs/pit80/rules_notes.md`.
- 여섯 판결 가운데 84누788 s8만 적극 판단("쉽게 산출할 수 있다")이다. 나머지는 "인정할 자료가 없다"를 읽은 것이고, 어느 구절도 예외를 이름으로 말하지 않는다.

## 앞 변경 대조

| 변경 | 판정 | 대조 |
|---|---|---|
| cit19 `¬revenueBusinessCost` (83누4-2) | 유지, 사람 확인 | s17. 요건 하나가 사실상 결론 |
| cit19 `¬unrelatedGuarantee` (87누737-1) | 맞음 | s13. 상호보증 사실이 앞에 있음 |
| cit19 `fixedThisYear` (2006두1098-3, 88누3123-2) | 맞음 | 원심 확정·수긍 문장 |
| cit19 `¬accountingAllows` (2008두2330-1, 2003두6870-1) | 유지(2003두6870-1은 애매) | 구 법인세법 제17조③(1995. 12. 29. 법률 제5109호 판): 기업회계기준·관행을 "계속적으로" 적용한 경우의 귀속사업연도·취득·평가에 관한 규정. 규칙의 `¬accountingAllows`는 계속성을 묻지 않아 예외가 조문보다 넓고, 그만큼 손금불산입 증명은 더 어렵다. 두 판결의 쟁점(평가, 귀속연도)은 조문 대상에 든다 |
| gift48 `¬delayForLegalReason` (90누1062-2) | 유지, 애매 | 구 상속세법(1996. 12. 30. 전)은 법령 저장소에 없다(`kr/상속세및증여세법`의 가장 이른 판이 1996. 12. 30.) — 확인 못 함 |
| pit20 `shamNotProven` (99두11936-1) | 맞음 | s14, s15. 조건이 법보다 좁다(가장행위 다툼이 없는 약정이자 사건은 이 갈래를 못 쓴다. 지금 그런 사건은 없다) |
| pit88 `disputedRescission`, `¬shamRescission` (2014두44076-1) | 맞음 | s10, s11. 민법 제108조(통정허위표시는 무효)와 맞음. `agreedRescission` 갈래는 가장행위를 묻지 않는다(다툼이 있으면 `disputedRescission`으로 적는 설계) |

## 사람이 정할 것 (상태를 바꾸지 않음)

- cit19 83누4-2: 목표가 `¬revenueBusinessCost`(s17 "광고선전비 내지 영업비용에 해당하지 않는다") 하나에 달려 있다.
- cit19 2005두9552-1: 손금에 넣는 시기의 요건이 규칙 식이 아니라 주석에만 있다.
- pit80 84누788-1, 86누721-1: 흠 미지적(`noDefectPointedOut`)을 "주장·입증이 없다"(84누788 s8), "흔적도 찾아볼 수 없다"(86누721 s14)에서 받는다. 84누49의 증명책임을 전제로 한 것인지 정해야 한다.
- pit88 83누119-1, 83누48-1: "1979년 전"을 사실 문장이 아니라 적용 영에 관한 s12에서 받는다. 참고: 82누450 s9의 거래(대금 2억 9,000만 원, 지급 67,873,876원, 한양주택에 양도)와 금액·상대방이 같고 그 날짜는 1977. 8. 12.이다. 다른 판결의 사실이라 전제로 쓰지 않았다.
- pit88 78누193-1: 담보 해제를 양도에서 빼는 규칙이 뒤 판결의 법리에 기댄다.
- gift48 2012두22706-1(미증명): 법원의 공익신탁 배척 근거는 "허가를 받았다고 볼 자료가 없다"(s12, 원심)와 "위임만 한 관계는 공익신탁이 아니다"(s15)다. 앞의 것은 반대 사실로 바꿀 수 없고 뒤의 것은 규칙에 없다. s15를 규칙에 넣을지 정해야 한다.
- gift48 `OldDecedentRoute`: `performed ∨ delayForLegalReason` 때문에 "이행 없음 + 정당한 지연"이면 불산입이 긍정된다. 그렇게 판단한 판결은 이 영역에 없고 조문은 확인 못 했다. 지금 이 갈래로 긍정하는 증명은 없다.

## 다른 다툰 항변 점검 (C)

다섯 영역의 증명된 쟁점을 대장 문장(meta·procedure 분류는 뺌)으로 읽었다. pit80의 예외 말고는, 목표가 말하는 갈래에서 빠진 항변이나 예외 때문에 증명이 뒤집히는 것을 찾지 못했다. 목표 밖의 다툼(가산세, 신의칙·비과세관행, 세액 계산, 처분 사유 변경 등)은 증명이 말하지 않는다.

pit80 하급심:
- 전문을 읽음: 84누216의 82구399, 2006두9535의 2005누15955, 2006두11576의 2005누7633, 2007두3107의 2006누9414와 1심 2005구합32972, 2024두42963의 2023누56752.
- 일부만 읽음: 2006두11576의 1심 2003구합4486(앞 5,200자), 2024두42963의 1심 2021구합53423(당사자 주장과 판단 일부).
- 그 밖의 pit80 사건과 다른 네 영역의 하급심은 읽지 않았다.

## 반대 결론 시험 (D)

- 방법: 증명된 쟁점마다 그 대장의 모델(전제만 참, 나머지는 기본값)에서 영역의 목표 술어 각각의 부정을 `simp`(cit19 `Deductible`류는 `cases`)로 증명해 본다. 부정이 증명되면 그 술어는 전제에서 나올 수 없다.
- 시험 수: cit19 30×7=210, gift48 8×12=96, pit20 21×18=378, pit88 59×6=354, pit80 26×15=390, 합 1,428.
- 부정되지 않고 남은 것은 목표 자신이거나 같은 방향의 술어(pit88 `TransferMet`·`Undone`처럼 결론의 이유가 되는 것 포함)였다. gift48 2007두26711의 `IncomeShortfall`은 `simp`가 부정하지 못한 것이고, 그 부정은 대장의 목표 정리가 증명한다.
- 이 시험이 보지 않은 것: 전제에 사실을 더한 세계, 술어의 모든 조합.
- 규칙을 읽어 본 갈래 겹침(지금 대장 전제로는 일어나지 않음):
  - cit19 `Deductible`의 대손 갈래들은 `claimExisted = some false`를 배제하지 않아, 가상의 세계에서는 `noClaim`과 함께 설 수 있다. `wages`는 `paid`를 요구하지 않는다. `guaranteeLoss`와 `recourseLeft`는 뜻으로만 배타적이다.
  - pit88 `TransferPre2011`에는 날짜 제한이 없다. 무효·허가 잠탈 세계에서 `Transfer`와 `¬ TransferPre2011`이 함께 선다. 시기에 맞는 목표를 고르는 것은 대장 작성자에게 맡겨져 있다.
- pit80 규칙 수정 뒤 시험을 다시 돌려 위 결과를 얻었다.

## 확인 못 함

- 구 상속세법(1996. 12. 30. 전) 조문: 법령 저장소에 없음.
- 긴급명령, 구 조세감면규제법 등 앞 작업에서 저장소에 없다고 한 법령은 다시 찾지 않았다.
- 법령 대조는 위에 적은 조문만 했다. 144개 증명이 기대는 모든 조문을 시점별로 다시 대조하지 않았다.
- **pit88 98두13492-1** (`¬ Transfer w`): 이 검토 뒤 미증명 재검토(`unproved_review_pit88_pit20_pit80_cit19.md`)에서 새로 증명했다. 증명한 에이전트 본인이 원문과 대조했을 뿐이고 독립 검토는 하지 않았다. 아래 pit88 표(59개)에는 없다.

## 증명별 판정

"맞음"은 적힌 문장을 그 법원의 사실·판단 또는 수긍한 원심으로 읽었고, 목표 갈래에서 빠진 다툼을 찾지 못했다는 뜻이다. 문장 번호는 대장의 `sentences` id다.

### cit19 (30개)

| 쟁점 | 목표 | 판정 | 사실 문장 | 평가 문장 | 결론 문장 | 비고 |
|---|---|---|---|---|---|---|
| 2002두2673-1 | `NotDeductible w` | 맞음 | s9 | s9 | s10 |  |
| 2002두2673-3 | `NotDeductible w` | 맞음 | s20 | 없음 | s21 |  |
| 2003두6870-1 | `NotDeductible w` | 애매 | s8 | s13 | s9 | ¬accountingAllows의 근거 s13 구절이 결론 문장에 가깝다. 사실 s8은 문제없음 |
| 2004두14168-1 | `NotDeductible w` | 맞음 | s9 | 없음 | s12 |  |
| 2005두4731-4 | `NotDeductible w` | 맞음 | s14 | 없음 | s15 |  |
| 2005두8924-1 | `OutsideRevenueBase w` | 맞음 | s12 | 없음 | s12 |  |
| 2005두8924-3 | `InRevenueBase w` | 맞음 | s20 | 없음 | s20 |  |
| 2005두9552-1 | `Deductible w` | 애매(사람) | s10 | 없음 | s10 | 손금 시기 요건이 규칙 주석에만 있음. 상태 유지 |
| 2005두9552-3 | `OtherCorpShare w` | 맞음 | s18 | 없음 | s20 |  |
| 2006두1098-3 | `Deductible w` | 맞음 | s35 s36 | s36 | s36 | s36 원심 확정, s37 수긍 |
| 2007두10389-5 | `Deductible w` | 맞음 | s19 | 없음 | s19 |  |
| 2007두4049-1 | `Deductible w` | 맞음 | s11 | 없음 | s14 |  |
| 2008두2330-1 | `NotDeductible w` | 맞음 | s9 | s18 | s16 | s18 원심 판단, s19 수긍. 구 법인세법 제17조③ 대조 |
| 2010두14329-1 | `NotDeductible w` | 맞음 | s12 | 없음 | s13 |  |
| 2010두17847-1 | `Deductible w` | 맞음 | s10 s13 | 없음 | s13 |  |
| 2012두7608-1 | `NotDeductible w` | 맞음 | s15 | 없음 | s27 |  |
| 2022두42020-1 | `NotDeductible w` | 맞음 | s18 s21 s23 | 없음 | s27 |  |
| 2025두36013-1 | `NotDeductible w` | 맞음 | s20 | 없음 | s21 |  |
| 66누100-1 | `Deductible w` | 맞음 | s10 | 없음 | s16 |  |
| 76누114-2 | `NotDeductible w` | 맞음 | s10 | 없음 | s30 |  |
| 83누4-2 | `NotDeductible w` | 애매(사람) | s17 | s17 | s17 | ¬revenueBusinessCost 하나가 사실상 결론(s17). 상태 유지 |
| 84누27-2 | `Deductible w` | 맞음 | s33 | 없음 | s33 |  |
| 85누821-2 | `NotOwnCorporateTax w` | 맞음 | s9 | 없음 | s14 |  |
| 85누937-1 | `Deductible w` | 맞음 | s8 s12 | 없음 | s12 |  |
| 86누121-2 | `NotDeductible w` | 맞음 | s37 s40 | 없음 | s40 |  |
| 86누292-1 | `Deductible w` | 맞음 | s8 | 없음 | s10 |  |
| 86누499-2 | `NotDeductible w` | 맞음 | s7 | 없음 | s15 |  |
| 87누737-1 | `Deductible w` | 맞음 | s9 | s13 | s11 | s13이 무관 보증 주장을 배척 |
| 88누3123-2 | `Deductible w` | 맞음 | s11 | s11 | s12 | s11 원심, s12 수긍 |
| 98두9363-1 | `NotDeductible w` | 맞음 | s11 | 없음 | s11 |  |

### gift48 (8개)

| 쟁점 | 목표 | 판정 | 사실 문장 | 평가 문장 | 결론 문장 | 비고 |
|---|---|---|---|---|---|---|
| 2000두4156-1 | `OldDecedentRoute w` | 맞음 | s17 s19 s21 | 없음 | s22 | s21 생전 약정을 상속인이 이행 |
| 2007두26711-1 | `¬ IncomeShortfall w` | 맞음 | s13 | 없음 | s14 |  |
| 2011두12580-1 | `RevokedBreach w` | 맞음 | s13 s15 s16 | s17 | s19 |  |
| 2011두25807-1 | `KnownObstacleBreach w` | 맞음 | s13 s16 | s14 | s16 |  |
| 2019두56418-1 | `OverFivePercent w` | 맞음 | s12 | 없음 | s29 |  |
| 2021두54293-1 | `¬ SaleDutyApplies w` | 맞음 | s22 | 없음 | s46 |  |
| 83누578-2 | `NotInEstate w` | 맞음 | s19 | 없음 | s22 |  |
| 90누1062-2 | `¬ OldDecedentRoute w` | 애매 | s12 | s12 | s13 | 메모 고침. delayForLegalReason 갈래는 조문 확인 못 함 |

### pit20 (21개)

| 쟁점 | 목표 | 판정 | 사실 문장 | 평가 문장 | 결론 문장 | 비고 |
|---|---|---|---|---|---|---|
| 2000두5203-1 | `BusinessIncome w` | 맞음 | s8 | s8 | s9 |  |
| 2002두3942-1 | `¬ ContractDamages w` | 맞음 | s8 | s9 | s9 | ¬beyondPerformanceLoss 하나가 결론을 가름. 조문 요건이라 유지 |
| 2003두1059-4 | `DividendIncome w` | 맞음 | s10 s46 | 없음 | s51 |  |
| 2004두3984-1 | `ContractDamages w` | 맞음 | m1 s10 | 없음 | s14 |  |
| 2006두12692-1 | `¬ ContractDamages w` | 맞음 | s11 | s11 | s11 | ¬beyondPerformanceLoss 하나가 결론을 가름. 조문 요건이라 유지 |
| 2006두4967-1 | `¬ PaidForLabor w` | 맞음 | s14 | 없음 | s15 |  |
| 2006두9535-1 | `BusinessIncome w` | 맞음 | s10 | 없음 | s11 |  |
| 2008두21768-1 | `BusinessIncome w` | 맞음 | s10 | s10 | s11 |  |
| 2010두29192-1 | `BusinessIncome w` | 맞음 | s13 | s18 | s19 |  |
| 2010두29192-4 | `BusinessIncome w` | 맞음 | s15 | s18 | s54 |  |
| 2011두6493-1 | `CapitalGain w` | 맞음 | s14 | s14 | s15 |  |
| 2012두23853-1 | `CapitalGain w` | 맞음 | s14 | s14 | s15 |  |
| 2012두3446-1 | `¬ ContractDamages w` | 맞음 | s10 | s11 | s11 |  |
| 2017두36885-1 | `BusinessIncome w` | 맞음 | s12 | s13 s15 | s17 |  |
| 90누6682-1 | `BusinessIncome w` | 맞음 | s8 | s8 | s9 |  |
| 91누384-1 | `BusinessIncome w ∧ ¬ InterestIncome w` | 맞음 | s9 | 없음 | s48 | 비교 기준의 변경은 증명 분해뿐 |
| 94누14025-1 | `BusinessIncome w` | 맞음 | s11 | s12 | s13 |  |
| 94누4523-1 | `BusinessIncome w` | 맞음 | s10 | s10 | s10 |  |
| 98두16682-2 | `¬ RelatedPartyBenefit w` | 맞음 | s17 | 없음 | s17 |  |
| 99두11936-1 | `InterestIncome w ∧ ¬ ContractDamages w` | 맞음 | s10 s14 | 없음 | s10 | shamNotProven은 s14, s15 수긍 |
| 99두5368-1 | `GamblingGain w` | 맞음 | m1 s9 | 없음 | s9 |  |

### pit88 (59개)

| 쟁점 | 목표 | 판정 | 사실 문장 | 평가 문장 | 결론 문장 | 비고 |
|---|---|---|---|---|---|---|
| 2000두1508-1 | `TransferMet w` | 맞음 | s7 | 없음 | s7 |  |
| 2000두2952-1 | `¬ Transfer w` | 맞음 | s10 | 없음 | s16 | 사실 s10은 원심. s15·s16에서 원심 조치를 수긍 |
| 2000두5531-1 | `TransferMet w ∧ ¬ Undone w` | 맞음 | s6 | 없음 | s8 |  |
| 2002두6149-1 | `¬ Transfer w` | 맞음 | s7 | 없음 | s8 |  |
| 2010두13630-1 | `TransferMet w` | 맞음 | s9 | 없음 | s10 |  |
| 2010두15452-1 | `TransferMet w` | 맞음 | s15 | 없음 | s16 |  |
| 2012두10710-1 | `¬ Transfer w` | 맞음 | s8 s9 s12 | 없음 | s13 |  |
| 2014두44076-1 | `¬ Transfer w` | 맞음 | s9 s10 | s10 | s11 | s10, s11 수긍. 민법 제108조 대조 |
| 2016두45400-1 | `evidentNonPayment=false → TransferMet w` | 맞음 | s10 | 없음 | s11 |  |
| 78누193-1 | `¬ Transfer w` | 애매(사람) | s10 | 없음 | s10 | 담보 해제를 양도에서 빼는 규칙 출처가 뒤 판결 법리. 상태 유지 |
| 81누206-1 | `¬ Transfer w` | 맞음 | s8 | s23 | s27 |  |
| 82누450-1 | `¬ Transfer w` | 맞음 | s9 | s23 | s19 |  |
| 83누119-1 | `¬ Transfer w` | 애매(사람) | s16 | s12 s16 | s18 | "1979년 전"은 s12 적용 영 설명에서 옴. 상태 유지 |
| 83누120-1 | `¬ Transfer w` | 맞음 | s9 | 없음 | s9 |  |
| 83누243-1 | `¬ Transfer w` | 맞음 | s9 s10 | 없음 | s10 |  |
| 83누289-1 | `¬ Transfer w` | 맞음 | s9 | 없음 | s10 |  |
| 83누48-1 | `¬ Transfer w` | 애매(사람) | s15 | s12 s15 | s16 | "1979년 전"은 s12 적용 영 설명에서 옴. 상태 유지 |
| 83누575-1 | `¬ Transfer w` | 맞음 | s9 | 없음 | s14 |  |
| 83누717-1 | `¬ Transfer w` | 맞음 | s10 | 없음 | s13 |  |
| 84누117-1 | `¬ Transfer w` | 맞음 | s11 | 없음 | s12 |  |
| 84누153-1 | `TransferMet w` | 맞음 | s13 | 없음 | s15 |  |
| 84누392-1 | `TransferMet w` | 맞음 | s9 | 없음 | s10 |  |
| 84누533-1 | `¬ Transfer w` | 맞음 | s10 | s10 | s11 |  |
| 84누544-1 | `TransferMet w` | 맞음 | s8 | 없음 | s19 |  |
| 84누545-1 | `TransferMet w` | 맞음 | s8 | 없음 | s26 |  |
| 84누549-1 | `TransferMet w` | 맞음 | s7 | 없음 | s10 |  |
| 84누552-1 | `¬ Transfer w` | 맞음 | s10 | 없음 | s10 |  |
| 84누680-1 | `TransferMet w` | 맞음 | s9 | 없음 | s10 |  |
| 84누97-1 | `¬ Transfer w` | 맞음 | s8 | 없음 | s9 |  |
| 85누144-1 | `¬ Transfer w` | 맞음 | s10 | 없음 | s10 |  |
| 85누188-1 | `¬ Transfer w` | 맞음 | s8 | 없음 | s9 |  |
| 85누339-1 | `TransferMet w` | 맞음 | s18 | 없음 | s13 |  |
| 85누657-1 | `TransferMet w ∧ ¬ Undone w` | 맞음 | s7 | 없음 | s12 |  |
| 85누919-1 | `¬ Transfer w` | 맞음 | s10 | 없음 | s12 |  |
| 86누711-1 | `TransferMet w` | 맞음 | s15 | 없음 | s17 |  |
| 86누769-1 | `¬ Transfer w` | 맞음 | s9 | 없음 | s12 |  |
| 86누771-1 | `TransferMet w` | 맞음 | s11 | 없음 | s11 |  |
| 86누819-1 | `¬ Transfer w` | 맞음 | s11 | 없음 | s14 |  |
| 87누476-1 | `TransferMet w` | 맞음 | s12 | 없음 | s14 |  |
| 87누516-2 | `¬ Transfer w` | 맞음 | s10 | 없음 | s10 |  |
| 88누10183-1 | `TransferMet w` | 맞음 | s11 | 없음 | s11 |  |
| 88누3734-1 | `¬ Transfer w` | 맞음 | s12 | 없음 | s12 |  |
| 89누3175-1 | `TransferMet w` | 맞음 | s10 s12 | 없음 | s18 |  |
| 89누5270-1 | `¬ Transfer w` | 맞음 | s12 | 없음 | s12 |  |
| 90누3713-1 | `TransferMet w ∧ ¬ Undone w` | 맞음 | s8 | 없음 | s8 |  |
| 90누9872-1 | `¬ Transfer w` | 맞음 | s8 | 없음 | s8 |  |
| 92누11220-1 | `¬ Transfer w` | 맞음 | s9 | 없음 | s9 |  |
| 92누17884-1 | `¬ Transfer w` | 맞음 | s8 | 없음 | s8 |  |
| 92누7832-1 | `¬ Transfer w` | 맞음 | s8 | 없음 | s9 |  |
| 92누9944-1 | `¬ Transfer w` | 맞음 | s8 s10 | 없음 | s11 |  |
| 93누12848-1 | `TransferMet w` | 맞음 | s8 | 없음 | s8 |  |
| 95누5653-1 | `¬ Transfer w` | 맞음 | s9 | 없음 | s9 |  |
| 96누14401-1 | `w.excessSettled = false → ¬ Transfer w` | 맞음 | s8 | 없음 | s14 |  |
| 96누6387-1 | `TransferMet w ∧ ¬ TrustDefeats w` | 맞음 | s10 | 없음 | s10 |  |
| 96누8901-1 | `¬ TransferPre2011 w` | 맞음 | s13 | 없음 | s13 |  |
| 98두20018-1 | `evidentNonPayment=false → TransferMet w` | 맞음 | s12 | 없음 | s12 |  |
| 98두229-1 | `w.excessSettled = false → ¬ Transfer w` | 맞음 | s9 | 없음 | s9 |  |
| 98두5811-1 | `¬ TransferPre2011 w` | 맞음 | s9 | 없음 | s9 |  |
| 98두7084-1 | `¬ Transfer w` | 맞음 | s8 s9 | 없음 | s10 |  |

### pit80 (26개)

| 쟁점 | 목표 | 판정 | 사실 문장 | 평가 문장 | 결론 문장 | 비고 |
|---|---|---|---|---|---|---|
| 2001두4399-1 | `ActualAfterReview w` | 맞음 | s11 | 없음 | s12 |  |
| 2002두12786-1 | `AccountAuditNoEstimate w` | 맞음 | s12 s21 | 없음 | s12 |  |
| 2002두2673-3 | `NoExpenseEstimate w` | 맞음 | s14 s20 | 없음 | s21 |  |
| 2003두14116-2 | `NoBooks w` | 맞음 | s11 | 없음 | s12 |  |
| 2003두14284-2 | `AccountAudit w` | 맞음 | s9 | 없음 | s9 |  |
| 2005두14561-1 | `Mixed w` | 맞음 | s13 s14 | 없음 | s16 |  |
| 2006두11576-2 | `UnauthorizedAddition w` | 맞음 | s12 | 없음 | s18 |  |
| 2006두16137-3 | `NoExpenseEstimate w` | 맞음 | s27 s28 | 없음 | s28 |  |
| 2006두9535-2 | `NoExpenseEstimate w` | 맞음 | s13 | 없음 | s13 |  |
| 2007두3107-1 | `IncidentalCostOmitted w` | 맞음 | s11 | 없음 | s11 |  |
| 2024두42963-1 | `ResidentialMisclassified w` | 맞음 | s11 s14 | 없음 | s39 |  |
| 78누222-2 | `CorpFollowsVat w` | 맞음 | s15 | 없음 | s20 |  |
| 79누408-1 | `ProcedureSkipped w` | 고침 | s9 s10 | s10 | s10 | futilityNotShown 추가(s10) |
| 80누29-1 | `PeerWhenDocumented w` | 맞음 | s10 | 없음 | s18 |  |
| 83누71-1 | `PeerUnverified w` | 맞음 | s10 | 없음 | s10 |  |
| 84누216-3 | `ProcedureSkipped w` | 고침 | s15 | s15 | s16 | futilityNotShown 추가(s15). 하급심 82구399에도 흠 지적 주장 없음 |
| 84누49-1 | `ProcedureSkipped w` | 고침 | s8 | s8 | s8 | futilityNotShown 추가(s8) |
| 84누788-1 | `ProcedureSkipped w` | 고침, 애매(사람) | s8 s12 | s8 | s12 | futilityNotShown 추가(s8). 흠 미지적은 "주장·입증 없음"에서 옴 |
| 85누1004-2 | `NoExpenseEstimate w` | 맞음 | s9 | 없음 | s18 |  |
| 86누721-1 | `ProcedureSkipped w` | 고침, 애매(사람) | s12 s14 | s14 | s15 | futilityNotShown 추가(s14). 흠 미지적은 "흔적 없음"에서 옴 |
| 87누537-1 | `ProcedureSkipped w` | 고침 | s10 s11 s14 | s14 | s14 | futilityNotShown 추가(s14) |
| 90누4655-1 | `DocumentsSuffice w` | 맞음 | s8 | 없음 | s8 |  |
| 92누1353-2 | `Mixed w` | 맞음 | s17 | 없음 | s18 |  |
| 95누2777-1 | `NoBooks w` | 맞음 | s7 | 없음 | s9 |  |
| 96누14418-2 | `NoExpenseEstimate w` | 맞음 | s16 | 없음 | s17 |  |
| 99두1861-1 | `EstimateAfterReview w` | 맞음 | s10 | 없음 | s11 |  |
