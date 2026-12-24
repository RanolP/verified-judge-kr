import VerifiedJudgeKr.CIT.BadDebt.Rules

/-!
# 대법원 2005-05-26 선고 2003두797 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-05-26_2003두797.md` (sha256 `f41ba10225d40596…`).
문장 대장: `docs/cit34/ledger/2003두797.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.BadDebt.Cases.C2003Du797

namespace I1

/-!
## 쟁점 2003두797-1 — 보정용

법원의 결론: 과세처분(대손 부인·익금산입·충당금 부인)이 적법하다
[s12] 원문: "권리의무확정주의 및 대손금에 관한 법리를 오해하였거나"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "1992. 11. 하순경 부도를 내고 1993. 4. 7.경 폐업한 사실" -/
  f1 : w.ground = .insolvency
  /-- [s11] 원문: "대손처리를 하지 않았던 사실" -/
  f2 : w.booked = false

theorem holding (w : World) (hf : Findings w) : ¬ LossDeductible w := by
  intro h
  rcases h.2.2.2.2.2.2 with h | h
  · rw [hf.f1] at h; cases h
  · rw [hf.f2] at h; cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .insolvency
    booked := false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.BadDebt.Cases.C2003Du797
