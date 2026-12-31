import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2016-12-29 선고 2014두205 (소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-12-29_2014두205.md` (sha256 `1cc728bf2122457e…`).
문장 대장: `docs/pit20/ledger/2014두205.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C2014Du205

namespace I2

/-!
## 쟁점 2014두205-2 — 검증용(사후 검증)

법원의 결론: 과세(원천징수)의 소득 구분이 적법하다
[s25] 원문: "사업소득의 총수입금액에 해당한다고 본 결론은 앞서 본 법리에 따른 것으로서 정당하고"

이 판결이 스스로 세운 법리로 증명함: indirect_incentive_scope
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "약국을 운영하는 원고" -/
  f1 : w.industry = some .retail
  /-- [s21] 원문: "결제대금의 3%에 해당하는 합계 170,979,255원 상당의 마일리지 또는 캐시백포인트" -/
  f2 : w.payment = some .purchaseReward
  /-- [s21] 원문: "의약품 도매상으로부터 의약품을 구매하면서 그 결제대금의 3%에 해당하는" -/
  f3 : w.rewardOnBusinessPurchase = some true
  /-- [s20] 원문: "현대카드사가 신덕약품 등으로부터 3.5%의 가맹점 수수료를 받아 그중 3% 상당을 원고에게 포인트로 적립해주는 것" -/
  f4 : w.paidThroughThirdParty = some true

theorem holding (w : World) (hf : Findings w) : BusinessIncome w := by
  exact Or.inr (Or.inr (Or.inr (Or.inr ⟨by simp [hf.f1], hf.f2, hf.f3, hf.f4⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    industry := some .retail
    payment := some .purchaseReward
    rewardOnBusinessPurchase := some true
    paidThroughThirdParty := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.IncomeClass.Cases.C2014Du205
