import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2016-10-13 선고 2015두51613 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-10-13_2015두51613.md` (sha256 `807252f7cdd32e19…`).
문장 대장: `docs/inh60/ledger/2015두51613.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2015Du51613

namespace I1

/-!
## 쟁점 2015두51613-1 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s25] 원문: "이 사건 처분이 적법하다고 본 원심 판단은 앞서 본 규정과 법리에 따른 것으로서 정당하다"

이 판결이 스스로 세운 법리로 증명함: policy_highest_right
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2013. 1. 1. 법률 제11609호로 개정되기 전의 것) 제31조 제1항, 제34조 제1항, 제60조 제1항, 제2항, 제3항" -/
  f1 : w.act = some .ietga
  /-- [s25] 원문: "원고들이 증여받은 이 사건 즉시연금보험의 계약자 및 수익자 지위" -/
  f2 : w.cause = .gift
  /-- [s16] 원문: "소외 1은 2011. 1. 10. 이 사건 즉시연금보험 중 일시납 보험료가 1,150,000,000원인 즉시연금보험 1건씩에 관하여 보험계약자 및 수익자를 원고 1, 원고 2로 변경하였고, 같은 날 나머지" -/
  f3 : w.baseDate = 20110110
  /-- [s25] 원문: "이 사건 즉시연금보험의 계약자 및 수익자 지위" -/
  f4 : w.asset = .other
  /-- [s25] 원문: "이 사건 즉시연금보험의 계약자 및 수익자 지위의 가액" -/
  f5 : w.insurancePolicy = true
  /-- [s19] 원문: "이 사건 즉시연금보험의 증여 당시 보험계약의 청약철회기간이 경과하지 않았으므로" -/
  f6 : ∃ e, w.withdrawEnd = some e ∧ 20110110 ≤ e
  /-- [s25] 원문: "보험료 환급권의 가액인 납입보험료 상당액을 원고들이 증여받은 이 사건 즉시연금보험의 계약자 및 수익자 지위의 가액으로 보아 한 이 사건 처분" -/
  f7 : w.policyUsed = some .premium
  /-- [s23] 원문: "이 사건 즉시연금보험의 보험료 환급권의 가액보다 적은 이상" -/
  f8 : w.annuityLower = some true

theorem holding (w : World) (hf : Findings w) : w.special ≠ some true → PolicyValuedRight w := by
  intro hs
  obtain ⟨e, he, h1⟩ := hf.f6
  refine ⟨.premium, hf.f7, hf.f5, hs, Or.inl ⟨hf.f8, Or.inl ⟨rfl, e, he, ?_⟩⟩⟩
  rw [hf.f3]
  exact h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    baseDate := 20110110
    asset := .other
    insurancePolicy := true
    policyUsed := some .premium
    withdrawEnd := some 20110112
    annuityLower := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2015Du51613
