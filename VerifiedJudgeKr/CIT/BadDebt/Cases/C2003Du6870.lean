import VerifiedJudgeKr.CIT.BadDebt.Rules

/-!
# 대법원 2004-09-23 선고 2003두6870 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-09-23_2003두6870.md` (sha256 `086d1bad27f41c97…`).
문장 대장: `docs/cit34/ledger/2003두6870.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.BadDebt.Cases.C2003Du6870

namespace I1

/-!
## 쟁점 2003두6870-1 — 보정용

법원의 결론: 과세처분(대손 부인·익금산입·충당금 부인)이 적법하다
[s9] 원문: "원심의 위와 같은 인정과 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: fictitious_claim
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "가지급금 채권이 있는 것처럼 허위의 자산을 계상한" -/
  f1 : w.fictitious = true

theorem holding (w : World) (hf : Findings w) : ¬ LossDeductible w := by
  intro h
  have h1 := h.1
  rw [hf.f1] at h1
  cases h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    fictitious := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.BadDebt.Cases.C2003Du6870
