import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2023-06-01 선고 2019두58766 (부가가치세경정거부처분취소청구)

원문: precedent-kr `세무/대법원/대법원_2023-06-01_2019두58766.md` (sha256 `f1b0b01cc8d8648e…`).
문장 대장: `docs/vat29/ledger/2019두58766.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2019Du58766

namespace I1

/-!
## 쟁점 2019두58766-1 — 검증용(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s28] 원문: "원심의 이러한 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "결제대금에서 제휴사들로부터 부여 또는 적립받은 포인트" -/
  f1 : w.item = .deductedUnderTerms
  /-- [s13] 원문: "상당액을 공제해 주었다" -/
  f2 : w.directlyDeducted = some true
  /-- [s14] 원문: "적립한 포인트를 1포인트당 1원으로 환산하여 사용할 수 있다" -/
  f3 : w.tiedToSupplyTerms = some true

theorem holding (w : World) (hf : Findings w) : ¬ Included w := by
  simp [Included, MethodAllowed, PassThrough, DiscountExcluded, LateChargeInBase, GrantExcluded, TipExcluded, MileageRuleInForce, hf.f1, hf.f2, hf.f3] <;> omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .deductedUnderTerms
    directlyDeducted := some true
    tiedToSupplyTerms := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I3

/-!
## 쟁점 2019두58766-3 — 검증용(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함된다
[s34] 원문: "복지포인트 사용액이 에누리액에 해당하지 않는다는 원심의 결론은 정당하고"

**미증명** (other): 복지포인트 사용액이 고객 몫 대금을 제휴사가 대신 낸 것인지, 결제 조건에 따른 직접 공제(에누리)인지가 다툼이다. 어느 사실 형태로 적느냐가 곧 답이고, 대법원은 원심 이유에 부적절한 부분이 있다면서 자기 이유를 밝히지 않아 가를 기준이 없다.
-/

end I3

end VJK.VAT.TaxBase.Cases.C2019Du58766
