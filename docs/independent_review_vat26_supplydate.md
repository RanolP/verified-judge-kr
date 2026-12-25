# vat26 공급일·개시일 술어 고침(b98a527f) 독립 검토

검토 대상은 `b98a527fd75a9373ee33219a104fab6eaefe9d66`을 `89d7181c`에 병합한 상태다. 규칙·대장·사건 파일은 고치지 않았다.
vat26 파일만 임시 폴더에 복사해 `lean`으로 컴파일했다. `Basic`, `Rules`, 사건 파일 89개가 모두 통과했다. 전체 빌드는 하지 않았다.

## 요약

| 항목 | 판정 |
|---|---|
| 1-(가) 평가 술어가 목록에 없음 | **맞음**(고쳐짐) |
| 1-(나) `¬ AgentBodyExempt`가 빈 공급일에서 섬 | **맞음**(고쳐짐) |
| 1-(나) `OccasionalService`가 빈 공급일에서 섬 | **틀림**(고치지 않음. 커밋 메시지도 그렇게 밝힘) |
| 2. 새 틀림이 생겼는가 | 찾지 못함 |
| 3. 새 전제·바뀐 전제를 받는 증명 | 없음 |

`OccasionalService` 때문에 지금 내려갈 `proved` 쟁점은 **0개**다. 다른 규칙처럼 고치면 부분 증명 6개의 전제가 모자라게 된다.

## 1. 바뀐 것

`git show b98a527f`: `Rules.lean`, `C2010Du3527.lean`, `rules.json`, `rules_notes.md`, `ledger/2010두3527.json`, 앞 검토 문서.

- 평가 술어 `unknownSupplyBeforeJuly2006`을 새로 뒀다.
- `AgentBodyExempt`의 주차장 갈래: `(∃ d, supplyDate = some d ∧ d < 20060701) ∨ (supplyDate = none ∧ unknownSupplyBeforeJuly2006)`.
- `rules.json`의 `evaluative`와 `rule_predicates`에 `unknown…` 셋을 넣었다.
- `C2010Du3527.lean`과 대장은 증명 본문만 새 갈래에 맞춰 바꿨다.
- `OccasionalService`는 그대로다.

### (가) 맞음

`[평가]` 필드 14개가 모두 `evaluative`에 있다. `scripts/ledger/build.py`의 `check`를 직접 불러, 2010두3527-2의 인정사실 `f3`를 바꿔 넣었다.

```
원본: 통과
지금 목록, 인정사실에 unknownStartBefore1999: Bad 2010두3527-2 f3: 인정사실에 평가·규칙 술어 ['unknownStartBefore1999']
지금 목록, 인정사실에 unknownStartFrom2002: Bad 2010두3527-2 f3: 인정사실에 평가·규칙 술어 ['unknownStartFrom2002']
지금 목록, 인정사실에 unknownSupplyBeforeJuly2006: Bad 2010두3527-2 f3: 인정사실에 평가·규칙 술어 ['unknownSupplyBeforeJuly2006']
고치기 전 목록: 통과
```

마지막 줄은 `unknown…`을 목록에서 뺀 사본으로 마지막 술어를 넣은 것이다. `rule_predicates`에도 겹쳐 넣었는데, 이 목록을 읽는 곳은 같은 검사뿐이어서 해는 없다.

### (나)와 2의 반례

`lean` 종료 코드 0, 출력 없음:

```lean
import VerifiedJudgeKr.VAT.Exempt.Rules
open VJK VJK.VAT.Exempt
-- (나) AgentBodyExempt: 빈 공급일에서 어느 쪽도 서지 않는가. 두 모델
def park : World := { activity := .parkingOperation, govAgentBody := true }
example : AgentBodyExempt { park with unknownSupplyBeforeJuly2006 := True } :=
  ⟨rfl, fun _ => Or.inr ⟨rfl, trivial⟩⟩
example : ¬ AgentBodyExempt park := by
  intro h
  rcases h.2 rfl with ⟨d, hd, _⟩ | ⟨_, hu⟩
  · cases hd
  · exact hu
-- 경계: 2006-06-30 면세, 2006-07-01 제외. 평가 술어가 참이어도 날짜가 있으면 날짜가 정한다
example : AgentBodyExempt { park with supplyDate := some 20060630 } :=
  ⟨rfl, fun _ => Or.inl ⟨_, rfl, by decide⟩⟩
example : ¬ AgentBodyExempt { park with supplyDate := some 20060701, unknownSupplyBeforeJuly2006 := True } := by
  intro h
  rcases h.2 rfl with ⟨d, hd, hlt⟩ | ⟨hn, _⟩
  · cases hd; exact absurd hlt (by decide)
  · cases hn
-- 주차장이 아니면 날짜와 무관
example : AgentBodyExempt { govAgentBody := true, activity := .irrigation } := ⟨rfl, fun h => by cases h⟩
-- (나) OccasionalService: 빈 공급일에서 2003년 개시 용역도 면세
def after : World := { supplierForm := some .individual, independentCapacity := True, payPerResult := true, serviceStartDate := some 20030101 }
example : OccasionalService after ∧ Exempt after := by
  have h : OccasionalService after := ⟨rfl, trivial, rfl, rfl, fun ⟨d, hd, _⟩ => by cases hd⟩
  exact ⟨h, by simp [Exempt, MainExempt, PersonalService, h]⟩
-- (타)목 경계
def occ (d : Nat) : World := { after with serviceStartDate := none, supplyDate := some d }
example : OccasionalService (occ 19901231) := ⟨rfl, trivial, rfl, rfl, fun ⟨d, hd, h⟩ => by cases hd; exact absurd h (by decide)⟩
example : ¬ OccasionalService (occ 19910101) := fun h => h.2.2.2.2 ⟨_, rfl, Nat.le_refl _⟩
```

- `AgentBodyExempt`: 날짜가 없으면 평가 술어가 참인 모델에서는 긍정, 거짓인 모델에서는 부정이 선다. 전제만으로는 어느 쪽도 증명되지 않는다. **맞음.**
- `OccasionalService`: 2003. 1. 1. 개시이고 공급일이 빈 모델에서 `OccasionalService`와 `Exempt`가 선다. 2003년에 개시한 용역의 공급은 1991년 전일 수 없고, 그때 (타)목은 삭제된 상태다. **틀림.**

## 2. 새 틀림

| 확인 | 판정 | 근거 |
|---|---|---|
| 날짜가 없을 때 긍정·부정이 함께 서는가 | 안 섬 | `AgentBodyExempt`와 그 부정은 한 모델에서 함께 설 수 없고, 위 두 모델이 각각 다른 쪽이다 |
| 2006. 6. 30. / 7. 1. | 맞음 | 6. 30.은 면세, 7. 1.은 제외. 날짜가 있으면 평가 술어가 참이어도 날짜가 정한다 |
| 주차장이 아닌 업종 | 맞음 | 날짜와 무관하게 선다 |
| 대통령령 제19329호 부칙 | 맞음 | 아래 원문 |
| 1990. 12. 31. / 1991. 1. 1. ((타)목) | 맞음 | 아래 원문 |
| 2006년 당시 제106조 ⑧ 7호의 문언 | 확인 못 함 | 현행본의 7호는 "주차장운영업 및 자동차견인업"이다. 2006년 판본의 호 문언은 이번에 다시 열지 않았다. 앞 검토가 대조했다고 적었다 |

제19329호 부칙(legalize-kr `조세특례제한법/시행령.md`):

> "제1조 (시행일) 이 영은 공포한 날부터 시행한다. 다만, 제106조제8항 제5호 및 제7호의 개정규정은 2006년 7월 1일부터 시행하고, …"
>
> "②이 영 중 부가가치세에 관한 개정규정은 이 영 시행 후 재화나 용역을 공급하거나 공급받는 분 … 부터 적용한다."

제13199호(1990. 12. 31.) 부칙(legalize-kr `bd23969cfbc`):

> "②(일반적 적용례) 이 영은 이 영 시행후 최초로 개시하는 과세기간에 공급하거나 공급받는 분 또는 수입신고를 하는 분부터 적용한다."

## 3. 전제가 바뀐 증명

b98a527f가 새 전제를 주거나 전제를 바꾼 대장 쟁점은 없다. 2010두3527-2는 증명 본문만 바뀌었다. 전제는 그대로지만 다시 대조했다.

| 전제 | 원문 | 판정 |
|---|---|---|
| `∃ d, supplyDate = some d ∧ 20060701 ≤ d` | b9 "2006. 7. 1.부터 2007. 9. 30.까지 발생한 각 지방사무소별 주차료 수입금액" | 맞음 |
| `activity = .parkingOperation` | s12 "원고가 국립공원 내에 주차장을 설치하고 그 운영업을 영위하는 것" | 맞음 |
| `govAgentBody = true` | b25 "조세특례제한법상 정부업무대행단체라고 할 것인데" | 맞음 |

## `OccasionalService`를 고치면 내려가는 수

임시 복사본에서만 조건을 `(∃ d, supplyDate = some d ∧ d < 19910101) ∨ (supplyDate = none ∧ unknownSupplyBefore1991)`로 바꿔 89개를 다시 컴파일했다. 82개 통과, 7개 실패.

| 쟁점 | 지금 상태 | 고치면 |
|---|---|---|
| 82누103-1, 82누108-1, 82누111-1, 82누139-1, 87누307-1, 87누416-1 | 부분 | 가정 `supplyDate = none`만으로는 모자란다. 평가 술어를 가정에 더해야 한다 |
| 87누617-1 | 부분 | 내려가지 않는다. 공급일 사실이 있어 증명 본문만 고치면 된다(`Or.inl f3` 컴파일 확인) |
| 2001두9745-1, 82누312-1 | 증명 | 영향 없음(컴파일 통과) |

부분 증명 여섯 건은 1983~1988년 판결이라 공급이 1991년 전일 수밖에 없다. 결론이 틀린 것은 아니고, 규칙이 선고일을 쓰지 않아 그 사정이 전제에 없을 뿐이다. 틀리는 것은 1991년 뒤의 사실관계다.

## 사람이 정할 것

- `OccasionalService`를 다른 규칙처럼 미정으로 바꾸고 여섯 부분 증명에 평가 가정을 더할지.
- 또는 `serviceStartDate`가 1991년 이후면 빼는 조건만 더할지. 이 방식은 컴파일해 보지 않았다.
