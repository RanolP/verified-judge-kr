import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2016-09-28 선고 2015두53046 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-09-28_2015두53046.md` (sha256 `3b981a4cf4ea953d…`).
문장 대장: `docs/inh60/ledger/2015두53046.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2015Du53046

namespace I1

/-!
## 쟁점 2015두53046-1 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s23] 원문: "이러한 원심판단에는 보험계약상 권리의 증여재산가액 등에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다"

이 판결이 스스로 세운 법리로 증명함: policy_highest_right
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2013. 1. 1. 법률 제11609호로 개정되기 전의 것) 제31조 제1항(현행 삭제), 제60조 제1항, 제2항, 제3항" -/
  f1 : w.act = some .ietga
  /-- [s13] 원문: "각 증여하면서" -/
  f2 : w.cause = .gift
  /-- [s13] 원문: "2012. 7. 3. 자녀인 원고들에게 이 사건 즉시연금보험 중 일시납 보험료 600,000,000원짜리 1건씩을" -/
  f3 : w.baseDate = 20120703
  /-- [s13] 원문: "이 사건 즉시연금보험 중 일시납 보험료 600,000,000원짜리 1건씩" -/
  f4 : w.asset = .other
  /-- [s13] 원문: "이 사건 즉시연금보험 중 일시납 보험료 600,000,000원짜리 1건씩을, 2012. 7. 19. 일시납 보험료 300,000,000원짜리 1건씩을 각 증여하면서" -/
  f5 : w.insurancePolicy = true
  /-- [s13] 원문: "청약철회기간이 경과한 2012. 7. 3." -/
  f6 : ∃ e, w.withdrawEnd = some e ∧ e < 20120703
  /-- [s15] 원문: "그 실질이 납부보험료를 곧바로 증여받은 것과 동일하다고 보아, 원고들에게 각 납입보험료 900,000,000원과 위 781,724,842원의 차액에 관하여 산정한 증여세" -/
  f7 : w.policyUsed = some .premium
  /-- [s19] 원문: "이 사건 즉시연금보험을 해지하여 보험료를 환급받을 수 있는 권리의 가액보다 적은 이상" -/
  f8 : w.annuityLower = some true

theorem holding (w : World) (hf : Findings w) : w.special ≠ some true → PolicyValuedWrong w := by
  intro hs
  obtain ⟨e, he, h1⟩ := hf.f6
  refine ⟨.premium, .surrender, hf.f7, ⟨hf.f5, hs, Or.inl ⟨hf.f8, Or.inr ⟨rfl, Or.inl ⟨e, he, ?_⟩⟩⟩⟩, by decide⟩
  rw [hf.f3]
  exact h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    baseDate := 20120703
    asset := .other
    insurancePolicy := true
    policyUsed := some .premium
    withdrawEnd := some 20120629
    annuityLower := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2015Du53046
