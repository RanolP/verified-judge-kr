import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2003-04-25 선고 2001두6586 (부가가치세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-04-25_2001두6586_6593_6609_6616_6623_6630_6647_6654_6661.md` (sha256 `a28a2eeb82b1a55b…`).
문장 대장: `docs/vat29/ledger/2001두6586.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2001Du6586

namespace I1

/-!
## 쟁점 2001두6586-1 — 보정용

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s10] 원문: "원심의 위와 같은 인정 및 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: discountAnyTime
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "017 서비스 망에 가입하여 1년 이상 사용할 것을 조건으로 이 사건 대리점이 소비자들에게 이 사건 할인판매를 하도록 권장하면서 이 사건 할인액을 공급가액에서 공제해 주기로 약정한 사실" -/
  f1 : w.item = .deductedUnderTerms
  /-- [s9] 원문: "이 사건 할인액을 공급가액에서 공제해 주기로 약정" -/
  f2 : w.directlyDeducted = some true
  /-- [s9] 원문: "017 서비스 망에 가입하여 1년 이상 사용할 것을 조건으로" -/
  f3 : w.tiedToSupplyTerms = some true
  /-- [s9] 원문: "미수금의 결제나 약정기일 전의 결제와 관련하여 할인율이 정해진 것이 아니라 017 서비스 망 가입을 조건으로 한 것" -/
  f4 : w.settlementDiscount = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "그 할인액에 상당하는 재화가치의 일부를 원고가 면세사업인 이동전화사업을 위하여 직접 사용·소비하였다고 할 수 없다" -/
  a1 : ¬ w.selfUsedDiscountedGoods

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Included w := by
  simp [Included, DiscountExcluded, hf.f1, hf.f2, hf.f3, hf.f4, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .deductedUnderTerms
    directlyDeducted := some true
    tiedToSupplyTerms := some true
    settlementDiscount := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.TaxBase.Cases.C2001Du6586
