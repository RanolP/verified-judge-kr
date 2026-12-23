import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 2007-11-15 선고 2005두5604 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-11-15_2005두5604.md` (sha256 `a73db83ffcee4b23…`).
문장 대장: `docs/inh13/ledger/2005두5604.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C2005Du5604

namespace I1

/-!
## 쟁점 2005두5604-1 — 보정용

법원의 결론: 그 항목에 관한 과세가액 산정이 적법하다(가산·산입이 정당하거나 공제 부인이 정당하다)
[s20] 원문: "합계 1,105,924,630원을 증여받았다고 판단하였는바, 위 법리와 기록에 비추어 살펴보면, 원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍할 수 있다"

**미증명** (no_facts): 증여 사실과 금액만 있다. 증여시기와 상속개시일, 수증자인 원고가 상속인인지 말하는 문장이 없고, 증여가 합산기간 안이라는 판단 구절도 없다. 참조조문의 '법률 제5582호로 개정되기 전의 것' 표기는 제14조 제1항 제3호에만 붙어 있어 제13조의 판을 정하는 사실로 쓰지 않았다. GiftInPeriod w를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "원고는 망인으로부터 이 사건 매매대금 중 위 예금계좌에 입금된 715,924,630원과 위 예금계좌에 입금되지 않은 채 직접 원고의 다른 계좌에 입금되거나 원고가 배서하여 사용한 수표금액 390,000,000원의 합계 1,105,924,630원을 증여받았다고 판단하였는바" -/
  f1 : w.giftMade = true
  /-- [s20] 원문: "합계 1,105,924,630원을 증여받았다고 판단하였는바" -/
  f2 : w.giftValue = some 1105924630

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    giftMade := true
    giftValue := some 1105924630 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005두5604-2 — 보정용

법원의 결론: 그 항목에 관한 과세가액 산정이 적법하다(가산·산입이 정당하거나 공제 부인이 정당하다)
[s25] 원문: "원심의 위와 같은 사실인정과 판단은 정당하다"

**미증명** (no_facts): 용도가 객관적으로 명백하다는 주장을 입증부족으로 배척한 판단만 있다. 기간·금액 기준(ThresholdMet w)에 필요한 처분(인출) 금액, 처분 시기, 상속개시일, 제15조에 붙은 개정 표기가 판결문에 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s24] 원문: "위 금원은 그 용도가 객관적으로 명백하므로 상속세 과세가액에서 제외되어야 한다는 원고의 주장에 대하여, 그 판시와 같은 입증부족을 이유로 배척하면서" -/
  a1 : w.usageUnclear

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    usageUnclear := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2005두5604-3 — 보정용

법원의 결론: 그 항목에 관한 과세가액 산정이 적법하다(가산·산입이 정당하거나 공제 부인이 정당하다)
[s35] 원문: "원심의 위와 같은 사실인정과 판단에 상고이유에서 주장하는 바와 같은 채증법칙 위배나 보증채무에 관한 법리오해 등의 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: guaranty
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "망인의 사망 당시 위 연대보증채무의 주채무자인" -/
  f1 : w.item = .guaranty

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s34] 원문: "소외 2 주식회사가 변제불능의 상태에 있었다고 단정하기 어렵다는 이유로 위 주장을 배척하였다" -/
  a1 : ¬ w.principalInsolvent

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Deductible w := by
  apply not_deductible_of_not_resident_rule
  simp only [ResidentDeduction, hf.f1]
  exact fun h => ha.a1 h.2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .guaranty }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2005두5604-4 — 보정용

법원의 결론: 그 항목에 관한 과세가액 산정이 적법하다(가산·산입이 정당하거나 공제 부인이 정당하다)
[s38] 원문: "망인이 실제 위 채무를 부담하였다고 단정하기 어렵다는 이유로 위 주장을 배척하였는바, 관련증거를 기록에 비추어 살펴보면, 원심의 위와 같은 사실인정과 판단은 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "망인이 실제 위 채무를 부담하였다고 단정하기 어렵다" -/
  f1 : w.item = .debt
  /-- [s38] 원문: "망인이 실제 위 채무를 부담하였다고 단정하기 어렵다" -/
  f2 : w.owed = false

theorem holding (w : World) (hf : Findings w) : ¬ Deductible w := by
  apply not_deductible_of_not_resident_rule
  simp [ResidentDeduction, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .debt
    owed := false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Gift.EstateBase.Cases.C2005Du5604
