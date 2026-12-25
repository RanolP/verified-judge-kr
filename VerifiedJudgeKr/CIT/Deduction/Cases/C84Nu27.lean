import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 1984-06-12 선고 84누27 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-06-12_84누27.md` (sha256 `ef900278cdcf5bc0…`).
문장 대장: `docs/cit19/ledger/84누27.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C84Nu27

namespace I2

/-!
## 쟁점 84누27-2 — hold-out(사후 검증)

법원의 결론: 손금에 산입한다
[s33] 원문: "이 인건비는 손비로서 공제되어야 할 것이므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "금 83,979,150원은 운전기사에 대한 일당의 합계액" -/
  f1 : w.wages = true

theorem holding (w : World) (hf : Findings w) : Deductible w := by
  exact .wages hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    wages := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Deduction.Cases.C84Nu27
