import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 대법원 2019-08-30 선고 2018다242451 (청년인턴지원금반환청구의소)

원문: precedent-kr `민사/대법원/대법원_2019-08-30_2018다242451.md` (sha256 `4d7b6a79ddb110bc…`).
문장 대장: `docs/empins70/ledger/2018다242451.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2018Da242451

namespace I1

/-!
## 쟁점 2018다242451-1 — 보정용

법원의 결론: 처분(부지급·불인정·제한·반환·추가징수, 반환청구)이 적법하다(이유 있다)
[s34] 원문: "실시기업이 해당 신청으로 수령한 지원금액 전액이 거짓 기타 부정한 방법으로 지원받은 금액으로서 운영기관에게 반환하여야 할 대상이라고 보아야 한다"

**미증명** (vocab_gap): 대법원은 이 반환 요구가 공권력 행사인 반환명령이 아니라 협약에 근거한 대등한 당사자의 의사표시라고 했다(s27, s28). Measure에는 협약에 따른 민사 반환청구가 없어 처분의 종류를 옮길 수 없고 Ground를 쓸 수 없다. 다툰 반환 범위(받은 금액 전액)는 부분 명제로 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "고용보험법 제25조 제1항에 근거하여 청년 미취업자들에게 중소기업체에서 인턴으로 근무할 경험을 제공하는 ‘청년취업인턴제’ 사업" -/
  f1 : w.program = .subsidy
  /-- [s15] 원문: "원고로부터 1인당 150만 원의 50%인 75만 원의 청년인턴지원금을 청구하여 총 99,074,010원(이하 ‘이 사건 지원금’이라고 한다)을 지급받았다" -/
  f2 : w.recipient = some .self
  /-- [s15] 원문: "실제 약정 임금이 130만 원임에도 마치 150만 원을 지급한 것처럼 꾸며" -/
  f3 : w.act = some .falseEntry
  /-- [s34] 원문: "거짓 기타 부정한 방법이 개입되었음을 확인한 경우에는 해당 신청에 대해서도 지원금을 일부라도 지급하지 않아야 한다(Ⅷ. 3-4항)" -/
  f4 : w.reqFact = some .inflatedAllBarred
  /-- [s17] 원문: "이 사건 지원금 중 3년의 소멸시효가 완성되지 아니한 47,654,210원의 지급을 구하는" -/
  f5 : w.ordered = some 47654210
  /-- [s17] 원문: "이 사건 지원금 중 3년의 소멸시효가 완성되지 아니한 47,654,210원" -/
  f6 : w.grossPaid = some 47654210

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Fraud w ∧ RefundWithin w := by
  refine ⟨⟨by simp [Addressee, hf.f2], by simp [Unqualified, hf.f4, hf.f1], Or.inl hf.f3⟩, _, _, hf.f5, ?_, Int.le_refl _⟩
  simp only [RefundCap, hf.f1, hf.f4]
  exact hf.f6

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipient := some .self
    reqFact := some .inflatedAllBarred
    act := some .falseEntry
    ordered := some 47654210
    grossPaid := some 47654210 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.EmploymentInsurance.Cases.C2018Da242451
