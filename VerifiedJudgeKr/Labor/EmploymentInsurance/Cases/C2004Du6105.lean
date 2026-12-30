import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 대법원 2006-10-27 선고 2004두6105 (직업능력개발훈련비용지원금환수및지급제한처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2006-10-27_2004두6105.md` (sha256 `2539b72cfadf5104…`).
문장 대장: `docs/empins70/ledger/2004두6105.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2004Du6105

namespace I1

/-!
## 쟁점 2004두6105-1 — 보정용

법원의 결론: 처분(부지급·불인정·제한·반환·추가징수, 반환청구)이 적법하다(이유 있다)
[s12] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: inflated_no_entitlement
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "직업능력개발훈련비용지원신청서" -/
  f1 : w.program = .training
  /-- [s9] 원문: "실제로 훈련비를 1인당 60,000원을 지급하여 놓고도 피고에 대하여는 직업능력개발훈련비용지원신청서에 지정 훈련비를 그대로 지급한 것처럼 기재하여 지원금을 지급받은 것" -/
  f2 : w.reqFact = some .inflated
  /-- [s9] 원문: "직업능력개발훈련비용지원신청서에 지정 훈련비를 그대로 지급한 것처럼 기재하여" -/
  f3 : w.act = some .falseEntry
  /-- [s9] 원문: "원고가 알파경영과의 약정에 의하여 실제로 훈련비를 1인당 60,000원을 지급하여 놓고도 피고에 대하여는 직업능력개발훈련비용지원신청서에 지정 훈련비를 그대로 지급한 것처럼 기재하여 지원금을 지급받은 것" -/
  f4 : w.recipient = some .self

theorem holding (w : World) (hf : Findings w) : Fraud w := by
  refine ⟨?_, ?_, Or.inl hf.f3⟩
  · simp [Addressee, hf.f4]
  · simp [Unqualified, hf.f2, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    program := .training
    recipient := some .self
    reqFact := some .inflated
    act := some .falseEntry }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2004두6105-2 — 보정용

법원의 결론: 처분이 위법하다(반환청구가 이유 없다)
[s33] 원문: "원고가 지급받은 전체 지원금액이 아니라 그 중 정당하게 지원받을 지원금을 공제한 부분에 한정된다고 판단한 것은 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 반환을 명한 금액, 지급받은 전체 금액, 정당하게 받을 금액이 대법원 판결문에 없다. 피고가 전액의 반환을 명했다고 적은 구절도 없어 상한을 넘었다는 사실(RefundExceeds)을 만들 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "직업능력개발훈련비용지원신청서" -/
  f1 : w.program = .training
  /-- [s9] 원문: "실제로 훈련비를 1인당 60,000원을 지급하여 놓고도 피고에 대하여는 직업능력개발훈련비용지원신청서에 지정 훈련비를 그대로 지급한 것처럼 기재하여 지원금을 지급받은 것" -/
  f2 : w.reqFact = some .inflated

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ c, RefundCap w c → ∃ g l, w.grossPaid = some g ∧ w.legitPaid = some l ∧ c = g - l := by
  intro c h
  simpa [RefundCap, hf.f1, hf.f2] using h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    program := .training
    reqFact := some .inflated }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.EmploymentInsurance.Cases.C2004Du6105
