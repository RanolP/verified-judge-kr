import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2007-05-11 선고 2007도798 (사기)

원문: precedent-kr `형사/대법원/대법원_2007-05-11_2007도798.md` (sha256 `335ad911eb6d529a…`).
문장 대장: `docs/jeop326/ledger/2007도798.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2007Do798

namespace I1

/-!
## 쟁점 2007도798-1 — 검증용(사후 검증)

법원의 결론: 다툰 면소 사유가 없다(확정판결의 효력이 미치지 않는다 등)
[s12] 원문: "확정된 약식명령이 있음을 이유로 이 부분 공소사실에 대하여 면소를 선고한 원심판결은 결과적으로 위법하게 되었다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: reopened_order
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "정식재판청구권회복결정이 확정되어" -/
  f1 : w.prior = some .reopenedOrder

theorem holding (w : World) (hf : Findings w) : ¬ FinalBar w := by
  exact not_finalBar_of_no_force w (by simp [HasFinalForce, hf.f1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prior := some .reopenedOrder
    coherent := by simp [AfterCutoffOf, afterRef, cutoff, World.base] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2007Do798
