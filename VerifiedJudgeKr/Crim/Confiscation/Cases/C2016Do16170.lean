import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2016-12-15 선고 2016도16170 (마약류관리에관한법률위반(향정))

원문: precedent-kr `형사/대법원/대법원_2016-12-15_2016도16170.md` (sha256 `0dd1aebb67614fb5…`).
문장 대장: `docs/confisc48/ledger/2016도16170.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2016Do16170

namespace I1

/-!
## 쟁점 2016도16170-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s17] 원문: "피고인에게 추징을 명할 수는 없다"

**미증명** (vocab_gap): 범죄사실에서는 수수한 양을 "각 불상량"으로 인정하고 추징 부분에서만 0.7g으로 보았다는 사실(s16)을 옮길 필드가 없다. 추징 대상의 양을 특정할 수 없는 경우라는 것은 s17의 판단이고 이 쟁점에서 바로 정해진 점이라, 그 문장에서 quantifiable = some false를 받으면 순환이다. crimeFact는 재판 결과만 담아 "유죄이나 이 수량은 범죄사실에 없다"를 나타내지 못한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "마약류 관리에 관한 법률 제67조" -/
  f1 : w.basis = .drug67
  /-- [s16] 원문: "메트암페타민 각 불상량을 건네주어 이를 각 수수하였다고 인정한" -/
  f2 : w.link = some .drugItem
  /-- [s16] 원문: "171,500원의 추징을 명하였다" -/
  f3 : w.ordered = some 171500

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .drug67
    link := some .drugItem
    ordered := some 171500 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2016Do16170
