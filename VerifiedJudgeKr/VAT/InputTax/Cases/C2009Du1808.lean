import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2009-06-11 선고 2009두1808 (부가가치세과세처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-06-11_2009두1808.md` (sha256 `b0f6aeffe23307e8…`).
문장 대장: `docs/vat17/ledger/2009두1808.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2009Du1808

namespace I1

/-!
## 쟁점 2009두1808-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s10] 원문: "원고가 이 사건 명의위장매입과 관련한 세금계산서상의 명의자가 실제공급자가 아님을 알지 못했거나, 알지 못한 데에 과실이 없다고 인정되지 아니한다고 하여 그 매입세액을 공제 내지 환급 받을 수 없다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: good_faith_supplier
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 명의위장매입과 관련한 세금계산서상의 명의자가 실제공급자가 아님" -/
  f1 : Item.supplier ∈ w.differs

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "알지 못한 데에 과실이 없다고 인정되지 아니한다" -/
  a1 : ¬ w.noFaultRecognized

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Barred w := by
  have h : FalseSupplier w := ⟨hf.f1, ha.a1⟩
  simp [Barred, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    differs := [Item.supplier] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2009두1808-2 — 보정용

법원의 결론: 매입세액을 공제한다
[s17] 원문: "폐업일을 소유권이전등기 경료일이나 이 사건 건물의 인도일로 판단한 것은 부가가치세법상 사업의 폐지에 대한 법리를 오해한 위법이 있다"

**미증명** (rule_gap): 다툼은 실질적 폐업일이 언제인지(폐업 후 매입인지)다. 규칙에는 폐업 후 매입의 불공제 사유도 그 부존재를 보이는 목표도 없다.
-/

end I2

end VJK.VAT.InputTax.Cases.C2009Du1808
