import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2011-02-24 선고 2009두22317 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-02-24_2009두22317.md` (sha256 `099f12c3e0e1aa48…`).
문장 대장: `docs/vat17/ledger/2009두22317.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2009Du22317

namespace I1

/-!
## 쟁점 2009두22317-1 — 보정용

법원의 결론: 매입세액을 공제한다
[s10] 원문: "적법한 상고이유가 될 수 없다"

**미증명** (rule_gap): "사실과 다른 세금계산서에 해당하지 않는다"는 원심 판단이 사실심 전권이라 유지되었다. 규칙에는 그 부존재를 끌어내는 목표가 없고 판단을 전제로 받으면 결론을 되풀이한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "금지금(이하 ‘이 사건 금지금’이라고 한다)을 매입하면서 교부받은 세금계산서 34장" -/
  f1 : w.supplied = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplied := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2009두22317-2 — 보정용

법원의 결론: 매입세액을 공제한다
[s18] 원문: "원고가 국내의 과세거래에 관련된 매입세액의 공제·환급을 주장하는 것은 신의성실의 원칙에 반하는 것이 될 수 없다"

이 판결이 스스로 세운 법리로 증명함: chain_bar_scope
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "원고가 국내의 과세거래에서 교부받은 매입세금계산서의 매입세액에 대한 공제·환급을 주장함" -/
  f1 : w.zeroRatedSales = some false

theorem holding (w : World) (hf : Findings w) : ¬ ChainBar w := by
  intro h
  have := h.1
  simp [hf.f1] at this

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    zeroRatedSales := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.InputTax.Cases.C2009Du22317
