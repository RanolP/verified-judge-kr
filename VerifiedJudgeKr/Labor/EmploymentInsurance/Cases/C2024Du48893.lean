import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 대법원 2025-05-15 선고 2024두48893 (고용유지지원금반환명령처분등취소[계획된 휴직을 실제 시행하지 못했음에도 지급받은 고용유지지원금의 반환 여부와 범위가 문제된 사건])

원문: precedent-kr `일반행정/대법원/대법원_2025-05-15_2024두48893.md` (sha256 `6a9224d79b3b5795…`).
문장 대장: `docs/empins70/ledger/2024두48893.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2024Du48893

namespace I1

/-!
## 쟁점 2024두48893-1 — 보정용

법원의 결론: 처분(부지급·불인정·제한·반환·추가징수, 반환청구)이 적법하다(이유 있다)
[s37] 원문: "원고가 위 근로자들에 대하여 수령한 고용유지지원금 전액을 ‘거짓이나 그 밖의 부정한 방법으로 지원받은 금액’에 해당한다고 판단하였어야 한다"

이 판결이 스스로 세운 법리로 증명함: continuous_month, fraud_amount_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고는 원고에게 고용유지지원금 합계 30,247,760원을 지급하였다" -/
  f1 : w.program = .subsidy
  /-- [s14] 원문: "19,101,210원의 부정수급액 반환명령" -/
  f2 : w.measure = .refundFraud
  /-- [s13] 원문: "피고는 원고에게 고용유지지원금 합계 30,247,760원을 지급하였다" -/
  f3 : w.recipient = some .self
  /-- [s36] 원문: "계획된 휴직기간 중 원고의 지시에 따라 근로를 제공함으로써 실제로 휴직한 기간이 연속하여 1개월 이상이 되지 않았음" -/
  f4 : w.reqFact = some .leaveUnderMonth
  /-- [s12] 원문: "원고는 위 계획대로 대상 근로자 전원에게 휴직을 시행하였음을 이유로 피고에게 각 고용유지조치기간에 대한 고용유지지원금을 신청하였다" -/
  f5 : w.act = some .claimedFullLeave
  /-- [s29] 원문: "위 근로자들에 대한 고용유지지원금 전액을 부정수급으로 보아 반환을 명하고" -/
  f6 : ∃ g, w.ordered = some g ∧ w.grossPaid = some g

theorem holding (w : World) (hf : Findings w) : Ground w := by
  obtain ⟨g, h1, h2⟩ := hf.f6
  simp only [Ground, hf.f2]
  refine ⟨⟨by simp [Addressee, hf.f3], by simp [Unqualified, hf.f4, hf.f1], Or.inr (Or.inr ⟨hf.f5, hf.f4⟩)⟩, g, g, h1, ?_, Int.le_refl g⟩
  simp only [RefundCap, hf.f1, hf.f4]
  exact h2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipient := some .self
    reqFact := some .leaveUnderMonth
    act := some .claimedFullLeave
    ordered := some 1
    grossPaid := some 1 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2024두48893-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s43] 원문: "필요한 심리를 다하지 않음으로써 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 소외 8 등(소외 8~10)의 실제 휴직기간이 연속 1개월 이상인지 원심이 살피지 않아 대법원이 심리하도록 돌려보냈다. 연속 1개월이 안 되었다면 요건이 없고 반환명령이 상한 안이라는 조건부 명제만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고는 원고에게 고용유지지원금 합계 30,247,760원을 지급하였다" -/
  f1 : w.program = .subsidy
  /-- [s14] 원문: "19,101,210원의 부정수급액 반환명령" -/
  f2 : w.measure = .refundFraud
  /-- [s13] 원문: "피고는 원고에게 고용유지지원금 합계 30,247,760원을 지급하였다" -/
  f3 : w.recipient = some .self
  /-- [s31] 원문: "위 근로자들에 대한 고용유지지원금 전액을 부정수급으로 보아 반환을 명하고" -/
  f4 : ∃ g, w.ordered = some g ∧ w.grossPaid = some g

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.reqFact = some .leaveUnderMonth → Unqualified w ∧ RefundWithin w := by
  intro h
  obtain ⟨g, h1, h2⟩ := hf.f4
  refine ⟨by simp [Unqualified, h, hf.f1], g, g, h1, ?_, Int.le_refl g⟩
  simp only [RefundCap, hf.f1, h]
  exact h2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipient := some .self
    ordered := some 1
    grossPaid := some 1 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.EmploymentInsurance.Cases.C2024Du48893
