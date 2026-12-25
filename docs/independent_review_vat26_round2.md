# vat26 규칙 2차 고침의 독립 검토 (`7e6a78d6..965e1857`)

검토자는 그 고침을 한 사람이 아니다. 판정은 에이전트의 것이고 사람 검토 전이다. 규칙과 대장은 고치지 않았다. **틀림 1건**(2번의 공급일 대체 갈래).

## 판정

| 항목 | 판정 | 근거 |
|---|---|---|
| 1. `CoreFinance`의 보험회사 제공 요건 | 맞음 | 제17460호가 고친 시행령 §33①10은 보험회사에 제공하는 손해사정·보험계리·조사·보고 용역을 보험업에 넣는다. 부칙 §1은 2002. 1. 1. 시행, §3④는 §33①10을 시행 후 제공이 개시되는 분부터 적용한다. 규칙은 그중 조사 용역만 담는다(주석에 적힘) |
| 2-가. 부칙이 다섯 용역에 걸리는가 | 맞음 | 제15973호 부칙 §4는 §35 1호·2호(아목 제외)를, 제17460호 부칙 §3④는 §33①10과 §35 1호(타)를 '제공이 개시되는 분'부터 적용한다. `CoreFinance`는 뒤의 것, 나머지 넷은 앞의 것이다. 넷 각각이 어느 목인지는 1998. 12. 31. 삭제된 §35 2호 (나)·(다)를 본 정도이고 목별 대응은 다 확인 못 함 |
| 2-나. 개시일이 없으면 공급일로 가르는 것 | **틀림** | 개시는 공급보다 늦지 않으므로 '공급 < 기준일이면 개시 < 기준일'만 따라 나온다. 반대 방향은 아니다. 1999-03-01 공급·개시일 미상에 `¬ TechServiceExempt`(r1)가 서는데 1998년 개시면 면세다(r1′). 2002-03-01 공급·개시일 미상에 `CoreFinance`(r2)가 서는데 2001년 개시면 아니다(r2′) |
| 3. (타)목 `PerformancePayService`·`employsWorkers` | 맞음(날짜 갈래는 2-나) | 개인, 물적시설 없음, 근로자 미고용, 독립, 일의 성과에 따른 수당 요건이 모두 있다. 2002. 1. 1. 개시분부터이고 2004년 판의 (파)목 문구가 같다 |
| 3. 공백 기간 | 맞음 | 종전 (타)목은 1990. 12. 31. 제13199호로 삭제되고 부칙 ②가 시행 후 개시 과세기간부터 적용한다. 1991. 1. 1.~2001. 12. 31.이 공백이다 |
| 4. `IncidentalExempt`에서 수입 재화 제외 | 맞음 | 법 §12③(1998년 판)은 제1항의 면세되는 재화·용역 **공급**에 부수되는 공급만 포함시킨다. 수입 면세는 제2항이다 |
| 5. 89누5201 `serviceStartDate < 1999` | 맞음 | 원심 인정에 '그해 12.1.부터 … 기술용역을 제공'(1982년)이 있다 |
| 5. 95누9877 | 맞음 | '1989.5.1.부터 … 기계설계용역을 제공한 사실을 인정' |
| 5. 98두1192 `serviceStartDate < 2002` | 맞음 | 원심 인정에 '1990년말경부터 … 조사의 용역 … 을 제공'이 있다. 모델의 1990. 12. 31.은 대신 넣은 값이다 |
| 5. 85누998 `serviceStartDate = none` | 애매 | 개시일이 판결에 없다는 것은 문서에 대한 말이지 법원이 인정한 사실이 아니다. 지급일 1983·1984를 `supplyDate`로 쓰므로 결론은 흔들리지 않아 보인다. 이 전제 없이는 개시일이 임의인 세계가 남는다 |
| 5. 89누4123-1·2001두9370-1의 날짜 가정 | 맞음 | 부분 증명의 가정절을 `StartDate`로 바꾼 것이라 판결 문장을 새로 주장하지 않는다. 가정이 남으므로 부분 증명이다 |

## 2-나 고칠 방법

기준일 전 갈래는 `개시일 < D`이거나 `개시일 미상 ∧ 공급일 < D`일 때 서게 하고, `개시일 미상 ∧ 공급일 ≥ D`에는 불투명한 평가 술어를 두어 긍정도 부정도 전제 없이 나오지 않게 한다. 기준일 뒤 갈래(`CoreFinance`, `PerformancePayService`)는 `개시일 ≥ D`이거나 `개시일 미상 ∧ 그 평가 술어`로 한다. `StartDate`를 쓰는 여섯 규칙 모두에 해당한다(반례를 컴파일한 것은 `TechServiceExempt`와 `CoreFinance`, 나머지는 같은 구조라는 판단). **내려갈 증명: 확인한 범위에서 없음.** 사건 파일에서 개시일 미상으로 기준일 뒤 긍정을 증명하는 곳을 찾지 못했다(grep). 85누998은 공급일이 1999년 전이라 남는다.

## 참고(이번 고침 밖)

1990. 12. 1. 판의 종전 (타)목은 '일시적으로' 받는 대가를 말하는데 `OccasionalService`에는 그 요건이 없다. 한 판만 봤으므로 다른 판 대조가 필요하다.

## pit17의 1975~1979·1991~1994 조건(세기만 함)

재평가적립금 제외에 전입 시기 조건(1975~1979 전입분 제외 안 함, 1991~1994는 지정 법인만)을 넣으면:
- **상태가 바뀔 수 있는 쟁점 2건:** 90누2154-1(1974. 4.~1980. 12. 취득), 92누4116-2(전입일 미상). 전입 시기를 인정한 문장이 없어 내려간다.
- 전제만 더하면 남는 쟁점 2건: 91누9886-1(1982년 전입), 91누9916-1(1988년 전입).
- 1991~1994 조건으로 바뀌는 증명은 없다. 앞 시행일 대조 문서와 사건 전제를 보고 센 것이며 컴파일하지 않았다.

## 코드와 출력

`git archive 965e1857`로 `Basic`과 `VAT/Exempt/Rules`를 꺼내 `lean -o`로 컴파일하고(exit 0) 실행했다.

```lean
-- R.lean (965e1857)
import VerifiedJudgeKr.VAT.Exempt.Rules
open VJK VJK.VAT.Exempt

/-- 개시일 미상, 공급 1999-03-01: 개시가 1998년일 수 있는데 `¬ TechServiceExempt`. -/
def u : World := { World.base with activity := .facilityInspection, highTechApplied := True, supplyDate := some 19990301 }
theorem r1 : ¬ TechServiceExempt u := by
  rintro ⟨_, _, d, hd, hl⟩; have e : (19990301 : Nat) = d := Option.some.inj hd
  subst e; exact absurd hl (by decide)
theorem r1' : TechServiceExempt { u with serviceStartDate := some 19980601 } :=
  ⟨rfl, trivial, 19980601, rfl, by decide⟩

/-- 개시일 미상, 공급 2002-03-01: 개시가 2001년일 수 있는데 보험조사용역이 `CoreFinance`. -/
def v : World := { World.base with activity := .insuranceInvestigation, providedToInsurer := some true, supplyDate := some 20020301 }
theorem r2 : CoreFinance v := Or.inr (Or.inr (Or.inr ⟨rfl, rfl, 20020301, rfl, by decide⟩))
theorem r2' : ¬ CoreFinance { v with serviceStartDate := some 20010601 } := by
  rintro (h | h | h | ⟨_, _, d, hd, hl⟩)
  · simp [v] at h
  · simp [v] at h
  · simp [v] at h
  · have e : (20010601 : Nat) = d := Option.some.inj hd
    subst e; exact absurd hl (by decide)

#print axioms r1
#print axioms r1'
#print axioms r2
#print axioms r2'
```

```text
R exit=0
'r1' does not depend on any axioms
'r1'' does not depend on any axioms
'r2' does not depend on any axioms
'r2'' depends on axioms: [propext]
```

## 하지 않은 것

사건 파일 컴파일, 대장에서 Lean 다시 생성, `QualifiedTechBusiness` 등 네 규칙의 목별 대응 전수 확인, 89누4123·2001두9370 판결문 재독, 전체 `lake build`.

## 고친 결과

위 '틀림'(2-나)을 고쳤다. 위 판정 표는 고치기 전의 기록이다.

- `StartDate`를 없애고 `StartedBefore1999`·`StartedFrom2002`를 두었다. 공급일이 기준일 전이면 개시도 그 전이라는 방향만 쓴다. 개시일이 없고 공급일로 정해지지 않으면 평가 술어 `unknownStartBefore1999`·`unknownStartFrom2002`에 맡긴다.
- 고치기 전: `lake env lean docs/vat26_repro/before.lean` exit 0. n1~n4(네 규칙의 부정), p5·p6(두 규칙의 긍정) 모두 공리 없이 선다.
- 고친 뒤: 같은 파일 exit 1, 오류 8줄, 여섯 정리 모두 `[sorryAx]`. `vat26_repro/after.lean` exit 0: 여섯 규칙 모두 평가 술어가 참이면 서고 거짓이면 부정이 선다(공리는 `propext`뿐이거나 없음). 그래서 사실만으로는 어느 쪽도 증명되지 않는다.
- 사건 파일: `lake env lean`으로 89개를 모두 돌려 실패 0, `sorry` 출력 0.
- 증명 수: 증명 39, 미증명 60, 부분 증명 30으로 그대로다. 내려간 증명은 없다. 전제·가정절을 고친 것은 85누998, 89누4123-1, 89누5201, 95누9877, 98두1192, 2001두9370-1이다.
- 85누998: `serviceStartDate = none` 전제를 지웠다. 공급일 전제만으로 선다(holdout 사용 문장 92→91).
- `rules.json`, `rules_notes.md`, `README.md`를 맞추고, 바뀐 여섯 사건은 대장에서 `scripts/ledger/build.py`로 다시 생성했다.

### `OccasionalService`의 '일시적으로': 넣지 않는다

- 1977. 6. 29. 판부터 1990. 12. 1. 판까지의 (타)목에 이 말이 있고 1990. 12. 31. 판에서 목이 삭제된다(1991년 전 판 27개를 봄. 1976. 12. 31. 판에는 목이 없다).
- 82누111, 87누416, 87누617은 '일시적'이 성취한 한 가지 일의 성과에 대응해 일회적 대가를 지급한다는 뜻이고 계속해서 받아도 해당한다고 판시한다. 규칙의 `payPerResult`가 이 뜻을 담는다. 별도 요건은 필요 없다. 앞 '참고'의 관찰은 이 판시를 보지 못한 것이었다.
- 시험으로 별도 전제를 요건에 넣으면 그 세 사건의 증명이 컴파일되지 않는다.

### 하지 않은 것

전체 `lake build`, 다른 영역 컴파일, 89누4123·2001두9370 판결문 재독, 새 평가 술어를 판결이 말하는 사건이 있는지의 전수 확인.
