# vat26 개시일 갈래 고침 독립 검토 (f5d31125, fdf9880d)

검토 대상은 `1ca45a7b`(`80e8fd1e`에 `fdf9880d`를 충돌 없이 병합)이다. 고친 쪽의 설명 문서는 근거로 삼지 않았다.
규칙, 당시 조문(legalize-kr 이력), 판결문(precedent-kr)을 직접 읽었다. 규칙·대장·사건 파일은 고치지 않았다.
임시 복사본에서 `Basic`, `Rules`, vat26 사건 파일 89개를 `lean`으로 컴파일했고 89/89가 통과했다. 전체 `lake build`는 하지 않았다.

## 요약

| 항목 | 판정 |
|---|---|
| 1. 여섯 규칙의 날짜·경과조치와 방향 | 맞음 (선발행 단서 하나) |
| 2. 새 평가 술어가 통로가 되는지 | **틀림**: `evaluative` 목록에서 빠짐. 지금 받는 사건은 없음 |
| 3. 규칙과 부정, 날짜를 비운 경우 | 둘이 함께 서는 곳은 못 찾음. 날짜를 비우면 한쪽이 서는 곳 **둘 남음**(f5d31125가 만든 것은 아님) |
| 4. 85누998 증명과 대장 변경 | 맞음 |
| 5. `OccasionalService`에 '일시적으로'를 넣지 않은 이유 | 맞음 |

세 가지 틀림 모두 지금 `proved`인 쟁점의 증명을 무너뜨리지 않는다.

## 1. 날짜와 경과조치: 맞음

| 조문 | 확인한 내용 | 규칙 |
|---|---|---|
| 대통령령 제15973호(1998. 12. 31.) 부칙 제1조, 제4조 | 1999. 1. 1. 시행. 제35조 제1호·제2호의 개정규정(제2호 (아)목 제외)은 시행 후 최초로 용역의 제공이 **개시**되는 분부터 | `TechServiceExempt`, `ForeignTechExempt`, `IndividualTechService`, `QualifiedTechBusiness` |
| 같은 영의 제35조 신구 대조 | 제1호 (다)목에서 설계감독·기술지도·기술용역이 빠지고, 제2호 (나)·(다)목(기술지도사업, 기술사업·설계제도사업 등)이 삭제 | 네 규칙이 담은 용역과 일치 |
| 대통령령 제17460호(2001. 12. 31.) 부칙 제3조 제4항 | 제33조 제1항 제10호, 제35조 제1항 제1호 (타)목 등의 개정규정은 시행(2002. 1. 1.) 후 최초로 용역의 제공이 개시되는 분부터 | `CoreFinance`(보험조사), `PerformancePayService` |
| 같은 영의 신구 대조 | 제33조 제1항 제10호에 "보험회사에 제공하는 … 보험조사 및 보고용역" 추가, (타)목 신설 | 문언과 일치. 손해사정·계리는 옮기지 않았다고 규칙에 적혀 있음 |

방향: `StartedBefore1999`는 `공급일 < 1999. 1. 1.`에서 개시를 끌어내고, `StartedFrom2002`는 `공급일 < 2002. 1. 1.`이면 부정한다.
둘 다 "공급이 기준일 전이면 개시도 전"이라는 한 방향이다. 공급일이 기준일 뒤라는 것에서 개시가 뒤라고 끌어내는 곳은 없다.

단서: 당시 법 제9조 제3항은 공급시기 도래 전에 세금계산서·영수증을 교부하면 그 때를 공급시기로 본다.
`supplyDate`가 이런 의제 공급시기라면 개시보다 앞설 수 있다. 대장에서 그런 사실로 공급일을 채운 사건은 보지 못했다(읽은 것은 아래 4항의 사건들이다).

## 2. 새 평가 술어: 틀림

`Rules.lean`은 `unknownStartBefore1999`, `unknownStartFrom2002`를 `[평가]`로 적었다. 그런데 `docs/vat26/rules.json`의 `evaluative`에는 둘이 없다.
`rule_predicates`에도 없다. `[평가]` 표시는 13개이고 목록은 11개다.
`scripts/ledger/build.py`는 `evaluative ∪ rule_predicates`에 든 이름만 인정사실에서 거절한다. 따라서 `w.unknownStartFrom2002`를 판결문 사실(findings)로 적어도 걸리지 않는다.

```
w.unknownStartBefore1999 evaluative False rule_predicates False
w.unknownStartFrom2002 evaluative False rule_predicates False
w.highTechApplied evaluative True rule_predicates False
```

받으면 생기는 일(아래 파일은 `lean` 종료 코드 0, 출력은 `'VJK.VAT.Exempt.World.base' does not depend on any axioms` 한 줄):

```lean
import VerifiedJudgeKr.VAT.Exempt.Rules
open VJK VJK.VAT.Exempt
example (w : World) (h1 : w.activity = .insuranceInvestigation) (h2 : w.providedToInsurer = some true)
    (hd : w.supplyDate = none) (hs : w.serviceStartDate = none) (hu : w.unknownStartFrom2002) : CoreFinance w :=
  Or.inr (Or.inr (Or.inr ⟨h1, h2, by simp [hd], Or.inr ⟨hs, hu⟩⟩))
example (w : World) (h1 : w.activity = .facilityInspection) (h2 : w.highTechApplied)
    (hs : w.serviceStartDate = none) (hu : w.unknownStartBefore1999) : Exempt w := by
  have h : TechServiceExempt w := ⟨h1, h2, Or.inr (Or.inr ⟨hs, hu⟩)⟩
  simp [Exempt, MainExempt, h]
#print axioms World.base
```

- 결론을 통째로 이름만 바꾼 것은 아니다. 날짜 요건 하나를 대신한다. 다만 다른 요건이 사실로 채워진 사건에서는 그 하나가 결론을 정한다.
- 영향받을 수 있는 쟁점: 85누998-1, 89누4123-1, 2001두9370-1, 98두1192-1. **지금 이 술어를 전제로 받는 대장 사건은 없다**(`docs/vat26/ledger`에 `unknownStart` 0건). 증명 영향 없음.
- 감싼 술어를 가정으로 받는 곳은 둘이다. 89누4123-1의 부분 목표는 `StartedBefore1999 w`를, 2001두9370-1의 부분 목표는 `¬ StartedFrom2002 w`를 받는다.
  두 판결문에는 개시일이나 공급일을 말한 문장이 없다. 두 쟁점은 `unproved`이고 미증명 이유가 날짜가 없음을 적고 있다.

## 3. 규칙과 부정, 날짜를 비운 경우

한 사실 묶음에서 어떤 규칙과 그 부정이 함께 서는 곳은 찾지 못했다. 규칙 전부를 대상으로 증명한 것은 아니다.

### 3-1. 틀림: 공급일을 비우면 삭제된 (타)목이 선다

`OccasionalService`는 `¬ (∃ d, supplyDate = some d ∧ 19910101 ≤ d)`이다. 2003년에 개시한 용역이라도 공급일이 비면 면세가 선다.
삭제 영(대통령령 제13199호) 부칙 ②는 공급 기준이므로 1991년 경계 자체는 맞다. 개시일이 1991년 이후로 알려진 경우를 보지 않는 것이 문제다.
규칙 주석은 "공급일이 1991년 이후로 알려진 경우만 뺀다"고 밝혀 둔 선택이다. f5d31125의 새 갈래처럼 모르면 어느 쪽도 서지 않게 하는 방식과는 다르다.

- 영향받는 쟁점: `proved`인 2001두9745-1, 82누312-1은 다른 요건(법인, 물적시설)으로 `¬ PersonalService`를 보여 영향이 없다.
  (타)목이 면세 쪽 쟁점인 82누111-1, 87누416-1, 87누617-1은 모두 1991년 전 판결이고 `unproved`다.

### 3-2. 틀림: 공급일을 비우면 주차장운영업은 부정이 선다

`AgentBodyExempt`는 주차장운영이면 `공급일 < 2006. 7. 1.`을 요구한다. 공급일이 비면 `¬ AgentBodyExempt`가 증명된다.
2006년 전 공급일 수도 있는데 과세 쪽이 선다.

- 영향받는 쟁점: 2010두3527-2(`proved`)는 공급일 사실(2006. 7. 1. 이후)을 쓰므로 영향 없다.

### 컴파일 (3-1, 3-2, 3-3)

`lean` 종료 코드 0, 출력 없음:

```lean
import VerifiedJudgeKr.VAT.Exempt.Rules
open VJK VJK.VAT.Exempt

def after : World := { supplierForm := some .individual, independentCapacity := True, payPerResult := true, serviceStartDate := some 20030101 }

example : OccasionalService after ∧ Exempt after := by
  have h : OccasionalService after := ⟨rfl, trivial, rfl, rfl, by simp [after]⟩
  exact ⟨h, by simp [Exempt, MainExempt, PersonalService, h]⟩
example : ¬ OccasionalService { after with supplyDate := some 20030201 } := by
  intro h; exact h.2.2.2.2 ⟨20030201, rfl, by show (19910101 : Nat) ≤ 20030201; decide⟩

example : let w : World := { unknownStartBefore1999 := True, unknownStartFrom2002 := True }
    StartedBefore1999 w ∧ StartedFrom2002 w := by
  intro w; exact ⟨Or.inr (Or.inr ⟨rfl, trivial⟩), by simp [w], Or.inr ⟨rfl, trivial⟩⟩

example (w : World) (h : w.activity = .parkingOperation) (hd : w.supplyDate = none) : ¬ AgentBodyExempt w := by
  intro ⟨_, hp⟩; obtain ⟨d, he, _⟩ := hp h; rw [hd] at he; cases he
```

### 3-3. 참고: 두 개시 술어가 함께 설 수 있다

개시일·공급일이 없고 두 `unknown…`이 모두 참이면 `StartedBefore1999`와 `StartedFrom2002`가 함께 선다(셋째 예).
여섯 규칙은 이 둘을 긍정으로만 쓰므로 이것만으로 규칙과 부정이 충돌하지는 않는다. 둘을 배타로 묶는 조건은 없다.

## 4. 85누998과 대장 변경: 맞음

| 쟁점 | 확인 |
|---|---|
| 85누998-1 | `serviceStartDate = none`(src whole) 삭제. 증명은 `Or.inl hf.f2`(공급일)로 통과. 원문 "그 대가로 1983.9.23 미화 241,892불, 1984.2.20 미화 81,270불 5센트를 각 지급". 지급일을 공급일로 읽은 것이고 1999년보다 훨씬 앞이다 |
| 89누4123-1 | 부분 목표의 날짜 전제만 새 술어로 바뀜. 본문에 용역의 개시일·공급일이 없다. s10의 승인 등은 "…것이라면" 가정형이어서 미증명이 맞다. (판결 선고가 1989년이라 실제 공급은 1999년 전일 수밖에 없지만 규칙은 선고일을 쓰지 않는다) |
| 89누5201-1 | "1982.7.20. 과학기술처장관의 기술도입승인을 얻어 그해 12.1.부터 … 기술용역을 제공" → `serviceStartDate < 1999` 맞음 |
| 95누9877-1 | "원고가 1989.5.1.부터 남광엔지니어링이란 상호로 … 기계설계용역을 제공" → 맞음. 겸영 여부가 없어 미증명인 것도 그대로 |
| 98두1192-1 | "1990년말경부터 … 보험조사용역 … 을 제공", "1991년 제1기분부터 1994년 제2기분까지" → 개시·공급 모두 2002년 전. `¬ CoreFinance ∧ ¬ Incidental` 컴파일 통과 |
| 2001두9370-1 | 본문에 과세기간이 없다. 참조조문이 1998년 개정 전 법령을 가리킬 뿐이라는 미증명 이유가 원문과 맞다 |

## 5. '일시적으로'를 넣지 않은 이유: 맞음

세 판결 모두 "일시적"을 한 가지 일의 성과에 대응한 일회적 대가로 풀고, 계속 받는 경우를 포함한다.

- 82누111: "위와 같은 일의 처리를 계속하여 위임받아 그 일의 성과에 대응한 일회적인 수당 또는 대가를 계속하여 지급받는 자유직업이나 용역의 경우에도 영업세 또는 부가가치세를 부과할 수 없다"
- 87누617: 같은 취지로 "…계속하여 지급받는 자유직업이나 용역의 경우에도 위 각 규정에 따라 부가가치세를 부과할 수 없다"
- 87누416: 같은 문장을 쓰고 87누617을 인용

'일시적'을 "계속적이지 않음"이라는 요건으로 넣으면 이 판시와 어긋난다. 일의 성과 대가라는 부분은 `payPerResult`가 담는다.

## 사람이 정할 것

- `unknownStartBefore1999`, `unknownStartFrom2002`를 `rules.json`의 `evaluative`에 넣을지(2항). 넣는 쪽이 `[평가]` 표시와 맞다.
- `OccasionalService`, `AgentBodyExempt`도 날짜를 모르면 어느 쪽도 서지 않게 바꿀지(3-1, 3-2). 바꾸면 증명이 내려가는지는 확인하지 않았다.
- 선발행 공급시기(법 제9조 제3항)를 `supplyDate`에서 구별할지(1항).

## 확인하지 못한 것과 하지 않은 것

- 2002년 뒤의 개정(예: (타)목의 (파)목 이동, 보험조사 조항의 후속 변경)은 대조하지 않았다.
- 3항은 날짜 조건이 있는 곳을 본 것이다. 모든 규칙 쌍의 비충돌을 증명하지 않았다.
- `build.py`를 돌려 대장을 다시 만들거나 대장과 사건 파일의 일치를 검사하지 않았다. 2항의 거절 조건은 코드를 읽고 목록 포함 여부를 대조했다.
- 전체 `lake build`, push는 하지 않았다.

## 고친 결과

위 1~5항은 고치기 전(`5ee2b45e`) 상태의 검토다. 이 절은 그 뒤의 처리다.
조건은 "내려가는 증명·부분 증명이 0건일 때만 반영"이다.

| 틀림 | 처리 |
|---|---|
| 2항 `unknownStart*`가 목록에 없음 | **고침**: `rules.json`의 `evaluative`, `rule_predicates`에 넣음 |
| 3-1 `OccasionalService` | **되돌림(반영 안 함)**: 부분 증명 6건이 내려감 |
| 3-2 `AgentBodyExempt` | **고침**: 평가 술어 `unknownSupplyBeforeJuly2006` 추가, 두 목록에도 넣음 |
| 선발행 공급시기 | 고치지 않음(사람이 정할 일) |

증명 수는 전후 모두 쟁점 99, `proved` 39, 부분 증명 30이고 목표·부분 목표 문장도 같다.
`lake build`로 vat26 `Rules`와 사건 모듈 89개를 빌드해 성공했다(`92/92`).

### 목록: `build.py` 시험

저장소 밖 임시 폴더에 `scripts`와 `docs/vat26`를 복사하고, 2001두9370-1의 findings에 `w.<술어>`를 넣어 `build.check`를 불렀다.

- 고치기 전: 기존 89건 통과. `unknownStartBefore1999`, `unknownStartFrom2002`는 **받아들여짐**.
- 고친 뒤: 기존 89건 통과(새로 막힌 대장 0). 두 술어와 `unknownSupplyBeforeJuly2006`은 `인정사실에 평가·규칙 술어`로 거절.

막는 것은 findings다. assessments로는 다른 평가 술어처럼 받을 수 있다.
2항의 Lean 예 둘(술어를 가정하면 `CoreFinance`·`Exempt`가 선다)은 규칙의 의도대로라 지금도 컴파일된다.

### `AgentBodyExempt`

개시일 갈래와 같은 꼴이다: `(공급일 < 2006. 7. 1.) ∨ (공급일 없음 ∧ unknownSupplyBeforeJuly2006)`.
2010두3527-2의 증명은 두 갈래를 나누도록 대장에서 고치고 `build.py`로 다시 만들었다. 목표는 그대로다.

- 옛 반례(`∀ w`, 주차장, 공급일 없음 → `¬ AgentBodyExempt w`)의 증명은 `unsolved goals`로 실패한다.
- 컴파일로 확인: 공급일이 없으면 술어가 거짓인 모델에서는 서지 않고 참인 모델에서는 선다. 2006. 6. 30.은 선다. 2006. 7. 1.은 서지 않는다. 주차장이 아니면 날짜 없이 선다.

### `OccasionalService`를 되돌린 이유

같은 꼴로 바꾼 임시 규칙에서 82누103, 82누108, 82누111, 82누139, 87누307, 87누416의 사건 파일이 컴파일에 실패했다.
여섯 부분 목표는 모두 `… → w.supplyDate = none → Exempt w`이고, 이것이 막으려는 형태 자체다.
임시 규칙에서는 전제를 채우고도 `¬ Exempt`인 모델이 컴파일되므로 증명만 고쳐서는 살릴 수 없다.
가정에 새 술어를 더하면 부분 증명이 약해진다. 87누617은 공급일 사실이 있어 증명 한 줄만 바꾸면 되는 경우다.

따라서 (타)목은 공급일을 모르면 여전히 선다(2003년 개시 예도 여전히 컴파일된다). 1990. 12. 31.은 서고 1991. 1. 1.은 서지 않는다.

사람이 정할 것: 여섯 부분 목표에 평가 술어 가정을 더해 낮추고 규칙을 고칠지.
