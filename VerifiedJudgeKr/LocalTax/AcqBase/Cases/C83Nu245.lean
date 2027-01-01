import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 1985-02-26 선고 83누245 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-02-26_83누245.md` (sha256 `c2dccefbe6e1cfe2…`).
원심: 서울고등법원 1983-03-24 선고 82구456, precedent-kr `일반행정/하급심/서울고등법원_1983-03-24_82구456.md` (sha256 `70d842d5068a0299…`).
문장 대장: `docs/acq10/ledger/83누245.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C83Nu245

namespace I2

/-!
## 쟁점 83누245-2 — hold-out(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s21] 원문: "이는 위에서 말하는 사실상의 취득가격의 일부를 이루는 것으로 봄이 상당하다 할 것인바"

**미증명** (rule_gap): 순환: 연체료가 실질적으로 취득을 위하여 지급한 금액이어서 사실상의 취득가격에 드는지가 피고의 상고이유이자 유일한 다툼이다(s17~s23). 대법원의 그 판단(s21)을 paidAsPrice로 받으면 결론을 받는 것이 된다. 매매대금 지급의 지체로 가산해 지급한 돈이라는 사실에서 이를 끌어내는 규칙은 없다. 제5항 제1호 사유가 충족된다는 것과, 실질적으로 취득을 위하여 지급한 금액이라면 과세표준에 넣은 것이 적법하다는 조건문까지만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s15] 원문: "원고가 이 사건 부동산을 소외 서울특별시로부터 1981.3.23 취득한 다음" -/
  f3 : w.acqDate = 19810323
  /-- [s15] 원문: "원고가 이 사건 부동산을 소외 서울특별시로부터 1981.3.23 취득한 다음" -/
  f4 : w.fromState = some true
  /-- [s21] 원문: "이 사건 부동산의 매매대금지급의 지체로 인한 연체료" -/
  f5 : w.cause = some .sale
  /-- [s21] 원문: "이 사건 부동산의 매매대금지급의 지체로 인한 연체료" -/
  f6 : w.costKind = some .lateFee
  /-- [원심 서울고등법원 1983-03-24 선고 82구456 · a13] 원문: "위 매매 대금에다 원고가 지급한 위 연체이자를 합한 금43,734,725원이고, 따라서 이를 이 사건 취득세의 과세표준액으로 보아야 한다고 하면서 그 세액을 금874,694원(43,734,725 × 0.02)으로 산출한 다음"
  상급심에서 파기·배척되지 않음: 처분의 경위와 매매·지급 사실로 원심이 "당사자 사이에 다툼이 없고 … 각 인정할 수 있고"라며 인정했다. 상고심은 연체료가 사실상의 취득가격에 드는지라는 법리만 달리 보아 파기했고 이 사실은 그대로 두었다. -/
  f7 : w.costInBase = some true
  /-- [원심 서울고등법원 1983-03-24 선고 82구456 · a11] 원문: "원고는 위 잔대금 지급기일까지 위 잔대금을 납부하지 못하고 있다가 1981. 3. 23.에 이르러서야 위 잔대금 36,010,000원과 그 동안의 연체이자 금3,674,725원을 소외 서울특별시에 지급한 다음"
  상급심에서 파기·배척되지 않음: 처분의 경위와 매매·지급 사실로 원심이 "당사자 사이에 다툼이 없고 … 각 인정할 수 있고"라며 인정했다. 상고심은 연체료가 사실상의 취득가격에 드는지라는 법리만 달리 보아 파기했고 이 사실은 그대로 두었다. -/
  f8 : w.costBeforeAcq = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : GroundMet w .state ∧ (w.paidAsPrice → CostLawful w) := by
  refine ⟨⟨?_, hf.f4⟩, fun h => costLawful_of_in w .asPrice hf.f7 hf.f8 (Or.inl h) ?_⟩
  · simp [lawOn, hf.f1, hf.f3]
  · simp [NamedOut, hf.f6, decOn, hf.f2, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acqDate := 19810323
    fromState := some true
    cause := some .sale
    costKind := some .lateFee
    costInBase := some true
    costBeforeAcq := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.AcqBase.Cases.C83Nu245
