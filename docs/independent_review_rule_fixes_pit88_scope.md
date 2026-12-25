# 독립 검토: pit88 `InScope`의 완성 건물 취득권 (`30c7fd22..d40a82c5`)

검토자는 그 규칙을 옮긴 사람이 아니다. 판정은 에이전트의 것이고 사람 검토 전이다. 파일은 `d40a82c5`에서 읽었고 pit88은 고치지 않았다.

## 판정

| 쟁점 | 판정 |
|---|---|
| 8960호(1978. 4. 24.) §44④·부칙 ③이 완성될 건물 취득권을 그날부터 과세 | 맞음. §44④(신설)는 법 §23① 3호의 기타자산을 '건물이 완성되는 때에 그 건물(부수토지 포함)의 소유권을 취득할 수 있는 권리'로 정한다. 부칙 ①은 공포일 시행, ③은 §44④를 '이 영 시행후 최초로 양도하는 분부터' 적용한다. 9229호 부칙 §2(1979. 1. 1. 이후 발생분)와 §44④2 괄호도 규칙과 맞다 |
| 날짜 경계(`19780424 ≤ d`, `19790101 ≤ d`) | 맞음. 시행일 당일 양도를 넣는다(p1), 전날은 뺀다(p2). 1978. 4. 24.은 '시행후 최초로 양도하는 분'을 시행일 포함으로 읽은 것이다 |
| 새 필드 `unbuiltBuildingRight` | 맞음. 고치기 전에는 1978. 5. 1. 매수인 지위 양도가 `InScope` 밖이었고(o1), 고친 뒤 완성 건물 취득권이면 안이다(p1). 다른 취득권은 1979년부터다(p3) |
| 83누48-1·83누119-1의 `d < 19780424` | 애매. 날짜 자체는 맞다고 본다. 82누450은 매수대금 290,000,000원, 기지급 67,873,876원, 양수인 한양주택이 같고 원고 목록에 6인이 있으며 1977. 8. 12. 약정을 인정한다(같은 거래라는 것은 추론). 그러나 a2의 인용문은 '9229호로 개정되기 전의 시행령'까지라 1979년 전만 받친다. 같은 문장 뒷부분 '토지 및 건물외에 다른 자산에 관하여 규정한 바가 없다'까지 읽어야 8960호 전이 되고, 이것도 추론이다(법원이 이 사건과 무관한 8960호 규정을 말하지 않았을 수 있다) |
| 81누206·82누450·84누533에 새 필드 전제가 없음 | 맞음(빠뜨려도 다툰 점을 건너뛰지 않음). 81누206은 토지, 84누533은 토지와 이미 있는 지상건물이라 값은 거짓이다. 그러나 셋은 양도일이 1977년으로 인정사실이라 1978. 4. 24. 전이고, `InScope`의 날짜 갈래는 필드 값과 관계없이 거짓이다. 다툰 점(대금 일부 지급이 사실상 소유권인가)은 `¬ paidNearlyAll` 전제에 남는다 |
| 83누48·83누119에 새 필드 전제가 없음 | 맞음. 판결은 '이 사건 부동산'이라고만 하고 완성 전 건물인지 말하지 않는다. `d < 19780424`라 값이 결론에 영향이 없다 |

## 고칠 방법(83누48·83누119, 선택)

a2의 인용을 '…개정되기 전의 시행령)에 의하면 토지 및 건물외에 다른 자산에 관하여 규정한 바가 없다'까지 늘리면 좁힌 날짜의 근거가 전제에 담긴다. 추론을 피하려면 `d < 19790101`로 되돌리고 `unbuiltBuildingRight = false`를 전제로 둘 수 있으나(p4, 증명됨), 그 값도 판결 문장이 없다. 어느 쪽이든 결론이 내려가는 증명은 없다.

## 코드와 출력

각 커밋의 `VerifiedJudgeKr`를 임시 폴더에 `git archive`로 꺼내 `lean -o`로 `PIT/Transfer/Rules`와 import한 사례를 컴파일한 뒤 실행했다.

```lean
-- P.lean (d40a82c5)
import VerifiedJudgeKr.PIT.Transfer.Cases.C83Nu48
open VJK VJK.PIT.Transfer

def w (d : Nat) (u : Bool) : World :=
  { World.base with date := some d, asset := some .buyerPosition, unbuiltBuildingRight := u, form := some .sale }

theorem p1 : InScope (w 19780424 true) := Or.inr ⟨_, rfl, Or.inr ⟨rfl, by decide⟩⟩
theorem p2 : ¬ InScope (w 19780423 true) := by
  rintro (h | ⟨d, hd, h⟩)
  · exact h
  · simp [w, World.base] at hd ⊢; simp [w, World.base] at h; omega
theorem p3 : ¬ InScope (w 19781231 false) := by
  rintro (h | ⟨d, hd, h⟩)
  · exact h
  · simp [w, World.base] at hd; simp [w, World.base] at h; omega

-- 좁히지 않은 전제(d < 1979) + 완성 건물 취득권 아님
open VJK.PIT.Transfer.Cases.C83Nu48.I1 in
theorem p4 (w : World) (hf : Findings w) (h1 : ¬ w.paidNearlyAll) (hu : w.unbuiltBuildingRight = false)
    (h2 : ∃ d, w.date = some d ∧ d < 19790101) : ¬ Transfer w := by
  intro h; obtain ⟨d, hd, hlt⟩ := h2; have s := h.1.1; simp [InScope, hf.f2, h1, hd, hu] at s; omega

#print axioms p1
#print axioms p2
#print axioms p3
#print axioms p4
```

```lean
-- O.lean (30c7fd22, 고치기 전)
import VerifiedJudgeKr.PIT.Transfer.Rules
open VJK VJK.PIT.Transfer
theorem o1 : ¬ InScope { World.base with date := some 19780501, asset := some .buyerPosition, form := some .sale } := by
  rintro (h | ⟨d, hd, h⟩)
  · exact h
  · simp [World.base] at hd; omega
#print axioms o1
```

```text
P.lean (d40a82c5): rules=0, PIT/Transfer 사건 파일 files=85 fail=0
'p1' does not depend on any axioms
'p2' depends on axioms: [propext, Quot.sound]
'p3' depends on axioms: [propext, Quot.sound]
'p4' depends on axioms: [propext, Quot.sound]
P exit=0
O.lean (30c7fd22):
'o1' depends on axioms: [propext, Quot.sound]
O exit=0
```

## 범위

- 읽은 것: `LEGALIZE_KR` 소득세법 시행령 1978. 4. 24.(8960호)·1978. 12. 30.(9229호) 판의 §44와 부칙, 다섯 판결의 대법원 판결문(원심 판결문은 읽지 않음), `30c7fd22..d40a82c5`의 `PIT/Transfer`·`docs/pit88` 차이, 대조 문서의 '2차' 절.
- 하지 않은 것: 법률 제23조 ① 3호가 언제부터 있었는지의 판별 대조(82누450의 설명을 따름), 매수인 지위가 아닌 pit88 증명, 대조 문서의 날짜 치환 시험 재현, 대장에서 Lean 다시 생성.

## 덧붙임: 98두13492-1 `¬ Transfer` (`54955b3a`, 증명은 `a66b7cf5`)

**판정: 표시.** 증명은 선다. 다만 다툰 점이 평가 전제 하나에 담겨 있고 그 전제에서 결론까지 규칙 한 걸음이므로 약한 목표로 표시해야 한다. 지금 사건 파일에는 그 표시가 없다. 판결 대법원 전문을 읽었고 상태는 바꾸지 않았다.

| 물음 | 답 |
|---|---|
| 합의해제가 인정사실인가 | 맞음. s6(원심이 인정한 사실)과 s9('원심이 확정한 사실관계와 기록에 의하니 … 합의해제하고 … 알 수 있다')에 있다. 당사자 주장이나 가정문이 아니다. s9의 '무효라고 주장하면서'는 따로 된 절이다 |
| `¬ shamRescission` 전제가 결론을 그대로 받은 것인가 | 결론 문장(과세대상 양도가 아님) 자체는 아니다. 원심의 '방편' 판단을 배척한 s10의 평가다. 그러나 다툰 핵심이 바로 이것이라 받으면 `Undone`이 곧바로 선다. 인정사실만으로는 닫히지 않는다(q1: 가장해제라면 `Transfer`) |
| 규칙의 근거가 이 판결 밖에도 있는가 | 맞음. 해제의 소급 효력은 `rules.json`의 `rescission`이 83누243·92누9944·2014두44076을 든다. 가장해제는 효력이 없다는 부분은 일반 법리(민법 제108조, 원문 대조 안 함)이고 2014두44076-1도 `disputedRescission`을 쓴다 |
| 파기환송 뒤 심리할 사실에 기대는가 | 아니다. 환송 이유에 더 심리하라고 지목한 사실이 없다. s10의 '삼을 수는 없을 것이다'는 완곡한 말투지만 s11이 원심의 법리 오해로 확정한다 |

덧붙일 것 두 가지.
- f1 `asset = .realEstate`의 인용 '이 사건 토지'는 양도한 자산이 토지라는 인정이 아니다. 원심은 '취득할 수 있는 권리'의 양도로 보았다. 증명은 `asset`을 쓰지 않으므로 결론에는 영향이 없다.
- 판결의 첫 번째 이유(허가 없는 제1차 계약은 무효이고 대금 보관만으로 양도가 아니다)는 `VoidDefeats` 갈래로 따로 닫을 수 있다(q2). 그 갈래를 쓰면 `¬ shamRescission`에 기대지 않는다. `void = true`와 `registeredToBuyer = false`를 어느 문장으로 받을지는 대장에서 정해야 하고, 유동적 무효를 `void`로 볼지는 사람이 정한다.

`git archive 54955b3a`로 꺼내 `Basic`, `PIT/Transfer/Rules`, 이 사건 파일을 컴파일하고(실패 0) 실행했다.

```lean
-- Q.lean (54955b3a)
import VerifiedJudgeKr.PIT.Transfer.Cases.C98Du13492
open VJK VJK.PIT.Transfer VJK.PIT.Transfer.Cases.C98Du13492.I1

/-- 인정사실만으로는 닫히지 않는다: 가장해제라면 양도가 선다. -/
theorem q1 : Findings { model with shamRescission := True } ∧ Transfer { model with shamRescission := True } := by
  refine ⟨⟨rfl, rfl, rfl⟩, ⟨trivial, trivial⟩, ?_, ?_, ?_⟩
  · rintro (h | h | ⟨_, h⟩)
    · simp [model, World.base] at h
    · simp [model, World.base] at h
    · exact h trivial
  · simp [VoidDefeats, model, World.base]
  · simp [TrustDefeats, model, World.base]

/-- 무효 갈래: a1 없이도, 무효이고 매수인 명의 등기가 없으면 부정이 선다. -/
theorem q2 (w : World) (hv : w.void = true) (hr : w.registeredToBuyer = false) : ¬ Transfer w := by
  intro h
  exact h.2.2.1 ⟨hv, fun x => by simp [hr] at x⟩

#print axioms q1
#print axioms q2
```

```text
Q exit=0
'q1' depends on axioms: [propext]
'q2' depends on axioms: [propext]
```
