# cit67·cit28 독립 검토 (기준 e2837b5f)

검토자는 앞 수정의 작성자가 아니다. 판정은 에이전트의 것이고 사람 검토 전이다. 설명하지 않은 원문은 `docs/<영역>/ledger/<사건번호>.json`의 문장 번호로 가리킨다.

## 결과

| 영역 | 70c28791 | e2837b5f | 검토 뒤 |
|---|---|---|---|
| cit67 증명 | 29 | 27 | 27 |
| cit28 증명 | 19 | 19 | 18 |

- 법원과 반대로 바뀐 결론은 없다.
- 내려간 증명: **96누3821-1**. 원고가 다툰 사용제한 예외(취득 전 도로 지적고시)가 목표에 없었고, 배척할 취득일·고시일이 판결문에 없다. 취득 전 고시는 원고 주장을 전제로 한 가정 판단(s82)뿐이다. `¬ directlyUsed ∧ GraceOver`만 부분 증명한다.
- 내용이 줄어든 부분 증명: **2007두20959-1** (`Outflowed ∧ Insider` → `Insider`). 다툰 회수 전제를 뺀 사외유출이었다.
- 목표를 강화해 다시 증명한 것:

| 쟁점 | 더한 목표 | 전제 |
|---|---|---|
| 2013두12324-1 | `¬ justified`, `¬ DemolitionExempt` (규칙 신설) | b85, b81 판단, b9·b40 사실 |

2013두12324-1의 `¬ Restricted`는 뒤에 병합한 da12b102 계열에서 날짜 비교 대신 취득 목적 판단 전제 a4(`¬ blocksPurpose`, s12, s13 수긍)로 바뀌었다.
| 2000두4989-1 | `Held` | s9 판단(s10 수긍) |
| 97누7219-1, 97누1280-1 | `¬ JustifiedExcuse` | 사업연도에서 계산 |
| 99두3324-3 | `¬ Voided` | s18 (1995년 귀속) |
| 2005두8030-2 | `¬ ReplacedRep` (술어 신설) | s41 판단 |

- 되살린 것: **2009두2887-2** 부분 증명.

"다툰 요건 자체를 법원 판단으로 채운" 전제는 2000두4989-1 a1, 2013두12324-1 a4·a6, 2005두8030-2 a1, 2009두2887-2 a1·a2다. 상태 기준은 사용자가 정한다.

## 1부: 앞 작업의 규칙 변경

### R2 (`¬ EmployeeRetention`, 실질 경영자 제외): 유지
- 2002두9254의 피용자 예외를 본문에 건 것은 필요하다. 그 판결의 전제에서 `ActualChargeable`이나 `Chargeable`이 나오면 법원과 반대다.
- `RealManager`를 예외에서 뺀 근거: 99두3324 s14는 "대표이사 또는 실질적 경영자 등의 횡령"을 지출 자체로 사외유출이라 한다. 2002두9254는 대표이사·실질적 경영자와 피용자를 나누고, "대표이사의 직위에 있는 자라 하더라도 실질상 피용자의 지위"인 경우를 피용자에 넣는다.
- 한계: "실질적 경영자는 피용자일 수 없다"고 직접 말한 판결은 읽은 범위에서 확인 못 했다. 근거는 문언의 구별이다.

### R3 (장부 갈래 `¬ retained`, 가수금 `¬ nominalDebt`): 유지
- 2000두3726은 매출누락·가수금에 대해 "특별한 사정이 없는 한" 사외유출이라 하고, 가수금에는 "명목만의 가공채무라는 등의 특별한 사정"을 든다. `¬ nominalDebt`는 문언 그대로다.
- 가공비용·부외부채로 넓힌 것은 98두16347(매출액 미기재·가공비용), 98두7350의 같은 꼴 법리가 받친다.
- 가공 매입세액(2007두1439)과 출처 불명 자산에는 "특별한 사정" 문언을 확인 못 했다. 같은 장부 갈래라는 유추다.

### R5 (`otherListed => otherListedMet`): 맞다
- 1997. 3. 29. 시행규칙(legalize-kr e04b8cf685b) 제18조 ③에서 옮긴 호는 1(미사용), 2(기준면적), 4(임야), 6(골프장), 9(휴양시설업), 12(매매용)이다. 3(주차장), 5, 7, 8, 10, 11, 13~24와 ㉑의 호는 옮기지 않았다.
- 옮기지 않은 호를 `False`로 두면 `¬ RealtyTarget`이 증명되어 반대 결론이 나온다. 정해지지 않은 `Prop`이 맞다. 이 변경에 기대는 증명은 없다(해당 쟁점은 모두 미증명).
- 참고: ㉑의 임대전용·자가용주차장은 차입금 과다 법인(법 제18조의3 ②3) 유형이라 ③의 업무무관과 근거가 다르다.

### 내려간 증명·약해진 증명
- **95누9365-1: 내림 유지.** 원문 전체에 피용자 지위를 부정하거나 묵인·포기를 다룬 구절이 없다. "애당초 회수를 전제로 하여 이루어진 것이 아니어서 … 지출 자체로서 사외유출"은 결론 쪽 문장이라 전제로 받지 않는다. 다만 이 예외는 **당사자가 다투지 않은 것**인데도 부정해야 해서 내려간다(아래 사람이 정할 것 3).
- **2007두1439-2: 내림 유지.** 다툼은 매입세액이 소득처분 대상에서 빠지는지라는 법리였고, `retained` 사정이 없다는 구절이 없다(s66·s67). 사외유출 판단을 전제로 받으면 순환이다. 95누9365-1과 같은 설계 문제가 있다.
- **2009두2887-2: 근거가 있어 되살렸다.** s17 "이를 사실상 묵인 또는 추인한 것으로 봄이 타당"이 `waived`다. `Outflowed ∧ Insider ∧ ¬ RecoveryPremised`를 부분 증명한다. 상태는 미증명으로 두었다. 같은 전제면 `Chargeable ∧ ¬ RecoveryPremised`도 증명될 것으로 보이지만(반대 결론 시험의 모델에서 성립), 핵심 다툼인 동일시를 판단 전제로 채우는 것이라 올리지 않았다.
- **2000두3726-1의 `¬ retained`: 갈린다. 유지.**
  - 순환 쪽: 인용문(s9)은 "벌써 사외로 유출되어 소외인에게 귀속"이라는 결론과 같은 문장이고 납세의무라는 결과를 말한다.
  - 유지 쪽: 인용 구절은 원심이 든 사정(사업 사용, 사후 상계)이 유출을 뒤집지 못한다는 중간 판단이고, 유출 결론 자체를 받은 것은 아니다.

## 2부: 증명된 쟁점별 판정

"유지"는 다툰 예외가 규칙·목표에 있거나 다툰 예외가 없다는 뜻이다. "표시"는 상태는 그대로이나 사람이 볼 점이 있다.

### cit67 (27)
| 쟁점 | 판정 |
|---|---|
| 2000두3726-1 | 표시: `¬ retained` 순환 여부(위). `nominalDebt`는 규칙에 있음 |
| 2001두2560-2 | 표시: 다툼은 매출누락·귀속. 개인 사용은 원심이 인정한 진술 내용에 기댄다 |
| 2003두1059-1 | 유지: 회사 사업에 쓴 것(`CompanyUse`) |
| 2003두1059-3 | 표시: 다툰 고가 매입을 판단 전제 `overpriced`로 채움 |
| 2005두5666-2 | 표시: 다툰 "대가 없는 취득"이 법원 판단 구절의 사실 전제 |
| 2005두8030-1 | 유지: 명목상 대표 다툼이 목표의 `performed`에 있음 |
| 2005두8030-2 | 고침: `¬ ReplacedRep` |
| 2012두25248-1 | 유지 |
| 2024두37008-1 | 표시: 다툰 교환이익을 판단 전제 `¬ exchangeGain`으로 채움 |
| 79누322-1 | 표시: "정지 중에도 사실상 대표자" 주장은 "근거 없다"로 배척됨(s11). 정지만으로 `Excluded`인 규칙과 맞아 목표에 더하지 않음 |
| 84누81-1 | 유지 |
| 87누1238-1 | 유지 |
| 89누2233-1 | 표시: 지분대여 약정·타인 귀속 주장 배척은 사실인정 문제. `retained`는 개인사용 갈래에 없음(사람이 정할 것 2) |
| 89누8231-1 | 유지: 다툰 특별손실 공제가 목표의 계산식에 있음 |
| 90누6163-1 | 표시: 귀속자가 사외 법인이라는 것은 다툰 점에 대한 법원 구절 |
| 90누7289-2 | 유지 |
| 92누3120-1 | 표시: 관리인의 "특별한 사정" 예외는 목표에 없으나 이 판결문에는 그 다툼이 보이지 않음 |
| 92누4987-1 | 유지 |
| 92누6747-1 | 유지 |
| 93누1176-1 | 유지 |
| 96누14227-1 | 유지 |
| 97누4456-2 | 유지: 사업 사용 주장·입증 없음, 사후 반환은 영향 없음 |
| 98두16347-1 | 유지: 다툰 금액 범위는 모델 밖 |
| 98두16682-2 | 유지 |
| 98두7350-1 | 유지 |
| 99두3324-2 | 유지: 현실귀속 과세라 인정상여 위헌 항변과 무관(s18) |
| 99두3324-3 | 고침: `¬ Voided` |

부분 증명: 2007두20959-1 줄임, 2009두2887-2 되살림.

### cit28 (e2837b5f의 19 중 18 증명)
| 쟁점 | 판정 |
|---|---|
| 2000두4989-1 | 고침: `Held` |
| 2006두11224-1 | 유지: "우회 대여" 주장은 담보 제공은 대여가 아니라는 법리로 배척 |
| 2006두19037-1 | 유지 |
| 2007두20867-1 | 유지: 다툰 수신자금 여부를 발행 방식 사실로 가림 |
| 2013두12324-1 | 고침: 정당한 사유, 건축물 철거 제외. 표시: 다툰 사용제한을 판단 전제 `¬ blocksPurpose`로 채움 |
| 2013두12645-1 | 표시: 다툰 고유목적 대여를 판단 전제 `ownPurpose`로 채움 |
| 2014두43301-2 | 표시: 다툰 사택 여부가 법원의 성격 판단 구절(`officerHousing`) |
| 2017두56827-2 | 표시: 위와 같음 |
| 92누12131-1 | 유지 |
| 92누5416-1 | 유지: 영업비용 전액 손금 주장은 법리로 배척 |
| 94누3889-1 | 유지 |
| 95누1026-1 | 표시: 사용 목적을 막았는지를 판단 전제로 채움. 신청 미비·나머지 토지 주장은 배척 |
| 96누17011-1 | 표시: 신고서식에 따른 제외 주장은 법리로 배척 |
| 96누3821-1 | **내림** |
| 96누3906-3 | 유지: 공사 중단 여부가 규칙에 있음 |
| 97누1280-1 | 고침: `¬ JustifiedExcuse` |
| 97누7219-1 | 고침: `¬ JustifiedExcuse` |
| 99두11738-1 | 유지 |
| 99두4310-2 | 유지 |

부분 증명: 2000두4873-1, 2004두8170-1, 91누8302-2는 그대로. 96누3821-1 새로 추가.

## 바꾼 규칙
- cit28 `DemolitionExempt`: 연혁과 규칙이 담는 방식은 `docs/cit28/rules_notes.md`. 해석(처음부터 예정한 철거 제외)은 2013두12324 판시 [2]이고 같은 사건의 법리다.
- cit67 `ReplacedRep`: 시행령 제106조 ①1호 단서 괄호(2000년 말 조문 0843616461b에서 확인).

## 사람이 정할 것

규칙은 바꾸지 않았다. 아래 수는 임시 사본에서 Rules만 바꿔 cit67 판결 64개를 컴파일한 결과다. 열거한 쟁점에는 새 조건을 채울 전제가 없다.

### 1. 회수 전제(`willIdentified` 아님)가 횡령 유출을 막아야 하는가
| 거는 곳 | 내려가는 증명 |
|---|---|
| `Outflowed` 횡령 갈래 | 1: 99두3324-3 |
| 위 + `ActualChargeable` | 2: 99두3324-2, -3 |

2009두2887-2 부분 증명은 `willIdentified` 전제가 있어 유지할 수 있다.
- 막는 쪽: 2007두20959·2009두2887의 법리는 의사를 동일시할 수 없는 특별한 사정이 있으면 지출 시점의 사외유출이 아니라고 본다. 2009두2887의 원심은 그래서 유출을 부정했다(파기됨).
- 안 막는 쪽: 같은 법리는 그 사정을 주장하는 자가 증명하라고 한다. 99두3324 s14는 조건 없이 "지출 자체로서 이미 사외유출"이라 한다.

### 2. `retained`를 횡령·개인사용 갈래에도 걸 것인가
| 거는 곳 | 내려가는 증명 |
|---|---|
| `Outflowed` 두 갈래 | 2: 89누2233-1, 99두3324-3 |
| 위 + `ActualChargeable` | 7: 2001두2560-2, 89누2233-1, 97누4456-2, 98두16347-1, 98두7350-1, 99두3324-2, -3 |

두 경우 모두 2009두2887-2 부분 증명도 내려간다.
- 거는 쪽: 97누4456·98두7350·98두16347은 사외유출 귀속금이 "특별한 사정이 없는 한" 근로소득이라 한다.
- 안 거는 쪽: 2010두7796류의 "회수한 것은 유보"는 가공경비 장부 처리의 사안이고, 횡령·개인사용은 99두3324·95누9365가 "사후 환원은 이미 성립한 납세의무에 영향이 없다"고 한다.

### 3. 다투지 않은 예외까지 부정을 증명해야 하는가
95누9365-1과 2007두1439-2는 당사자가 다투지 않은 예외(피용자, `retained`)의 부정 전제가 없어 내려가 있다.
- 지금처럼: 판결에 없는 전제로 증명하지 않는다.
- 되살리는 쪽: "특별한 사정"은 주장자가 증명하므로(2000두3726), 주장이 없으면 없는 것으로 볼 수 있다. 이러려면 "다투지 않음"을 전제로 받는 방식을 따로 정해야 한다.

### 4. 상태 기준
다툰 요건 자체를 법원 판단으로 채운 증명(위 "결과" 끝의 목록과 2부의 "표시")을 증명으로 셀지.

## 반대 결론 시험

시험은 사건 모듈을 import한다. `lake env lean`은 import를 다시 빌드하지 않으므로 먼저 그 모듈을 `lake build`한다.
바뀐 규칙마다 파일 하나다. 인정사실·판단 전제와 법원 결론을 함께 만족하는 세계를 만들면 반대 결론은 증명할 수 없다(Lean이 건전하므로 양쪽이 함께 증명되지도 않는다). 전제를 빼거나 값을 바꾼 세계에서 결론이 깨지면 그 전제가 일을 한다. `import` 대상 모듈을 `lake build`한 뒤 `lake env lean <파일>`로 돌렸다. 정리마다 `#print axioms`를 찍는다(`sorryAx`가 없어야 통과).

### R2: 피용자 예외와 실질 경영자
```lean
import VerifiedJudgeKr.CIT.Disposition.Cases.C2002Du9254
import VerifiedJudgeKr.CIT.Disposition.Cases.C99Du3324
open VJK.CIT.Disposition VJK.CIT.Disposition.Cases

-- 2002두9254 (법원: 과세 아님). 전제에서 법원 결론은 늘 성립하고, 반대 결론(과세)은 증명할 수 없다
open C2002Du9254.I1 in
theorem r2_2002_court (w : World) (hf : Findings w) (ha : Assessments w) : EmployeeRetention w :=
  ⟨hf.f2, ha.a1, ha.a2, fun h => by rw [RealManager, hf.f1] at h; simp at h⟩
open C2002Du9254.I1 in
theorem r2_2002_opposite_unprovable : ∃ w, Findings w ∧ Assessments w ∧ ¬ Chargeable w ∧ ¬ ActualChargeable w := by
  refine ⟨model, consistent.1, consistent.2, ?_, ?_⟩ <;>
    simp [Chargeable, ActualChargeable, Outflowed, BookingOutflow, EmployeeRetention, RealManager, Insider, Representative, model, World.base]

-- 99두3324 (법원: 과세). 실질 경영자는 예외에 들지 않고, 반대 결론(¬ ActualChargeable)은 증명할 수 없다
open C99Du3324.I2 in
theorem r2_99_no_exception (w : World) (hf : Findings w) : ¬ EmployeeRetention w :=
  fun h => h.2.2.2 ⟨hf.f1, hf.f2⟩
open C99Du3324.I2 in
theorem r2_99_opposite_unprovable : ∃ w, Findings w ∧ w.employeeInSubstance ∧ ActualChargeable w := by
  refine ⟨{ model with employeeInSubstance := True }, { consistent with }, trivial, ?_⟩
  simp [ActualChargeable, Insider, EmployeeRetention, RealManager, model, World.base]

#print axioms r2_2002_court
#print axioms r2_2002_opposite_unprovable
#print axioms r2_99_no_exception
#print axioms r2_99_opposite_unprovable
```
출력:
```
$ lake env lean R2.lean
'r2_2002_court' depends on axioms: [propext]
'r2_2002_opposite_unprovable' depends on axioms: [propext]
'r2_99_no_exception' does not depend on any axioms
'r2_99_opposite_unprovable' depends on axioms: [propext]
exit 0
```

### R3: `¬ retained`, `¬ nominalDebt`
```lean
import VerifiedJudgeKr.CIT.Disposition.Cases.C2000Du3726
open VJK.CIT.Disposition VJK.CIT.Disposition.Cases.C2000Du3726.I1

-- 2000두3726 (법원: 사외유출). 반대 결론 ¬ Outflowed는 증명할 수 없다
theorem r3_opposite_unprovable : ∃ w, Findings w ∧ Assessments w ∧ Outflowed w :=
  ⟨model, consistent.1, consistent.2, holding model consistent.1 consistent.2⟩
-- 반대 결론(명목 채무라 유보)은 판단 전제에서 배척된다
theorem r3_no_retention (w : World) (ha : Assessments w) : ¬ NominalDebtRetention w := fun h => ha.a1 h.2
-- 두 조건이 각각 일을 한다: 하나만 참이어도 유출이 아닌 세계가 있다
theorem r3_nominalDebt_blocks : ∃ w, Findings w ∧ ¬ w.retained ∧ ¬ Outflowed w := by
  refine ⟨{ model with nominalDebt := True, retained := False }, { consistent.1 with }, id, ?_⟩
  simp [Outflowed, BookingOutflow, model, World.base]
theorem r3_retained_blocks : ∃ w, Findings w ∧ ¬ w.nominalDebt ∧ ¬ Outflowed w := by
  refine ⟨{ model with nominalDebt := False, retained := True }, { consistent.1 with }, id, ?_⟩
  simp [Outflowed, BookingOutflow, model, World.base]

#print axioms r3_opposite_unprovable
#print axioms r3_no_retention
#print axioms r3_nominalDebt_blocks
#print axioms r3_retained_blocks
```
출력:
```
$ lake env lean R3.lean
'r3_opposite_unprovable' depends on axioms: [propext]
'r3_no_retention' does not depend on any axioms
'r3_nominalDebt_blocks' depends on axioms: [propext]
'r3_retained_blocks' depends on axioms: [propext]
exit 0
```

### R5: `otherListedMet`
```lean
import VerifiedJudgeKr.CIT.Interest.Cases.C2007Du18017
import VerifiedJudgeKr.CIT.Interest.Cases.C97Nu4036
import VerifiedJudgeKr.CIT.Interest.Cases.C98Du2539
import VerifiedJudgeKr.CIT.Interest.Cases.C99Du3379
open VJK.CIT.Interest VJK.CIT.Interest.Cases

-- otherListed의 요건 P에 결론이 그대로 달려 있다
theorem r5_iff (P : Prop) : RealtyTarget { World.base with ground := .otherListed, otherListedMet := P } ↔ P := by
  simp [RealtyTarget, RealtyBody, Held, NotYetAcquired, AcquiredOn, Restricted, JustifiedExcuse, MandatoryArea, ConstructionAsUse, DemolitionExempt, World.base]

-- 2007두18017-1, 법원: 대상. 그 사건의 인정사실에서 RealtyTarget도 ¬ RealtyTarget도 증명할 수 없다
open C2007Du18017.I1 in
theorem r5_C2007Du18017_I1 : (∃ w, Findings w ∧ RealtyTarget w) ∧ (∃ w, Findings w ∧ ¬ RealtyTarget w) :=
  ⟨⟨{ World.base with ground := .otherListed, otherListedMet := True }, ⟨rfl⟩, (r5_iff True).2 trivial⟩,
   ⟨{ World.base with ground := .otherListed, otherListedMet := False }, ⟨rfl⟩, fun h => (r5_iff False).1 h⟩⟩

-- 97누4036-1, 법원: 대상. 그 사건의 인정사실에서 RealtyTarget도 ¬ RealtyTarget도 증명할 수 없다
open C97Nu4036.I1 in
theorem r5_C97Nu4036_I1 : (∃ w, Findings w ∧ RealtyTarget w) ∧ (∃ w, Findings w ∧ ¬ RealtyTarget w) :=
  ⟨⟨{ World.base with ground := .otherListed, otherListedMet := True }, ⟨rfl⟩, (r5_iff True).2 trivial⟩,
   ⟨{ World.base with ground := .otherListed, otherListedMet := False }, ⟨rfl⟩, fun h => (r5_iff False).1 h⟩⟩

-- 97누4036-2, 법원: 대상 아님. 그 사건의 인정사실에서 RealtyTarget도 ¬ RealtyTarget도 증명할 수 없다
open C97Nu4036.I2 in
theorem r5_C97Nu4036_I2 : (∃ w, Findings w ∧ RealtyTarget w) ∧ (∃ w, Findings w ∧ ¬ RealtyTarget w) :=
  ⟨⟨{ World.base with ground := .otherListed, otherListedMet := True }, ⟨rfl⟩, (r5_iff True).2 trivial⟩,
   ⟨{ World.base with ground := .otherListed, otherListedMet := False }, ⟨rfl⟩, fun h => (r5_iff False).1 h⟩⟩

-- 98두2539-1, 법원: 대상 아님. 그 사건의 인정사실에서 RealtyTarget도 ¬ RealtyTarget도 증명할 수 없다
open C98Du2539.I1 in
theorem r5_C98Du2539_I1 : (∃ w, Findings w ∧ RealtyTarget w) ∧ (∃ w, Findings w ∧ ¬ RealtyTarget w) :=
  ⟨⟨{ World.base with ground := .otherListed, otherListedMet := True }, ⟨rfl⟩, (r5_iff True).2 trivial⟩,
   ⟨{ World.base with ground := .otherListed, otherListedMet := False }, ⟨rfl⟩, fun h => (r5_iff False).1 h⟩⟩

-- 98두2539-2, 법원: 대상. 그 사건의 인정사실에서 RealtyTarget도 ¬ RealtyTarget도 증명할 수 없다
open C98Du2539.I2 in
theorem r5_C98Du2539_I2 : (∃ w, Findings w ∧ RealtyTarget w) ∧ (∃ w, Findings w ∧ ¬ RealtyTarget w) :=
  ⟨⟨{ World.base with ground := .otherListed, otherListedMet := True }, ⟨rfl⟩, (r5_iff True).2 trivial⟩,
   ⟨{ World.base with ground := .otherListed, otherListedMet := False }, ⟨rfl⟩, fun h => (r5_iff False).1 h⟩⟩

-- 99두3379-1, 법원: 대상. 그 사건의 인정사실에서 RealtyTarget도 ¬ RealtyTarget도 증명할 수 없다
open C99Du3379.I1 in
theorem r5_C99Du3379_I1 : (∃ w, Findings w ∧ RealtyTarget w) ∧ (∃ w, Findings w ∧ ¬ RealtyTarget w) :=
  ⟨⟨{ World.base with ground := .otherListed, otherListedMet := True }, ⟨rfl⟩, (r5_iff True).2 trivial⟩,
   ⟨{ World.base with ground := .otherListed, otherListedMet := False }, ⟨rfl⟩, fun h => (r5_iff False).1 h⟩⟩

#print axioms r5_iff
#print axioms r5_C2007Du18017_I1
#print axioms r5_C97Nu4036_I1
#print axioms r5_C97Nu4036_I2
#print axioms r5_C98Du2539_I1
#print axioms r5_C98Du2539_I2
#print axioms r5_C99Du3379_I1
```
출력:
```
$ lake env lean R5.lean
'r5_iff' depends on axioms: [propext, Quot.sound]
'r5_C2007Du18017_I1' depends on axioms: [propext, Quot.sound]
'r5_C97Nu4036_I1' depends on axioms: [propext, Quot.sound]
'r5_C97Nu4036_I2' depends on axioms: [propext, Quot.sound]
'r5_C98Du2539_I1' depends on axioms: [propext, Quot.sound]
'r5_C98Du2539_I2' depends on axioms: [propext, Quot.sound]
'r5_C99Du3379_I1' depends on axioms: [propext, Quot.sound]
exit 0
```

### `DemolitionExempt` (이번 검토)

연혁 기간을 담도록 고친 현재 규칙에 대한 시험이다.

```lean
import VerifiedJudgeKr.CIT.Interest.Cases.C2013Du12324
open VJK.CIT.Interest VJK.CIT.Interest.Cases.C2013Du12324.I1

-- 2013두12324 (법원: 대상). 반대 결론 ¬ RealtyTarget은 증명할 수 없다
theorem demo_opposite_unprovable : ∃ w, Findings w ∧ Assessments w ∧ RealtyTarget w := by
  refine ⟨model, consistent.1, consistent.2, ?_⟩
  obtain ⟨hb, hr, _, hd⟩ := holding model consistent.1 consistent.2
  refine ⟨trivial, ?_, hb, hr, ?_, ?_, rfl, ?_, ?_, hd⟩
  · rintro ⟨a, h, hl⟩
    rcases h with h | h
    · obtain rfl : (20030902 : Nat) = a := Option.some.inj h
      rcases hl with ⟨e, he, _⟩ | ⟨y, hy, hlt⟩
      · cases he
      · obtain rfl : (2008 : Nat) = y := Option.some.inj hy
        exact absurd hlt (by decide)
    · cases h
  · exact fun h => h.2.1
  · rintro ⟨_, h⟩
    simp [MandatoryArea, model, World.base] at h
  · rintro ⟨_, h⟩
    simp [ConstructionAsUse, model, World.base] at h
  · rintro ⟨_, h⟩
    cases h
-- 전제에서 예외(반대 결론의 근거)는 배척된다
theorem demo_no_exemption (w : World) (ha : Assessments w) : ¬ DemolitionExempt w := fun h => h.2.1 ha.a5
-- '철거를 예정했다'가 없으면 같은 인정사실에서 반대 결론이 성립한다
theorem demo_premise_matters : ∃ w, Findings w ∧ ¬ w.demolitionForeseen ∧ ¬ RealtyTarget w := by
  refine ⟨{ model with demolitionForeseen := False }, { consistent.1 with }, id, fun h => ?_⟩
  exact h.2.2.2.2.2.2.2.2.2 ⟨rfl, id, 20031009, 2008, rfl, rfl, by decide, by decide, by decide, Or.inl (by decide)⟩

-- 연혁 경계: 1995. 6. 1. 철거, 2000 사업연도는 불투명 술어에 달린다
def w95 (p : Prop) : World :=
  { World.base with fiscalYear := some 2000, demolishedOn := some 19950601, demolitionPeriodMet := p }
theorem demo_1995_open : ¬ DemolitionExempt (w95 False) ∧ DemolitionExempt (w95 True) := by
  constructor
  · rintro ⟨_, _, d, y, hd, hy, _, _, _, h⟩
    obtain rfl : (19950601 : Nat) = d := Option.some.inj hd
    obtain rfl : (2000 : Nat) = y := Option.some.inj hy
    rcases h with h | h
    · exact absurd h (by decide)
    · exact h
  · exact ⟨rfl, id, 19950601, 2000, rfl, rfl, by decide, by decide, by decide, Or.inr trivial⟩
-- 1998. 6. 1. 철거, 1999 사업연도는 제외가 선다
theorem demo_1999_exempt :
    DemolitionExempt { World.base with fiscalYear := some 1999, demolishedOn := some 19980601 } :=
  ⟨rfl, id, 19980601, 1999, rfl, rfl, by decide, by decide, by decide, Or.inl (by decide)⟩
-- 사업연도 뒤의 철거는 제외가 아니다
theorem demo_later_not_exempt :
    ¬ DemolitionExempt { World.base with fiscalYear := some 2005, demolishedOn := some 20090601 } := by
  rintro ⟨_, _, d, y, hd, hy, _, h, _⟩
  obtain rfl : (20090601 : Nat) = d := Option.some.inj hd
  obtain rfl : (2005 : Nat) = y := Option.some.inj hy
  exact absurd h (by decide)

#print axioms demo_opposite_unprovable
#print axioms demo_no_exemption
#print axioms demo_premise_matters
#print axioms demo_1995_open
#print axioms demo_1999_exempt
#print axioms demo_later_not_exempt
```
출력:
```
$ lake env lean DemolitionExempt.lean
'demo_opposite_unprovable' depends on axioms: [propext, Quot.sound]
'demo_no_exemption' does not depend on any axioms
'demo_premise_matters' depends on axioms: [propext]
'demo_1995_open' does not depend on any axioms
'demo_1999_exempt' does not depend on any axioms
'demo_later_not_exempt' does not depend on any axioms
exit 0
```

### `ReplacedRep` (이번 검토)
```lean
import VerifiedJudgeKr.CIT.Disposition.Cases.C2005Du8030
open VJK.CIT.Disposition VJK.CIT.Disposition.Cases.C2005Du8030.I2

-- 2005두8030-2 (법원: 과세). 반대 결론 ¬ Chargeable은 증명할 수 없다
theorem rep_opposite_unprovable : ∃ w, Findings w ∧ Assessments w ∧ Chargeable w :=
  ⟨model, consistent.1, consistent.2, (holding model consistent.1 consistent.2).1⟩
-- 반대 항변(다른 임원이 대표자)은 판단 전제에서 배척된다
theorem rep_not_replaced (w : World) (ha : Assessments w) : ¬ ReplacedRep w := fun h => ha.a1 h.2
-- 판단 전제를 빼면 항변이 성립하는 세계가 있다
theorem rep_premise_matters : ∃ w, Findings w ∧ ReplacedRep w :=
  ⟨{ model with otherDeemedRep := True }, { consistent.1 with }, rfl, trivial⟩

#print axioms rep_opposite_unprovable
#print axioms rep_not_replaced
#print axioms rep_premise_matters
```
출력:
```
$ lake env lean ReplacedRep.lean
'rep_opposite_unprovable' depends on axioms: [propext]
'rep_not_replaced' does not depend on any axioms
'rep_premise_matters' depends on axioms: [propext]
exit 0
```

시험하지 않은 것: 97누7219·97누1280·2000두4989·99두3324-3은 규칙이 아니라 목표만 바뀌었다. 97누7219·97누1280은 전제를 뺀 반례를 만들지 않았다.

## 컴파일
```
$ lake build VerifiedJudgeKr.CIT.Disposition.Rules VerifiedJudgeKr.CIT.Interest.Rules
Build completed successfully.
$ 판결 파일별 lake env lean (동시 2개)
Disposition total=      64 exit0=64 fail=0
Interest total=      66 exit0=66 fail=0
```
