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
