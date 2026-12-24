import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2011-02-24 선고 2007두21587 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-02-24_2007두21587.md` (sha256 `ea8965a6d5073772…`).
문장 대장: `docs/cit19/ledger/2007두21587.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2007Du21587

namespace I2

/-!
## 쟁점 2007두21587-2 — 보정용

법원의 결론: 손금에 산입한다
[s20] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: bid_wage
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "그 인건비로 201,374,458원을 지급하고" -/
  f1 : w.projectWages = true
  /-- [s19] 원문: "원고는 위성방송사업권을 취득하지 못한 사실" -/
  f2 : w.licenseNotAcquired = true

theorem holding (w : World) (hf : Findings w) : Deductible w := by
  exact .projectWage hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    projectWages := true
    licenseNotAcquired := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Deduction.Cases.C2007Du21587
