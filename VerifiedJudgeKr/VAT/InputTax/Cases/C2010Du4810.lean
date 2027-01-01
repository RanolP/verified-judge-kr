import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2012-11-29 선고 2010두4810 (부가가치세가산세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-11-29_2010두4810.md` (sha256 `3ce51cdf39a8d426…`).
원심: 대전고등법원 2010-01-28 선고 2009누2588, precedent-kr `세무/하급심/대전고등법원_2010-01-28_2009누2588.md` (sha256 `fec42242c5912609…`).
문장 대장: `docs/vat17/ledger/2010두4810.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2010Du4810

namespace I1

/-!
## 쟁점 2010두4810-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s13] 원문: "면세사업에 관련된 매입세액을 산출한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: apportion_decree
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [원심 대전고등법원 2010-01-28 선고 2009누2588 · a16] 원문: "과세사업(골프장 운영을 통한 수익사업)"
  상급심에서 파기·배척되지 않음: 원심이 당사자 사이에 다툼이 없는 사실로 인정했고, 이 법원은 쌍방의 상고를 모두 기각했다. 상고이유는 안분계산 규정의 법적 성질과 면세 관련 매입가액의 범위만 다투었다. -/
  f1 : w.runsTaxable = some true
  /-- [원심 대전고등법원 2010-01-28 선고 2009누2588 · a16] 원문: "면세사업(토지매각사업)을 겸영하고 있다"
  상급심에서 파기·배척되지 않음: 원심이 당사자 사이에 다툼이 없는 사실로 인정했고, 이 법원은 쌍방의 상고를 모두 기각했다. 상고이유는 안분계산 규정의 법적 성질과 면세 관련 매입가액의 범위만 다투었다. -/
  f2 : w.runsExempt = some true
  /-- [원심 대전고등법원 2010-01-28 선고 2009누2588 · a73] 원문: "2007년 제2기의 과세기간 중 과세사업 및 면세사업과 관련된 공급이 없어 매출가액이 전혀 발생하지 아니한 사실"
  상급심에서 파기·배척되지 않음: 원심이 당사자 사이에 다툼이 없는 사실로 인정했고, 이 법원은 쌍방의 상고를 모두 기각했다. 상고이유는 안분계산 규정의 법적 성질과 면세 관련 매입가액의 범위만 다투었다. -/
  f3 : w.bothSupplied = some false
  /-- [원심 대전고등법원 2010-01-28 선고 2009누2588 · a100] 원문: "공통매입가액(37,092,734,000원)을 제외한 1,248,830,000원"
  상급심이 수긍함: [s13] "면세사업에 관련된 매입세액을 산출한 것은 정당하고" -/
  f4 : w.separatePurchases = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.buildingAreaSplit = none
  /-- [s13] 원문: "같은 항 제1호를 적용하여 원고의 이 사건 과세기간의 공통매입세액 중 면세사업에 관련된 매입세액을 산출한" -/
  f6 : w.appliedBase = some .purchases
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.unitExemptUnder5 = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.apportionUnfit = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [원심 대전고등법원 2010-01-28 선고 2009누2588 · a74] 원문: "기업도시개발 관련 및 기타 관리비 관련 매입가액(합계 37,092,734,000원)은 공통매입가액에"
  상급심에서 파기·배척되지 않음: 원심이 당사자 사이에 다툼이 없는 사실로 인정했고, 이 법원은 쌍방의 상고를 모두 기각했다. 상고이유는 안분계산 규정의 법적 성질과 면세 관련 매입가액의 범위만 다투었다. -/
  a1 : w.indivisible

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ApportionedBy w := by
  exact ⟨hf.f1, hf.f2, ha.a1, by simp [hf.f7], by simp [hf.f8], .purchases, by simp [lawfulBase, hf.f3, hf.f4, hf.f5], hf.f6⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    runsTaxable := some true
    runsExempt := some true
    indivisible := True
    bothSupplied := some false
    separatePurchases := some true
    appliedBase := some .purchases }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2010Du4810
