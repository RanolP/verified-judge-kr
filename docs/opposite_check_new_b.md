# 반대 결론 시험 (영역 19개, ct_3ed74d06, 2026-12-25)

기준 커밋 f0cf5618. 규칙·대장·증명은 고치지 않았다.

## 방법과 한계

1. 쟁점마다 생성된 `Findings`·`Assessments`를 전제로, `rules.json`의 **반대 방향 목표**와 같은 방향 목표의 **부정**을 임시 Lean 탐색기(생성자·정의 펼치기·가정 적용을 되짚으며 시도, 찾은 증명은 `addDecl`로 커널 확인)에 넣었다. 탐색기는 저장소 밖 임시 파일이라 커밋하지 않았다. 적중은 술어·결론 방향별로 묶어 분류하고 의심되는 사건만 대장·판결 문장을 읽었다(전부 하나씩 읽지 않았다). 반대 증명으로 판정한 것은 아래에 손으로 쓴 Lean 코드로 다시 확인했다.
2. 합친 전제: 한 판결의 모든 쟁점 전제를 합쳐 다시 시도했다. 합친 것에서 `False`가 나오는 판결은 버렸다.
3. **못 찾은 것은 규칙이 맞다는 증거가 아니다.** 시도한 방법으로는 안 나왔다는 뜻뿐이다. 탐색기가 이미 있는 증명도 다 다시 찾지는 못한다(영역별 점검 수치).
4. "갈래"는 `Prop` 정의의 최상위 `∨` 항·`match` 갈래·귀납 생성자 가운데 `World` 필드를 직접 쓰는 것을 스크립트로 센 것이다. "시험한 갈래"는 그 필드를 모두 채운 전제가 있는 쟁점이 하나 이상 있는 갈래다. 근사치다.
5. 원인 갈래: (가) 규칙이 조문보다 넓다 (나) 조문의 예외가 규칙에 없다 (다) 대장 전제가 잘못 (라) 목표가 약해 양쪽 성립 (마) 반대가 아님.
6. 이전에 영역 전체로 반대 결론을 시험한 기록은 docs와 커밋 제목에서 찾지 못했다. `rules_notes.md`·`ledger_gaps.txt`의 관련 항목은 "이미 알려짐"으로 표시했다.

## 요약

사건 전제에서 **법원과 반대되는 결론이 재현된 쟁점은 11개**다(5개 쟁점은 이미 적힌 공백). 원인이 (다) 대장 전제 오류로 갈린 것은 없다. 나머지 14개 영역은 시도한 방법으로는 안 나왔다.

| # | 영역 | 규칙(행) | 쟁점 | 원인 | 그 술어에 기댄 증명 | 이미 알려짐 |
|---|---|---|---|---|---:|---|
| R2 | cit67 | `Chargeable`(234)·`ActualChargeable`(253) vs `EmployeeRetention`(190) | 2002두9254-1 | 나 | 5·5 | 반대 증명은 기록 없음 |
| R1 | cit93 | `Source` `.other => True`(273) | 2019두47100-2, 2019두50946-3 | 가 | 0 (`Source` 목표 4) | 일부 |
| R3 | cit67 | `Outflowed`(165) | 2010두7796-1, 82누239-1 | 나 | 2 | 일부 |
| R4 | gift38 | `Lawful`(304) | 2019두31921-1 | 가 (양의 `Lawful`은 목표가 아님) | 0 (`¬ Lawful` 28) | 반대 증명은 기록 없음 |
| R5 | cit28 | `RealtyBody` `.otherListed => False`(225) | 2007두18017-1, 97누4036-1, 98두2539-2, 99두3379-1 | 가 | 0 (`Realty` 목표 11) | 예 |
| R6 | pit39 | `Ref.personalDone`(148) vs `Ref.disputed`(162) | 96누2200-2 | 나 | 2 | 예 |

각 고칠 방향과 실행 코드는 영역 절에 있다. 문서 끝에 "서로 부딪치는 갈래"(합성 세계), 확인하지 못한 것, 사람이 정할 것이 있다.

### 원인이 (다)인 것 (대장 전제를 고치는 작업과 견줄 것)

반대 결론의 원인으로 가른 것은 없다. 참고로 cit93의 R1은 과세관청의 주장 구분을 담는 `asserted` 필드가 `Findings`에 들어가 생긴다. 대장 값 자체는 판결문의 주장과 맞아 (다)로 보지 않았다.

## pit17

| 규칙 갈래 | 시험한 갈래 | 전체 쟁점 | 시험한 쟁점 | 반대 방향 시도(명령) | 반대 증명 쟁점 |
|---:|---:|---:|---:|---:|---:|
| 21 | 15 | 25 | 23 | 102 | 0 |

- 탐색기 점검(이미 증명된 목표·부분 목표를 다시 찾는지): 14/16. 부정 목표 개선판(2차)은 돌리지 않았다.
- 1차에서 시간·재귀 한도 오류: 0건. 합친 전제: 명령 12개, 오류 0개, 모순이라 버린 판결 1개.
- 시험하지 못한 갈래(6): `Excess#1`, `Excess#2`, `Cancellation#2`, `DeemedDividend.exchange`, `Dividend`, `ParValued` — 이 갈래의 원자 필드를 모두 채우는 대장 전제를 가진 쟁점이 없다.
- 시험하지 못한 쟁점 2개: 대장에 전제(findings·assessments)가 없거나 법원 결론이 방향 없음이다.

**반대 증명: 시도한 방법으로는 안 나왔다.**

- 걸린 것 7건은 모두 `¬ CostUpheld w`다. 분할이 아닌 사건이라 다른 화제의 술어가 거짓일 뿐이다(마).
- 합친 전제: 92누4116은 쟁점별 `bonusSource`가 서로 달라 모순이라 버렸다.

## pit80

| 규칙 갈래 | 시험한 갈래 | 전체 쟁점 | 시험한 쟁점 | 반대 방향 시도(명령) | 반대 증명 쟁점 |
|---:|---:|---:|---:|---:|---:|
| 15 | 12 | 46 | 31 | 439 | 0 |

- 탐색기 점검(이미 증명된 목표·부분 목표를 다시 찾는지): 27/27. 부정 목표 개선판(2차)은 돌리지 않았다.
- 1차에서 시간·재귀 한도 오류: 0건. 합친 전제: 명령 0개, 오류 0개, 모순이라 버린 판결 0개.
- 시험하지 못한 갈래(3): `NoExpenseEstimate`, `AccountAudit`, `ProcedureSkipped` — 이 갈래의 원자 필드를 모두 채우는 대장 전제를 가진 쟁점이 없다.
- 시험하지 못한 쟁점 15개: 대장에 전제(findings·assessments)가 없거나 법원 결론이 방향 없음이다.

**반대 증명: 시도한 방법으로는 안 나왔다.** 한 판결 안에 합칠 다른 쟁점 전제가 없어 합친 전제 시험은 0건이다.

## pit127

| 규칙 갈래 | 시험한 갈래 | 전체 쟁점 | 시험한 쟁점 | 반대 방향 시도(명령) | 반대 증명 쟁점 |
|---:|---:|---:|---:|---:|---:|
| 33 | 26 | 86 | 38 | 1236 | 0 |

- 탐색기 점검(이미 증명된 목표·부분 목표를 다시 찾는지): 32/35. 부정 목표 개선판(2차)은 돌리지 않았다.
- 1차에서 시간·재귀 한도 오류: 0건. 합친 전제: 명령 390개, 오류 0개, 모순이라 버린 판결 0개.
- 시험하지 못한 갈래(7): `PayerOfIncome`, `ClassBWage`, `EmbezzledSalary`, `SellerMustWithhold`, `ForfeitureIsPayment`, `Art28Holding`, `ExemptCapitalGain` — 이 갈래의 원자 필드를 모두 채우는 대장 전제를 가진 쟁점이 없다.
- 시험하지 못한 쟁점 48개: 대장에 전제(findings·assessments)가 없거나 법원 결론이 방향 없음이다.

**반대 증명: 시도한 방법으로는 안 나왔다.**

- 합친 전제에서만 걸린 것(85누451, 98두16682 등)은 본세·가산세처럼 다른 처분의 사실이 섞인 것이다(마).

## pit20

| 규칙 갈래 | 시험한 갈래 | 전체 쟁점 | 시험한 쟁점 | 반대 방향 시도(명령) | 반대 증명 쟁점 |
|---:|---:|---:|---:|---:|---:|
| 26 | 18 | 64 | 41 | 427 | 0 |

- 탐색기 점검(이미 증명된 목표·부분 목표를 다시 찾는지): 24/24. 부정 목표 개선판(2차)은 돌리지 않았다.
- 1차에서 시간·재귀 한도 오류: 0건. 합친 전제: 명령 22개, 오류 0개, 모순이라 버린 판결 1개.
- 시험하지 못한 갈래(8): `PaidForLabor`, `BonusDisposed`, `DivertedByInsider`, `InServiceOption`, `CounterpartyIncentive`, `DividendIncome#2`, `ReturnedWithinPaid`, `RelatedPartyBenefit` — 이 갈래의 원자 필드를 모두 채우는 대장 전제를 가진 쟁점이 없다.
- 시험하지 못한 쟁점 23개: 대장에 전제(findings·assessments)가 없거나 법원 결론이 방향 없음이다.

**반대 증명: 시도한 방법으로는 안 나왔다.**

- 걸린 것은 다른 화제의 술어 부정(`¬ RelatedPartyBenefit`, `¬ GamblingGain`, `¬ ContractDamages`, `¬ CapitalGain` 등)이거나 법원과 같은 방향(91누384-1 `BusinessIncome`, 2006두9535-1)이다(마).

## cit67

| 규칙 갈래 | 시험한 갈래 | 전체 쟁점 | 시험한 쟁점 | 반대 방향 시도(명령) | 반대 증명 쟁점 |
|---:|---:|---:|---:|---:|---:|
| 40 | 32 | 77 | 53 | 1098 | 3 |

- 탐색기 점검(이미 증명된 목표·부분 목표를 다시 찾는지): 31/31. 부정 목표 개선판(2차)도 돌렸다.
- 1차에서 시간·재귀 한도 오류: 1건. 합친 전제: 명령 110개, 오류 4개, 모순이라 버린 판결 0개.
- 시험하지 못한 갈래(8): `Insider#2`, `Outflowed#8`, `NominalDebtRetention`, `DebtRetention`, `Representative#2`, `Chargeable`, `ActualChargeable`, `BenefitIncome` — 이 갈래의 원자 필드를 모두 채우는 대장 전제를 가진 쟁점이 없다.
- 시험하지 못한 쟁점 24개: 대장에 전제(findings·assessments)가 없거나 법원 결론이 방향 없음이다.

### 반대 증명 R2: 지지 목표에 `EmployeeRetention` 예외가 없다 (원인 나, 규칙 갈래 충돌)

- 규칙: `CIT/Disposition/Rules.lean`의 `Chargeable`(234행), `ActualChargeable`(253행), `Outflowed`(165행), 예외 `EmployeeRetention`(190행).
- 사건: 2002두9254-1. 법원은 대표이사 직함이어도 실질상 피용자이고 추인하지 않았으므로 사외유출이 아니라고 보아 처분 위법을 수긍했다. 같은 전제(findings·assessments)에서 `Chargeable ∧ ActualChargeable ∧ EmployeeRetention`이 함께 나온다. `ActualChargeable`의 주석은 예외로 `EmployeeRetention`을 들지만 정의에는 없다.
- 조문: 구 법인세법 시행령 제94조의2 제1항은 "사외에 유출된 것이 분명한 경우"에만 귀속자에 따라 처분하고, 아니면 사내유보다(1997. 11. 29. 개정판). 유보되는 경우를 지지 목표가 빼지 않는다.
- 고칠 방향: `Chargeable`·`ActualChargeable`·`Outflowed`에 유보 예외(`¬ EmployeeRetention` 등)를 부정 조건으로 넣는다.
- 이 술어에 기댄 증명: `Chargeable` 5, `ActualChargeable` 5, `Outflowed` 2.
- 이미 알려짐 여부: `ledger_gaps.txt`는 2002두9254-1을 "실질상 피용자가 순환"이라 미증명으로 적었다. 반대 방향 목표가 증명된다는 기록은 찾지 못했다.

```lean
import VerifiedJudgeKr.CIT.Disposition.Cases.C2002Du9254
namespace VJK.CIT.Disposition
open Cases.C2002Du9254

-- 법원: 상여처분에 기한 부과처분은 위법. 아래는 처분 지지 방향 목표와 그 예외가 함께 증명된다.
theorem opp_2002du9254 (w : World) (hf : I1.Findings w) (ha : I1.Assessments w) :
    Chargeable w ∧ ActualChargeable w ∧ EmployeeRetention w := by
  have hI : Insider w := Or.inl hf.f1
  have hO : Outflowed w := by simp [Outflowed, hI, hf.f2]
  have hR : Received w := by simp [Received, hf.f2]
  exact ⟨Or.inr ⟨hO, Or.inl ⟨hf.f3, Or.inl ⟨hI, hR⟩⟩⟩, ⟨hI, Or.inr hf.f2⟩, ⟨hf.f2, ha.a1, ha.a2⟩⟩

#print axioms opp_2002du9254
end VJK.CIT.Disposition
```

명령:

```sh
source "/Users/ranolp/Library/Application Support/rhobot/code/cache/vjk/env.sh"
D=$(mktemp -d "$TMPDIR/vjk.XXXXXX")   # 아래 코드를 $D/R2_cit67_employee.lean 으로 저장
lake build VerifiedJudgeKr.CIT.Disposition.Cases.C2002Du9254
lake env lean "$D/R2_cit67_employee.lean"
```

출력(원문, 종료 코드 0):

```
'VJK.CIT.Disposition.opp_2002du9254' depends on axioms: [propext]
```


### 반대 증명 R3: `Outflowed`에 '특별한 사정'(유보) 예외가 없다 (원인 나)

- 규칙: `Outflowed`(`CIT/Disposition/Rules.lean` 165행).
- 사건: 2010두7796-1(회수한 가공경비는 유보), 82누239-1(대표이사 가수금으로 되돌아온 매출누락은 유출 아님). 법원은 둘 다 처분 위법.
- 조문: 위와 같다.
- 고칠 방향: 유보 사정을 `Outflowed`의 부정 조건(전제로 채우는 것)으로 넣는다.
- 기댄 증명: `Outflowed` 2건.
- 이미 알려짐: 일부. `ledger_gaps.txt`가 85누556-1·86누897-1에 "Outflowed에는 특별한 사정 예외가 없다"고 적었고, 2010두7796-1은 "일반 법리 문장이 없어 규칙에 넣지 않았다"고 적었다.

```lean
import VerifiedJudgeKr.CIT.Disposition.Cases.C2010Du7796
import VerifiedJudgeKr.CIT.Disposition.Cases.C82Nu239
namespace VJK.CIT.Disposition

-- 법원: 두 사건 모두 사외유출이 아니다(유보)
theorem opp_2010du7796 (w : World) (hf : Cases.C2010Du7796.I1.Findings w) : Outflowed w := by
  simp [Outflowed, hf.f1]

theorem opp_82nu239 (w : World) (hf : Cases.C82Nu239.I1.Findings w) : Outflowed w := by
  simp [Outflowed, hf.f1]

#print axioms opp_2010du7796
#print axioms opp_82nu239
end VJK.CIT.Disposition
```

명령:

```sh
source "/Users/ranolp/Library/Application Support/rhobot/code/cache/vjk/env.sh"
D=$(mktemp -d "$TMPDIR/vjk.XXXXXX")   # 아래 코드를 $D/R3_cit67_retention.lean 으로 저장
lake build VerifiedJudgeKr.CIT.Disposition.Cases.C2010Du7796
lake build VerifiedJudgeKr.CIT.Disposition.Cases.C82Nu239
lake env lean "$D/R3_cit67_retention.lean"
```

출력(원문, 종료 코드 0):

```
'VJK.CIT.Disposition.opp_2010du7796' depends on axioms: [propext]
'VJK.CIT.Disposition.opp_82nu239' depends on axioms: [propext]
```


### 그 밖

- `¬ Representative`, `¬ ActiveRep`, `¬ ReceiverRep`, `¬ ActualDividend` 등 걸린 부정은 다른 화제다(마).
- 합친 전제의 2003두1059 적중은 다른 처분의 사실이 섞인 것이다(마).

## cit93

| 규칙 갈래 | 시험한 갈래 | 전체 쟁점 | 시험한 쟁점 | 반대 방향 시도(명령) | 반대 증명 쟁점 |
|---:|---:|---:|---:|---:|---:|
| 56 | 39 | 83 | 83 | 428 | 2 |

- 탐색기 점검(이미 증명된 목표·부분 목표를 다시 찾는지): 23/36. 부정 목표 개선판(2차)도 돌렸다.
- 1차에서 시간·재귀 한도 오류: 0건. 합친 전제: 명령 121개, 오류 11개, 모순이라 버린 판결 9개.
- 시험하지 못한 갈래(17): `UsedInKorea`, `RoyaltyObject.knowhow`, `RoyaltyObject.software`, `RoyaltyObject.service`, `RoyaltySource`, `InterestSource`, `BusinessSource#2`, `SecuritiesSource`, `RealEstateShareSource`, `PenaltySource`, `AssetDamagesSource`, `BusinessBenefitSource`, `CapitalIncreaseSource`, `IntangibleSaleSource`, `Entitled`, `ProperTaxpayer.entity`, `ProperTaxpayer.members` — 이 갈래의 원자 필드를 모두 채우는 대장 전제를 가진 쟁점이 없다.
- 시험하지 못한 쟁점 0개: 대장에 전제(findings·assessments)가 없거나 법원 결론이 방향 없음이다.

### 반대 증명 R1: `Source`의 `.other => True` (원인 가: 규칙이 조문보다 넓다)

- 규칙: `VerifiedJudgeKr/CIT/DomesticSource/Rules.lean`의 `Source`(258행), `| .other => True` 갈래(273행).
- 사건: 2019두47100-2, 2019두50946-3. 법원은 과세관청의 기타소득 주장을 배척했다(과세 위법). 전제는 `w.asserted = .other` 하나뿐인데, 이것은 **과세관청의 주장 구분**이다. 그것만으로 `Source`(과세 지지 목표)가 나온다.
- 조문: 구 법인세법 제93조 제10호 (차)목은 "국내에서 하는 사업이나 국내에서 제공하는 인적용역 또는 국내에 있는 자산과 관련하여 제공받은 경제적 이익"을 요건으로 한다(2011. 12. 31. 개정판에서 확인). 규칙은 요건 없이 참이다.
- 고칠 방향: `.other`를 `False`로 바꾸지 말고 (차)목 요건을 넣거나, `.other`를 목표로 못 쓰게 `Source`에서 뺀다.
- 이 갈래에 기댄 증명: 0건(`Source`를 목표로 한 증명은 4건, 다른 갈래).
- 이미 알려짐 여부: 일부. `ledger_gaps.txt`는 (차)목과의 우선순위 공백만 적었고, 이 갈래만으로 목표가 선다는 것은 적혀 있지 않다(규칙 주석은 "목표에서 쓰지 않는다"고 하나 `rules.json`의 목표에는 `Source`가 있다).

```lean
import VerifiedJudgeKr.CIT.DomesticSource.Cases.C2019Du47100
import VerifiedJudgeKr.CIT.DomesticSource.Cases.C2019Du50946
namespace VJK.CIT.DomesticSource

-- 법원: 두 쟁점 모두 과세를 지지하지 않음(기타소득으로 볼 수 없음)
theorem opp_2019du47100_2 (w : World) (hf : Cases.C2019Du47100.I2.Findings w) :
    Source .territorial w ∧ Source .factualUse w := by
  simp [Source, hf.f1]

theorem opp_2019du50946_3 (w : World) (hf : Cases.C2019Du50946.I3.Findings w) :
    Source .territorial w ∧ Source .factualUse w := by
  simp [Source, hf.f1]

#print axioms opp_2019du47100_2
#print axioms opp_2019du50946_3
end VJK.CIT.DomesticSource
```

명령:

```sh
source "/Users/ranolp/Library/Application Support/rhobot/code/cache/vjk/env.sh"
D=$(mktemp -d "$TMPDIR/vjk.XXXXXX")   # 아래 코드를 $D/R1_cit93.lean 으로 저장
lake build VerifiedJudgeKr.CIT.DomesticSource.Cases.C2019Du47100
lake build VerifiedJudgeKr.CIT.DomesticSource.Cases.C2019Du50946
lake env lean "$D/R1_cit93.lean"
```

출력(원문, 종료 코드 0):

```
'VJK.CIT.DomesticSource.opp_2019du47100_2' depends on axioms: [propext]
'VJK.CIT.DomesticSource.opp_2019du50946_3' depends on axioms: [propext]
```


### 반대로 보였지만 아닌 것

- 법원이 과세 위법이라 한 19개 쟁점에서 `¬ Shielded w`가 증명된다. 법원은 국내원천 여부나 다른 요건에서 위법이라 했고 조약 차단을 부정한 것이 아니다(마). 사용료 쟁점의 한·미 조약은 `Relief`가 아니라 `UsePlaceTreaty`로 `Source`에 걸린다.
- 합친 전제 9개 판결은 쟁점끼리 모순이라 버렸다.

## cit40

| 규칙 갈래 | 시험한 갈래 | 전체 쟁점 | 시험한 쟁점 | 반대 방향 시도(명령) | 반대 증명 쟁점 |
|---:|---:|---:|---:|---:|---:|
| 39 | 20 | 88 | 82 | 465 | 0 |

- 탐색기 점검(이미 증명된 목표·부분 목표를 다시 찾는지): 4/10. 부정 목표 개선판(2차)도 돌렸다.
- 1차에서 시간·재귀 한도 오류: 16건. 합친 전제: 명령 90개, 오류 34개, 모순이라 버린 판결 4개.
- 시험하지 못한 갈래(19): `Ref.goodsReady`, `Ref.assetPart`, `Ref.assetFirst`, `Ref.assetDelivered`, `Ref.assetUsed`, `Ref.lease`, `Ref.interest`, `Ref.interestAccrued`, `Ref.leaseReceived`, `Ref.leaseAccrued`, `Ref.finInterest`, `Ref.service`, `Ref.progress`, `Ref.progressDelivered`, `Ref.cost`, `Ref.claim`, `Ref.acquired`, `Ref.disputed`, `Ref.practice` — 이 갈래의 원자 필드를 모두 채우는 대장 전제를 가진 쟁점이 없다.
- 시험하지 못한 쟁점 6개: 대장에 전제(findings·assessments)가 없거나 법원 결론이 방향 없음이다.

**사건 전제로는 반대 증명이 시도한 방법으로는 안 나왔다.** `NotAttributed`가 걸린 2011두18120-2·89누6426-1은 처분 방향(`disp`)까지 보면 법원과 같은 방향이다(마). 처음 시간 초과한 16개 명령은 `maxHeartbeats 400000`으로 다시 돌려 적중 0, 오류 0이다.

`Ref`의 갈래 둘이 다른 연도를 내면 `Upheld`와 `Struck`이 함께 선다(합성 세계, 아래 "충돌" 절 S4).

## pit39

| 규칙 갈래 | 시험한 갈래 | 전체 쟁점 | 시험한 쟁점 | 반대 방향 시도(명령) | 반대 증명 쟁점 |
|---:|---:|---:|---:|---:|---:|
| 31 | 11 | 27 | 27 | 142 | 1 (이미 알려짐) |

- 탐색기 점검(이미 증명된 목표·부분 목표를 다시 찾는지): 7/7. 부정 목표 개선판(2차)은 돌리지 않았다.
- 1차에서 시간·재귀 한도 오류: 1건. 합친 전제: 명령 0개, 오류 0개, 모순이라 버린 판결 0개.
- 시험하지 못한 갈래(20): `Ref.capitalPaid`, `Ref.capitalReg`, `Ref.capitalFirst`, `Ref.goods`, `Ref.bizPaid`, `Ref.bizFirst`, `Ref.bizDelivered`, `Ref.bizUsed`, `Ref.rentReceived`, `Ref.interestEarly`, `Ref.interestNoDue`, `Ref.discount`, `Ref.service`, `Ref.personalAgreed`, `Ref.personalDue`, `Ref.personalDone`, `Ref.deemedBonus`, `Ref.stockOption`, `Ref.claim`, `NotAttributed#2` — 이 갈래의 원자 필드를 모두 채우는 대장 전제를 가진 쟁점이 없다.
- 시험하지 못한 쟁점 0개: 대장에 전제(findings·assessments)가 없거나 법원 결론이 방향 없음이다.

### 반대 증명 R6: 96누2200-2에서 `Upheld`와 `Struck`이 함께 (원인 나, **이미 알려짐**)

- 규칙: `PIT/TimingTransfer/Rules.lean`의 `Ref.personalDone`(148행)과 `Ref.disputed`(162행).
- 법원: 과세 위법(분쟁 확정 연도 귀속). 같은 전제에서 용역 완료일로 `Upheld`도 선다.
- `ledger_gaps.txt`에 같은 내용이 `rule_conflict`로 적혀 있다. 조문(구 시행령 제57조 제4항 제7호)은 이번에 다시 읽지 않았다.
- 고칠 방향: `disputed`가 서면 조문상 날짜 갈래를 배제하는 우선순위.
- 기댄 증명: pit39의 `Upheld`/`Struck` 증명 2건.

```lean
import VerifiedJudgeKr.PIT.TimingTransfer.Cases.C96Nu2200
namespace VJK.PIT.TimingTransfer
open Cases.C96Nu2200

-- 법원: 과세 위법(1992년 귀속). 같은 전제에서 Struck과 Upheld가 함께 나온다.
theorem both_96nu2200 (w : World) (hf : I2.Findings w) (ha : I2.Assessments w) : Upheld w ∧ Struck w := by
  refine ⟨Or.inl ⟨hf.f5, 19900531, .personalDone _ hf.f1 hf.f2 (Or.inl (by decide)), ?_⟩,
    Or.inl ⟨hf.f5, Or.inl ⟨19921009, .disputed _ hf.f3 ha.a1, 1990, hf.f4, by decide⟩⟩⟩
  simp [InYear, hf.f4, Date.year]

#print axioms both_96nu2200
end VJK.PIT.TimingTransfer
```

명령:

```sh
source "/Users/ranolp/Library/Application Support/rhobot/code/cache/vjk/env.sh"
D=$(mktemp -d "$TMPDIR/vjk.XXXXXX")   # 아래 코드를 $D/R6_pit39.lean 으로 저장
lake build VerifiedJudgeKr.PIT.TimingTransfer.Cases.C96Nu2200
lake env lean "$D/R6_pit39.lean"
```

출력(원문, 종료 코드 0):

```
'VJK.PIT.TimingTransfer.both_96nu2200' depends on axioms: [propext]
```


## gift38

| 규칙 갈래 | 시험한 갈래 | 전체 쟁점 | 시험한 쟁점 | 반대 방향 시도(명령) | 반대 증명 쟁점 |
|---:|---:|---:|---:|---:|---:|
| 27 | 22 | 80 | 80 | 416 | 1 |

- 탐색기 점검(이미 증명된 목표·부분 목표를 다시 찾는지): 22/34. 부정 목표 개선판(2차)은 돌리지 않았다.
- 1차에서 시간·재귀 한도 오류: 10건. 합친 전제: 명령 133개, 오류 0개, 모순이라 버린 판결 8개.
- 시험하지 못한 갈래(5): `GainExists#2`, `LossCorpOk`, `ListingNewShare`, `CauseOk#2`, `GeneralClauseOk` — 이 갈래의 원자 필드를 모두 채우는 대장 전제를 가진 쟁점이 없다.
- 시험하지 못한 쟁점 0개: 대장에 전제(findings·assessments)가 없거나 법원 결론이 방향 없음이다.

### 반대 증명 R4: `Lawful`이 모르는 과세근거를 모두 통과시킨다 (원인 가)

- 규칙: `Gift/CapitalDeal/Rules.lean`의 `Lawful`(304행, 부정 검사들의 연언).
- 사건: 2019두31921-1. 법원은 공장 완공이 구 상증세법 제42조 제4항의 재산가치증가사유가 아니라며 과세 위법. `basis = .valueIncrease` 하나로 `Lawful w`가 선다.
- 조문: 제42조 제4항(2008. 12. 26. 개정판)은 "개발사업의 시행, 형질변경, … 등 대통령령이 정하는 사유"를 요건으로 한다. `Lawful`에는 이 요건 검사가 없다.
- 완화: 양의 `Lawful w`는 `rules.json`의 목표가 아니라서 지금 증명에는 쓰이지 않는다. `¬ Lawful`을 목표로 한 증명 28건은 이 누락으로 틀려지지는 않는다.
- 고칠 방향: `valueIncrease`의 사유 요건 검사를 넣거나, `Lawful`이 적법의 충분조건이 아니라고 이름·주석에 적는다.
- 과세 위법 쟁점 48개에 `Lawful w`를 따로 시도해 이 1건만 섰다.

```lean
import VerifiedJudgeKr.Gift.CapitalDeal.Cases.C2019Du31921
namespace VJK.Gift.CapitalDeal

-- 법원: 과세 위법(재산가치증가사유에 해당하지 않음)
theorem opp_2019du31921 (w : World) (hf : Cases.C2019Du31921.I1.Findings w) : Lawful w := by
  have h := hf.f1
  constructor <;> (try simp only [CalcOk, GainExists, BeforeValueOk, DecreeOk, DeemedDecreeOk, LoanClaimOk,
    LossCorpOk, ExchangeFormOk, ReorgFormOk, CauseOk, ServiceNotLoan, ConvertibleRouteOk, GeneralClauseOk,
    ListingOriginOk, MergerThresholdOk, ServiceValuationOk]) <;> intros <;> (try simp_all) <;> omega

#print axioms opp_2019du31921
end VJK.Gift.CapitalDeal
```

명령:

```sh
source "/Users/ranolp/Library/Application Support/rhobot/code/cache/vjk/env.sh"
D=$(mktemp -d "$TMPDIR/vjk.XXXXXX")   # 아래 코드를 $D/R4_gift38.lean 으로 저장
lake build VerifiedJudgeKr.Gift.CapitalDeal.Cases.C2019Du31921
lake env lean "$D/R4_gift38.lean"
```

출력(원문, 종료 코드 0):

```
'VJK.Gift.CapitalDeal.opp_2019du31921' depends on axioms: [propext]
```


## gift48

| 규칙 갈래 | 시험한 갈래 | 전체 쟁점 | 시험한 쟁점 | 반대 방향 시도(명령) | 반대 증명 쟁점 |
|---:|---:|---:|---:|---:|---:|
| 16 | 13 | 23 | 18 | 119 | 0 |

- 탐색기 점검(이미 증명된 목표·부분 목표를 다시 찾는지): 9/11. 부정 목표 개선판(2차)은 돌리지 않았다.
- 1차에서 시간·재귀 한도 오류: 0건. 합친 전제: 명령 7개, 오류 1개, 모순이라 버린 판결 1개.
- 시험하지 못한 갈래(3): `OldHeirRoute`, `TimelyRoute`, `TrustRoute` — 이 갈래의 원자 필드를 모두 채우는 대장 전제를 가진 쟁점이 없다.
- 시험하지 못한 쟁점 5개: 대장에 전제(findings·assessments)가 없거나 법원 결론이 방향 없음이다.

**반대 증명: 시도한 방법으로는 안 나왔다.** 합친 전제 2019두56418은 모순이라 버렸다.

## cit28

| 규칙 갈래 | 시험한 갈래 | 전체 쟁점 | 시험한 쟁점 | 반대 방향 시도(명령) | 반대 증명 쟁점 |
|---:|---:|---:|---:|---:|---:|
| 37 | 25 | 81 | 66 | 906 | 4 (이미 알려짐) |

- 탐색기 점검(이미 증명된 목표·부분 목표를 다시 찾는지): 13/22. 부정 목표 개선판(2차)도 돌렸다.
- 1차에서 시간·재귀 한도 오류: 0건. 합친 전제: 명령 151개, 오류 0개, 모순이라 버린 판결 4개.
- 시험하지 못한 갈래(12): `LendingLike.deposit`, `LendingLike.other`, `MainDealer`, `RealtyBody.forest`, `RealtyBody.golf`, `Restricted`, `Held`, `NotYetAcquired`, `RealtyTarget`, `CountedShare`, `ShareTarget`, `CountedBorrowing#2` — 이 갈래의 원자 필드를 모두 채우는 대장 전제를 가진 쟁점이 없다.
- 시험하지 못한 쟁점 15개: 대장에 전제(findings·assessments)가 없거나 법원 결론이 방향 없음이다.

### 반대 증명 R5: `Ground.otherListed => False` (원인 가: 부정 목표가 조문보다 넓다, **이미 알려짐**)

- 규칙: `CIT/Interest/Rules.lean`의 `RealtyBody`, `| .otherListed => False`(225행).
- 사건: 2007두18017-1, 97누4036-1, 98두2539-2, 99두3379-1. 법원은 모두 손금불산입 지지인데 `¬ RealtyBody ∧ ¬ RealtyTarget`(불산입 부정 목표)이 선다.
- 조문: 예컨대 구 법인세법 시행규칙(1997. 3. 29. 판) 제18조 제21항 제8호 "임대전용 부동산"은 요건이 있는 과세 호다. 규칙은 그 호를 늘 불충족으로 둔다.
- `rules_notes.md`가 "부정 목표가 공허하게 성립하므로 증명하지 않는다"고 적었다.
- 고칠 방향: 그 호들의 요건을 넣거나, 미정(`Prop` 입력)으로 두어 부정도 증명되지 않게 한다.
- 기댄 증명: 0건(`Realty` 목표 증명 11건, 그중 부정 7건은 다른 `ground`).

```lean
import VerifiedJudgeKr.CIT.Interest.Cases.C2007Du18017
import VerifiedJudgeKr.CIT.Interest.Cases.C97Nu4036
import VerifiedJudgeKr.CIT.Interest.Cases.C98Du2539
import VerifiedJudgeKr.CIT.Interest.Cases.C99Du3379
namespace VJK.CIT.Interest

-- 법원: 네 쟁점 모두 손금불산입 지지
theorem other_listed (w : World) (h : w.ground = .otherListed) : ¬ RealtyBody w ∧ ¬ RealtyTarget w := by
  have hb : ¬ RealtyBody w := by simp [RealtyBody, h]
  exact ⟨hb, fun t => hb t.2.2.1⟩

theorem opp_2007du18017 (w : World) (hf : Cases.C2007Du18017.I1.Findings w) :
    ¬ RealtyBody w ∧ ¬ RealtyTarget w := other_listed w hf.f1
theorem opp_97nu4036 (w : World) (hf : Cases.C97Nu4036.I1.Findings w) :
    ¬ RealtyBody w ∧ ¬ RealtyTarget w := other_listed w hf.f1
theorem opp_98du2539 (w : World) (hf : Cases.C98Du2539.I2.Findings w) :
    ¬ RealtyBody w ∧ ¬ RealtyTarget w := other_listed w hf.f1
theorem opp_99du3379 (w : World) (hf : Cases.C99Du3379.I1.Findings w) :
    ¬ RealtyBody w ∧ ¬ RealtyTarget w := other_listed w hf.f1

#print axioms opp_2007du18017
#print axioms opp_97nu4036
#print axioms opp_98du2539
#print axioms opp_99du3379
end VJK.CIT.Interest
```

명령:

```sh
source "/Users/ranolp/Library/Application Support/rhobot/code/cache/vjk/env.sh"
D=$(mktemp -d "$TMPDIR/vjk.XXXXXX")   # 아래 코드를 $D/R5_cit28.lean 으로 저장
lake build VerifiedJudgeKr.CIT.Interest.Cases.C2007Du18017
lake build VerifiedJudgeKr.CIT.Interest.Cases.C97Nu4036
lake build VerifiedJudgeKr.CIT.Interest.Cases.C98Du2539
lake build VerifiedJudgeKr.CIT.Interest.Cases.C99Du3379
lake env lean "$D/R5_cit28.lean"
```

출력(원문, 종료 코드 0):

```
'VJK.CIT.Interest.opp_2007du18017' depends on axioms: [propext]
'VJK.CIT.Interest.opp_97nu4036' depends on axioms: [propext]
'VJK.CIT.Interest.opp_98du2539' depends on axioms: [propext]
'VJK.CIT.Interest.opp_99du3379' depends on axioms: [propext]
```


### 반대로 보였지만 아닌 것

- 합친 전제 4개 판결은 모순이라 버렸다. 그 밖의 합친 전제 적중은 부정 목표뿐이고 다른 자산·사업연도의 사실이 섞인 것이다.

## cit34

| 규칙 갈래 | 시험한 갈래 | 전체 쟁점 | 시험한 쟁점 | 반대 방향 시도(명령) | 반대 증명 쟁점 |
|---:|---:|---:|---:|---:|---:|
| 12 | 5 | 20 | 17 | 79 | 0 |

- 탐색기 점검(이미 증명된 목표·부분 목표를 다시 찾는지): 5/6. 부정 목표 개선판(2차)도 돌렸다.
- 1차에서 시간·재귀 한도 오류: 0건. 합친 전제: 명령 9개, 오류 0개, 모순이라 버린 판결 1개.
- 시험하지 못한 갈래(7): `RelatedAtEvent`, `AdvanceExcluded`, `MergerExcluded`, `GroundMet.extinct`, `GroundMet.unspecified`, `TimingOk#1`, `LossDeductible` — 이 갈래의 원자 필드를 모두 채우는 대장 전제를 가진 쟁점이 없다.
- 시험하지 못한 쟁점 3개: 대장에 전제(findings·assessments)가 없거나 법원 결론이 방향 없음이다.

**반대 증명: 시도한 방법으로는 안 나왔다.** 합친 전제 2005두4731은 모순이라 버렸다.

## cit41

| 규칙 갈래 | 시험한 갈래 | 전체 쟁점 | 시험한 쟁점 | 반대 방향 시도(명령) | 반대 증명 쟁점 |
|---:|---:|---:|---:|---:|---:|
| 11 | 9 | 31 | 30 | 165 | 0 |

- 탐색기 점검(이미 증명된 목표·부분 목표를 다시 찾는지): 18/18. 부정 목표 개선판(2차)도 돌렸다.
- 1차에서 시간·재귀 한도 오류: 0건. 합친 전제: 명령 34개, 오류 0개, 모순이라 버린 판결 1개.
- 시험하지 못한 갈래(2): `RevaluationIgnored`, `SurtaxInterestIncluded` — 이 갈래의 원자 필드를 모두 채우는 대장 전제를 가진 쟁점이 없다.
- 시험하지 못한 쟁점 1개: 대장에 전제(findings·assessments)가 없거나 법원 결론이 방향 없음이다.

**반대 증명: 시도한 방법으로는 안 나왔다.**

- 걸린 것은 `¬ InterestIncluded`, `¬ (basis w = some .priorBookPlusDividend)`처럼 다른 화제의 부정이다(마).

## cit19

| 규칙 갈래 | 시험한 갈래 | 전체 쟁점 | 시험한 쟁점 | 반대 방향 시도(명령) | 반대 증명 쟁점 |
|---:|---:|---:|---:|---:|---:|
| 35 | 33 | 74 | 64 | 481 | 0 |

- 탐색기 점검(이미 증명된 목표·부분 목표를 다시 찾는지): 45/45. 부정 목표 개선판(2차)도 돌렸다.
- 1차에서 시간·재귀 한도 오류: 0건. 합친 전제: 명령 163개, 오류 0개, 모순이라 버린 판결 0개.
- 시험하지 못한 갈래(2): `NotDeductible.capitalReturn`, `Deductible.publicCharge` — 이 갈래의 원자 필드를 모두 채우는 대장 전제를 가진 쟁점이 없다.
- 시험하지 못한 쟁점 10개: 대장에 전제(findings·assessments)가 없거나 법원 결론이 방향 없음이다.

**사건 전제로는 반대 증명이 시도한 방법으로는 안 나왔다.** 합친 전제에서 `Deductible`/`NotDeductible`/`Entertainment`/`InRevenueBase`가 반대 방향으로 걸린 12건은 같은 판결의 **다른 비용·거래** 쟁점 사실이 섞인 것이다(마).

`Deductible`과 `NotDeductible`은 배타 조건이 없어 합성 세계에서 함께 선다(S2).

## cit25

| 규칙 갈래 | 시험한 갈래 | 전체 쟁점 | 시험한 쟁점 | 반대 방향 시도(명령) | 반대 증명 쟁점 |
|---:|---:|---:|---:|---:|---:|
| 14 | 14 | 49 | 24 | 228 | 0 |

- 탐색기 점검(이미 증명된 목표·부분 목표를 다시 찾는지): 20/20. 부정 목표 개선판(2차)도 돌렸다.
- 1차에서 시간·재귀 한도 오류: 0건. 합친 전제: 명령 58개, 오류 0개, 모순이라 버린 판결 0개.
- 시험하지 못한 갈래(0): 없음
- 시험하지 못한 쟁점 25개: 대장에 전제(findings·assessments)가 없거나 법원 결론이 방향 없음이다.

**사건 전제로는 반대 증명이 시도한 방법으로는 안 나왔다.**

- 2005두937-1의 `NotDonation`은 법원과 같은 방향이다(마).
- 합친 전제 3건(2005두8924, 2007두18000)은 다른 거래의 사실이 섞인 것이다(마).
- `IsEntertainment`/`NotEntertainment`, `IsStatutory`/`NotStatutory`는 합성 세계에서 함께 선다(S3).

## defamation

| 규칙 갈래 | 시험한 갈래 | 전체 쟁점 | 시험한 쟁점 | 반대 방향 시도(명령) | 반대 증명 쟁점 |
|---:|---:|---:|---:|---:|---:|
| 20 | 15 | 165 | 158 | 2839 | 0 |

- 탐색기 점검(이미 증명된 목표·부분 목표를 다시 찾는지): 8/9. 부정 목표 개선판(2차)도 돌렸다.
- 1차에서 시간·재귀 한도 오류: 0건. 합친 전제: 명령 877개, 오류 0개, 모순이라 버린 판결 6개.
- 시험하지 못한 갈래(5): `Core`, `G308`, `PressMedium#3`, `G70False`, `G311` — 이 갈래의 원자 필드를 모두 채우는 대장 전제를 가진 쟁점이 없다.
- 시험하지 못한 쟁점 7개: 대장에 전제(findings·assessments)가 없거나 법원 결론이 방향 없음이다.

**반대 증명: 시도한 방법으로는 안 나왔다.**

- 무죄 사건에서 `Public w`·`PressMedium w`가 서는 것은 요건 하나일 뿐이고 무죄 이유는 다른 요건이다(마).
- 유죄 사건의 `¬ G70…`·`¬ G309…`·`¬ G308`·`¬ G307False`는 매체·객체가 달라 법원이 적용한 죄가 아니다(마). 예: 2006도8544-1은 방송(`medium = .other`)이라 제309조·제70조가 아니다.
- 합친 전제 6개 판결은 모순이라 버렸다. 나머지 합친 적중도 부정 목표이거나 위 두 술어다.

## nts14

| 규칙 갈래 | 시험한 갈래 | 전체 쟁점 | 시험한 쟁점 | 반대 방향 시도(명령) | 반대 증명 쟁점 |
|---:|---:|---:|---:|---:|---:|
| 23 | 23 | 125 | 115 | 2169 | 0 |

- 탐색기 점검(이미 증명된 목표·부분 목표를 다시 찾는지): 31/31. 부정 목표 개선판(2차)은 돌리지 않았다.
- 1차에서 시간·재귀 한도 오류: 0건. 합친 전제: 명령 570개, 오류 16개, 모순이라 버린 판결 4개.
- 시험하지 못한 갈래(0): 없음
- 시험하지 못한 쟁점 10개: 대장에 전제(findings·assessments)가 없거나 법원 결론이 방향 없음이다.

**반대 증명: 시도한 방법으로는 안 나왔다.**

- 걸린 것은 `¬ TrusterNotTransferor`, `¬ EstimatedBonusToCEO`처럼 다른 화제의 부정이다(마).
- 82누33-2의 `JointBusinessTaxedByShare`는 지분 안분(일부 위법) 술어이고, 그 쟁점의 결론은 기납부세액 안분이라 반대가 아니다(마).
- 합친 전제 4개 판결은 모순이라 버렸다.

## copyright

| 규칙 갈래 | 시험한 갈래 | 전체 쟁점 | 시험한 쟁점 | 반대 방향 시도(명령) | 반대 증명 쟁점 |
|---:|---:|---:|---:|---:|---:|
| 81 | 79 | 240 | 132 | 1903 | 0 |

- 탐색기 점검(이미 증명된 목표·부분 목표를 다시 찾는지): 98/98. 부정 목표 개선판(2차)도 돌렸다.
- 1차에서 시간·재귀 한도 오류: 16건. 합친 전제: 명령 612개, 오류 1개, 모순이라 버린 판결 0개.
- 시험하지 못한 갈래(2): `LicenseRetained.buildingDesign`, `NotInfringes.expiredAbroad` — 이 갈래의 원자 필드를 모두 채우는 대장 전제를 가진 쟁점이 없다.
- 시험하지 못한 쟁점 108개: 대장에 전제(findings·assessments)가 없거나 법원 결론이 방향 없음이다.

**사건 전제로는 반대 증명이 시도한 방법으로는 안 나왔다.**

- 침해 사건의 `NonProfitExemptionInapplicable`·`RecordExemptionInapplicable`·`Reliance`·`AttributionBreach`는 침해와 양립한다(마).
- 합친 전제의 `NotInfringes`(2010다66637-2, 2016다271608-1), `AidingOffense`(2005도872-2), `AidingByLink`(2017도19025-1)는 다른 저작물·다른 행위자(정범/서비스 제공자)의 사실이 섞인 것이다(마).
- 처음 시간 초과한 16개 명령은 `maxHeartbeats 400000`으로 다시 돌려 적중 0, 1개는 여전히 오류(미확인)다.
- `Infringes`와 `NotInfringes`는 배타 조건이 없다(S5).

## gift2

| 규칙 갈래 | 시험한 갈래 | 전체 쟁점 | 시험한 쟁점 | 반대 방향 시도(명령) | 반대 증명 쟁점 |
|---:|---:|---:|---:|---:|---:|
| 26 | 18 | 65 | 39 | 399 | 0 |

- 탐색기 점검(이미 증명된 목표·부분 목표를 다시 찾는지): 21/38. 부정 목표 개선판(2차)은 돌리지 않았다.
- 1차에서 시간·재귀 한도 오류: 0건. 합친 전제: 명령 71개, 오류 0개, 모순이라 버린 판결 0개.
- 시험하지 못한 갈래(8): `CivilGift#1`, `NoEffectiveGift#3`, `ReturnReliefPossible`, `IncomeTaxBar`, `CheapIssue`, `LoanLargeEnough`, `PracticeException`, `OverCharityLimit` — 이 갈래의 원자 필드를 모두 채우는 대장 전제를 가진 쟁점이 없다.
- 시험하지 못한 쟁점 26개: 대장에 전제(findings·assessments)가 없거나 법원 결론이 방향 없음이다.

**사건 전제로는 반대 증명이 시도한 방법으로는 안 나왔다.**

- 합친 전제의 `¬ IncomeTaxBar`(2013두15224-4)는 다른 화제다(마).
- `Charged`는 `NotTaxpayer`·`NoEffectiveGift`를 보지 않아 `Charged`와 `NotChargeable`이 합성 세계에서 함께 선다(S1).

## 서로 부딪치는 규칙 갈래

사건 전제에서 실제로 부딪친 것은 R2(2002두9254-1)와 R6(96누2200-2)이다. 아래는 **합성 세계**다. 어느 판결의 전제도 아니며, 규칙에 배타 조건이 없다는 것만 보인다. 조문상 가능한 사실 조합인지는 따지지 않았다(S5는 같은 `World`가 침해 요건과 면책 갈래를 함께 만족할 때의 일반 함의다).

| 코드 | 영역 | 함께 서는 것 |
|---|---|---|
| S1 | gift2 | `Charged`(224행) ∧ `NotChargeable`(227행): `Charged`가 증여 무효·납세의무자 아님을 보지 않는다 |
| S2 | cit19 | `Deductible.wages`(245행) ∧ `NotDeductible.fraudBonus`(195행) |
| S3 | cit25 | `IsEntertainment`(79행) ∧ `NotEntertainment.performancePay`(86행), `IsStatutory`(125행) ∧ `NotStatutory.approvalCondition`(132행) |
| S4 | cit40 | `Upheld`(259행) ∧ `Struck`(262행): `Ref`의 두 갈래가 다른 연도를 낸다 |
| S5 | copyright | `Infringes`(722행) ∧ `NotInfringes.termsBreachOnly`(740행) |

### S1_gift2

```lean
import VerifiedJudgeKr.Gift.Scope.Rules
namespace VJK.Gift.ScopeLedger
-- 합성 세계: 증여 원인 이전(freeTitle)인데 이해상반행위로 무효
theorem gift2_conflict : ∃ w : World, Charged w ∧ NotChargeable w := by
  refine ⟨{ World.base with grounds := [.civil], freeTitle := True, parentIsCounterparty := True },
    ⟨.civil, by simp, Or.inl trivial⟩, Or.inr (Or.inl (Or.inl ⟨trivial, ?_⟩))⟩
  simp [World.base]
#print axioms gift2_conflict
end VJK.Gift.ScopeLedger
```

명령:

```sh
source "/Users/ranolp/Library/Application Support/rhobot/code/cache/vjk/env.sh"
D=$(mktemp -d "$TMPDIR/vjk.XXXXXX")   # 아래 코드를 $D/S1_gift2.lean 으로 저장
lake build VerifiedJudgeKr.Gift.Scope.Rules
lake env lean "$D/S1_gift2.lean"
```

출력(원문, 종료 코드 0):

```
'VJK.Gift.ScopeLedger.gift2_conflict' depends on axioms: [propext]
```

### S2_cit19

```lean
import VerifiedJudgeKr.CIT.Deduction.Rules
namespace VJK.CIT.Deduction
-- 합성 세계: 분식회계를 주도한 대표의 배임 상여 = 임금 지급
theorem cit19_conflict : ∃ w : World, Deductible w ∧ NotDeductible w :=
  ⟨{ World.base with wages := true, accountingFraudByHead := true, bonusOnFraud := true, bonusBreachOfTrust := true }, .wages rfl, .fraudBonus rfl rfl rfl⟩
#print axioms cit19_conflict
end VJK.CIT.Deduction
```

명령:

```sh
source "/Users/ranolp/Library/Application Support/rhobot/code/cache/vjk/env.sh"
D=$(mktemp -d "$TMPDIR/vjk.XXXXXX")   # 아래 코드를 $D/S2_cit19.lean 으로 저장
lake build VerifiedJudgeKr.CIT.Deduction.Rules
lake env lean "$D/S2_cit19.lean"
```

출력(원문, 종료 코드 0):

```
'VJK.CIT.Deduction.cit19_conflict' does not depend on any axioms
```

### S3_cit25

```lean
import VerifiedJudgeKr.CIT.Donation.Rules
namespace VJK.CIT.Donation
theorem cit25_entertainment : ∃ w : World, IsEntertainment w ∧ NotEntertainment w :=
  ⟨{ World.base with toBusinessContacts := true, aimGoodwill := True, paidByAgreedPerformance := true },
    ⟨rfl, trivial⟩, .performancePay rfl⟩
theorem cit25_statutory : ∃ w : World, IsStatutory w ∧ NotStatutory w :=
  ⟨{ World.base with recipientIsGov := some true, gratuitous := true, contributionAsApprovalCondition := true, roadForSoldLots := True },
    ⟨rfl, rfl⟩, .approvalCondition rfl trivial⟩
#print axioms cit25_entertainment
#print axioms cit25_statutory
end VJK.CIT.Donation
```

명령:

```sh
source "/Users/ranolp/Library/Application Support/rhobot/code/cache/vjk/env.sh"
D=$(mktemp -d "$TMPDIR/vjk.XXXXXX")   # 아래 코드를 $D/S3_cit25.lean 으로 저장
lake build VerifiedJudgeKr.CIT.Donation.Rules
lake env lean "$D/S3_cit25.lean"
```

출력(원문, 종료 코드 0):

```
'VJK.CIT.Donation.cit25_entertainment' does not depend on any axioms
'VJK.CIT.Donation.cit25_statutory' does not depend on any axioms
```

### S4_cit40

```lean
import VerifiedJudgeKr.CIT.Timing.Rules
namespace VJK.CIT.Timing
-- 합성 세계: 1990년 인도, 1992년 분쟁 판결 확정. 1990 사업연도 과세 처분
theorem cit40_conflict : ∃ w : World, Upheld w ∧ Struck w := by
  let w : World := { World.base with yStart := some 19900101, yEnd := some 19901231, item := .goods, delivered := some 19900601, litigationFinal := some 19921009, disputeReasonable := True }
  refine ⟨w, Or.inl ⟨rfl, 19900601, .goods _ rfl rfl, 19900101, 19901231, rfl, rfl, by decide, by decide⟩,
    Or.inl ⟨rfl, Or.inl ⟨19921009, .disputed _ rfl trivial, Or.inr ⟨19901231, rfl, by decide⟩⟩⟩⟩
#print axioms cit40_conflict
end VJK.CIT.Timing
```

명령:

```sh
source "/Users/ranolp/Library/Application Support/rhobot/code/cache/vjk/env.sh"
D=$(mktemp -d "$TMPDIR/vjk.XXXXXX")   # 아래 코드를 $D/S4_cit40.lean 으로 저장
lake build VerifiedJudgeKr.CIT.Timing.Rules
lake env lean "$D/S4_cit40.lean"
```

출력(원문, 종료 코드 0):

```
'VJK.CIT.Timing.cit40_conflict' does not depend on any axioms
```

### S5_copyright

```lean
import VerifiedJudgeKr.Copyright.Rules
namespace VJK.Copyright.Ledger
-- 일반 함의: 침해 요건이 모두 서도 면책 갈래 하나가 서면 둘 다 나온다
theorem copyright_both (w : World) (h : Infringes w) (hc : w.copyMadeWithHolderPermission)
    (hb : w.usedBeyondUseTerms) : Infringes w ∧ NotInfringes w := ⟨h, .termsBreachOnly hc hb⟩
#print axioms copyright_both
end VJK.Copyright.Ledger
```

명령:

```sh
source "/Users/ranolp/Library/Application Support/rhobot/code/cache/vjk/env.sh"
D=$(mktemp -d "$TMPDIR/vjk.XXXXXX")   # 아래 코드를 $D/S5_copyright.lean 으로 저장
lake build VerifiedJudgeKr.Copyright.Rules
lake env lean "$D/S5_copyright.lean"
```

출력(원문, 종료 코드 0):

```
'VJK.Copyright.Ledger.copyright_both' does not depend on any axioms
```


## 확인하지 못한 것

- pit39 R6의 구 시행령 제57조 제4항 제7호는 다시 읽지 않았다.
- R1~R5의 조문은 위에 적은 판(버전)만 읽었다. 사건별 사업연도의 정확한 판과 부칙은 대조하지 않았다. R2·R3은 1997. 11. 29. 판 시행령 제94조의2이고 2010두7796의 사업연도(2003)의 판은 읽지 않았다.
- 반대 증명이 안 나온 영역의 조문은 이번에 읽지 않았다. 규칙이 조문보다 넓어도 대장 전제에 걸리지 않으면 이 방법은 못 잡는다. 규칙과 조문을 갈래마다 대조한 것이 아니다.
- 합친 전제 시험의 시간 초과(cit40 34, nts14 16, cit93 11, cit67 4, gift48·copyright 각 1)는 시험하지 못한 것이다.
- "(마) 다른 화제"로 분류한 적중(특히 부정 목표와 합친 전제의 적중)은 묶음 단위 판단이다. 건마다 판결을 읽지 않았다.
- copyright의 1개 명령은 한도를 올려도 오류였다.
- `ledger_guide.md`와 지시가 어긋난 점: 가이드는 `/home/user/...` 경로와 "git 명령은 실행하지 않는다"(판결 이전 작업자용)를 적는다. 이번 작업 지시(영역별 커밋)를 따랐다.

## 사람이 정할 것

- cit67: 법원이 "유보"라고 본 사정을 지지 목표의 부정 조건으로 넣을지, 지지 목표를 "원칙" 술어로 두고 예외와 합친 것만 목표로 쓸지. 전자는 반대 증명이 사라지지만 판단 전제가 늘고, 후자는 `rules.json`의 목표를 바꿔야 한다.
- gift38·cit28: 옮기지 않은 근거를 참(`Lawful`)이나 거짓(`otherListed`)으로 닫을지, 미정 입력으로 둘지. 닫으면 규칙이 짧지만 모르는 근거에서 결론이 나오고, 열면 해당 쟁점은 판단 전제 없이는 미증명이다.
