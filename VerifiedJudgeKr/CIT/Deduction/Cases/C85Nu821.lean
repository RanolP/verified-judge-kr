import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 1987-09-08 선고 85누821 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-09-08_85누821.md` (sha256 `0015522f48e20bd2…`).
문장 대장: `docs/cit19/ledger/85누821.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C85Nu821

namespace I1

/-!
## 쟁점 85누821-1 — hold-out(사후 검증)

법원의 결론: 손금에 산입한다
[s10] 원문: "원심인정과 같이 원고가 소외법인의 자산부족으로 소외법인에 대하여 위 납부세액에 대한 구상권을 행사할 수 없는 상태에 있었다면 원고의 위 구상채권은 회수할 수 없는 채권으로서 원고에게 귀속된 손비의 액으로 보아 손금에 산입함이 상당하다 할 것이므로"

**미증명** (rule_gap): 구상채권이 회수할 수 없는 것이었는지가 상고심에서 다툰 핵심이다. 대손금 조문(구 시행령 제21조 제1호)으로 규칙을 써도 그 사업연도에 회수불능이 확정되었다는 판단("회수할 수 없음이 객관적으로 명백하여 손금으로 확정되었다", s17)을 전제로 받아야 하는데, 이것은 피고가 다툰 결론 자체라 순환이다. '구상권을 행사할 수 없는 상태였다면 회수할 수 없는 채권'이라는 말은 '원고'에게 적용한 판단이지 일반 법리가 아니다. 이를 옮긴 규칙(secondaryLoss)은 결론을 법리 모양으로 옮긴 것이라 없앴다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "제2차 납세의무를 이행하였는데" -/
  f1 : w.secondaryTaxPaid = true
  /-- [s9] 원문: "소외법인에 대하여 위 납부세액에 대한 구상권을 행사할 수 없는 상태에 있었다" -/
  f2 : w.principalNoRecourse = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.secondaryTaxPaid = true ∧ w.principalNoRecourse = true := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    secondaryTaxPaid := true
    principalNoRecourse := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 85누821-2 — hold-out(사후 검증)

법원의 결론: 손금에 산입한다
[s14] 원문: "제2차 납세의무의 이행으로서 다른 법인의 법인세를 납부한 경우에는 그 법인세는 이에 해당하지 아니한다 할 것이고"

이 판결이 스스로 세운 법리로 증명함: own_tax
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "제2차 납세의무를 이행하였는데" -/
  f1 : w.secondaryTaxPaid = true

theorem holding (w : World) (hf : Findings w) : NotOwnCorporateTax w := by
  exact hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    secondaryTaxPaid := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Deduction.Cases.C85Nu821
