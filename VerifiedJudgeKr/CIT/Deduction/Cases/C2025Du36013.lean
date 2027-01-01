import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2026-04-30 선고 2025두36013 (법인세부과처분등취소)

원문: precedent-kr `세무/대법원/대법원_2026-04-30_2025두36013.md` (sha256 `57681d3635c33620…`).
문장 대장: `docs/cit19/ledger/2025두36013.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2025Du36013

namespace I1

/-!
## 쟁점 2025두36013-1 — 검증용(사후 검증)

법원의 결론: 손금에 산입하지 않는다
[s21] 원문: "원심판결 이유를 앞서 본 규정과 법리에 비추어 살펴보면, 원심의 판단에 상고이유 주장과 같이 위법비용의 손금성 판단에 관한 법리오해의 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: insurance_fee
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "타사 소속 보험설계사 등인 소외인들에게 지급된 2,658,021,870원은, 원고의 보험 모집을 위한 비용" -/
  f1 : w.otherFirmRecruiterFee = true

theorem holding (w : World) (hf : Findings w) : NotDeductible w := by
  exact .insuranceFee hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    otherFirmRecruiterFee := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Deduction.Cases.C2025Du36013
