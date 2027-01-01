import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1991-07-23 선고 90누6163 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-07-23_90누6163.md` (sha256 `8d6d0d4bc6903969…`).
문장 대장: `docs/cit67/ledger/90누6163.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C90Nu6163

namespace I1

/-!
## 쟁점 90누6163-1 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 위법하다고 보았다
[s9] 원문: "이를 바로 귀속불분명의 경우라 하여 원고에 대한 상여로 인정할 수는 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고에 대한 상여로 인정할 수는" -/
  f1 : w.disposed = some .bonus

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "그 귀속자는 위 금강개발임이 명백히 드러나고 있어" -/
  a1 : w.attributee = some .outsider

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Upheld w := by
  exact fun h => h.2 (Or.inr (Or.inl ⟨hf.f1, Or.inl ha.a1⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disposed := some .bonus
    attributee := some .outsider }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C90Nu6163
