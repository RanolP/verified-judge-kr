import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2017-03-22 선고 2016두57175 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-03-22_2016두57175.md` (sha256 `667e8add54b94efe…`).
문장 대장: `docs/vat17/ledger/2016두57175.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2016Du57175

namespace I1

/-!
## 쟁점 2016두57175-1 — 검증용(사후 검증)

법원의 결론: 매입세액을 공제하지 않는다
[s17] 원문: "원심의 위와 같은 판단은 정당하다"

이 판결이 스스로 세운 법리로 증명함: joint_cost_taxable
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "현대자동차 기업집단에 속한 계열회사이다" -/
  f1 : w.jointTie = some .groupAffiliate
  /-- [s11] 원문: "이 사건 공동연구개발 약정을 체결하여 직전 사업연도 매출액 비율에 따라 기술개발과 관련하여 발생한 전체 공동경비를 분담하고" -/
  f2 : w.jointByEquity = some false
  /-- [m1] 원문: "구 법인세법 시행령(2010. 2. 18. 대통령령 제22035호로 개정되기 전의 것) 제48조 제1항 제2호 (가)목" -/
  f3 : w.citDecreeBefore = some 22035
  /-- [s15] 원문: "과세대상 지출만을 기준으로 직전 사업연도 매출액 비율에 따라 안분하여 원고의 분담비율을 초과하는 금액을 산정한" -/
  f4 : w.excessOver = some .taxablePrior

theorem holding (w : World) (hf : Findings w) : JointCostExcess w := by
  exact ⟨hf.f1, hf.f2, ⟨22035, hf.f3, by decide, by decide⟩, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    jointTie := some .groupAffiliate
    jointByEquity := some false
    citDecreeBefore := some 22035
    excessOver := some .taxablePrior }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2016Du57175
