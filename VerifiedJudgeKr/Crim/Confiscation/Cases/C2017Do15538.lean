import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2017-12-22 선고 2017도15538 (변호사법위반)

원문: precedent-kr `형사/대법원/대법원_2017-12-22_2017도15538.md` (sha256 `4e3532ff42edad5f…`).
문장 대장: `docs/confisc48/ledger/2017도15538.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2017Do15538

namespace I1

/-!
## 쟁점 2017도15538-1 — 검증용(사후 검증)

법원의 결론: 명한 추징액이 옳다
[s23] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 받은 취지에 따라 건넨 금액(passed)이 없어야 25억 원이 나온다. 다른 변호사 선임비용으로 쓴 부분을 빼지 않는다는 것은 이 추징액에서 다투어진 점이고, 판결문에는 "소비방법에 불과하다"는 판단(s22)만 있다. 독자적인 판단으로 썼다는 이 사건의 사실은 따로 적혀 있지 않다. 그 판단에서 건넨 금액이 없다고 받으면 순환이고, 판결문이 이 점을 다루었으므로 전체에 말이 없다고 할 수도 없다. 뺄 금액이 없다면 25억 원이 옳다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "제116조" -/
  f1 : w.basis = .attorney116
  /-- [s22] 원문: "청탁 명목으로 50억 원을 받았으나" -/
  f2 : w.total = some 5000000000
  /-- [s22] 원문: "피고인과 공소외 1이 위 50억 원을 각각 얼마씩 분배받았는지 알 수 없어" -/
  f3 : w.split = some (.unknown 2)
  /-- [s22] 원문: "각각 25억 원씩 평등하게 추징할 수밖에 없고" -/
  f4 : w.ordered = some 2500000000

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.passed.getD 0 = 0 → AmountRight w := by
  intro hp
  exact ⟨2500000000, hf.f4, 5000000000, hf.f2, by simp [hf.f1, hf.f3, hp]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .attorney116
    total := some 5000000000
    split := some (.unknown 2)
    ordered := some 2500000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2017Do15538
