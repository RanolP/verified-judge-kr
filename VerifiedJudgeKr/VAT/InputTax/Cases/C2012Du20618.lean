import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2014-12-11 선고 2012두20618 (부가가치세등부과처분및제2차납세의무자지정처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-12-11_2012두20618.md` (sha256 `16f9b2229e1bb5ac…`).
문장 대장: `docs/vat17/ledger/2012두20618.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2012Du20618

namespace I2

/-!
## 쟁점 2012두20618-2 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s19] 원문: "원심의 이러한 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: good_faith_supplier
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "이 사건 세금계산서는 위장거래 또는 가공거래에 기인한 것으로 보아야 하므로" -/
  f1 : Item.supplier ∈ w.differs ∨ w.supplied = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "알지 못한 데에 과실이 없다거나 가공거래에 따른 매입가액 상당액이 실지비용으로 지출되었다는 점에 관한 원고 회사의 증명이 부족하다" -/
  a1 : ¬ w.noFaultRecognized

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Barred w := by
  cases hf.f1 with
  | inl h => have h2 : FalseSupplier w := ⟨h, ha.a1⟩; simp [Barred, h2]
  | inr h => have h2 : NoSupply w := h; simp [Barred, h2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplied := some false }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨Or.inr rfl⟩, ⟨by simp [model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.InputTax.Cases.C2012Du20618
