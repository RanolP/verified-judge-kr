import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2009-05-14 선고 2007두4896 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-05-14_2007두4896.md` (sha256 `13045b0cbeb6f1ce…`).
문장 대장: `docs/vat17/ledger/2007두4896.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2007Du4896

namespace I1

/-!
## 쟁점 2007두4896-1 — 보정용

법원의 결론: 매입세액을 공제한다
[s12] 원문: "이 사건 세금계산서가 사실과 다르게 기재된 세금계산서가 아니라고 본 결론에 있어서는 정당하고"

**미증명** (rule_gap): 다툼은 용역을 공급받는 사업장이 서울사무소인지다. 규칙에는 계약·대금지급에서 공급받는 사업장을 정하는 요건과 "사실과 다르지 않다"는 목표가 없고, 그 판단을 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 세금계산서를 교부받았음" -/
  f1 : w.invoiceReceived = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    invoiceReceived := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2007두4896-2 — 보정용

법원의 결론: 매입세액을 공제한다
[s17] 원문: "위와 같은 원심의 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "이 사건 사업장 내에서의 과세사업과 면세사업간의" -/
  f1 : w.runsTaxable = some true
  /-- [s16] 원문: "이 사건 사업장 내에서의 과세사업과 면세사업간의" -/
  f2 : w.runsExempt = some true
  /-- [s16] 원문: "이 사건 관리용역은 이 사건 사업장의 물류창고를 유지하고 운영하기 위한 것이므로 그로부터 발생한 이 사건 공통매입세액은 이 사건 사업장에만 귀속되는 것임이 분명하고" -/
  f3 : w.servesUnitOnly = some true
  /-- [s16] 원문: "이 사건 사업장만의 총공급가액에 대한 면세공급가액의 비율에 의하여 안분계산하여야 한다고 전제한 다음, 그 비율이 100분의 5 미만이므로" -/
  f4 : w.unitExemptUnder5 = some true
  /-- [m1] 원문: "구 부가가치세법 시행령(2009. 2. 4. 대통령령 제21304호로 개정되기 전의 것) 제61조 제1항, 제3항 제1호" -/
  f5 : w.vatDecreeBefore = some 21304

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "실지귀속만이 구분되지 아니한다는" -/
  a1 : w.indivisible

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : SmallExemptShare w := by
  exact ⟨hf.f1, hf.f2, ha.a1, hf.f3, hf.f4, 21304, hf.f5, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    runsTaxable := some true
    runsExempt := some true
    indivisible := True
    servesUnitOnly := some true
    unitExemptUnder5 := some true
    vatDecreeBefore := some 21304 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.InputTax.Cases.C2007Du4896
