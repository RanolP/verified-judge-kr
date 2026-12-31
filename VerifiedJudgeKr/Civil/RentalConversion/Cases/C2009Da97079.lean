import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2011-04-21 선고 2009다97079 (소유권이전등기등)

원문: precedent-kr `민사/대법원/대법원_2011-04-21_2009다97079.md` (sha256 `a5e148a6b4ef5852…`).
원심: 광주고등법원 2009-11-11 선고 2008나7054, precedent-kr `민사/하급심/광주고등법원_2009-11-11_2008나7054.md` (sha256 `b2646b9df4b739f4…`).
문장 대장: `docs/rent21/ledger/2009다97079.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2009Da97079

namespace I1

/-!
## 쟁점 2009다97079-1 — 보정용

법원의 결론: 그 법이 적용된다
[s13] 원문: "원심이 위와 같이 구 임대주택법 등 관련 법령을 적용한 것은 옳다"

**미증명** (other): 순환. 어느 법이 적용되는지가 다툰 점이라 법원이 적용한 법을 `basis`로 받을 수 없다. 날짜로 정하려면 분양전환일이 있어야 하는데 이 판결문은 "임대의무기간이 경과하자"라고만 적고 날짜를 적지 않았다.
-/

end I1

namespace I2

/-!
## 쟁점 2009다97079-2 — 보정용

법원의 결론: 산정기준을 넘는 범위에서 분양계약이 무효다(초과분 반환)
[s26] 원문: "원심이 구 임대주택법 등 관련 법령에서 정한 분양전환가격 산정기준을 위반한 가격으로 체결된 분양계약은 그 산정기준의 범위 내에서만 유효하고 이를 초과하는 부분은 무효로 보아야 한다는 취지로 판단한 것은 정당하고"

**미증명** (no_facts): 전용면적 85제곱미터 이하라는 구절과 분양전환일이 없어 `PriceRegulated`가 서지 않는다. 계약 가격과 정당한 가격의 금액도, 이 사건 가격이 기준을 초과한다고 직접 인정한 구절도 없다(s11은 심리 대상을 "위반하여 분양계약을 체결한 경우"라고 소개할 뿐이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s43] 원문: "이 사건과 같이 구 임대주택법 제15조 등 관련 법령에 의하여 공공건설임대주택의 분양전환 시 분양전환가격을 산정하는 경우" -/
  f1 : w.publicBuilt = some true
  /-- [s11] 원문: "원고들에게 해당 임대주택을 우선분양전환하면서" -/
  f2 : w.priorityBuyer = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.over85 = some false → PriceRuleInForce w → PriceRegulated w := by
  intro h85 hd
  exact Or.inl ⟨hf.f1, h85, hf.f2, hd⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    priorityBuyer := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2009다97079-3 — 보정용

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s36] 원문: "같은 취지의 원심의 판단은 정당하고"

**미증명** (no_facts): 법원의 결론은 건축비가 표준건축비의 범위 안에서 실제로 투입된 건축비를 뜻한다는 해석(s35)이다. 그 해석은 규칙 `CostOk`에 들어 있으나, 산정에 쓴 건축비·표준건축비·실제 건축비의 금액이 판결문에 없어 이 사건의 산정이 기준에 맞는지 어긋나는지는 끌어낼 수 없다.
-/

end I3

namespace I4

/-!
## 쟁점 2009다97079-4 — 보정용

법원의 결론: 분양전환가격의 택지비로 볼 금액은 그 기준에 따른 금액이다
[s44] 원문: "같은 취지의 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: land_self_discount
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s43] 원문: "이 사건과 같이 구 임대주택법 제15조 등 관련 법령에 의하여 공공건설임대주택의 분양전환 시 분양전환가격을 산정하는 경우" -/
  f1 : w.publicBuilt = some true
  /-- [원심 광주고등법원 2009-11-11 선고 2008나7054 · a152] 원문: "이 사건 아파트의 택지가 택지개발촉진법에 따라 주공이 개발한 토지임은 당사자 사이에 다툼이 없고"
  상급심이 수긍함: [s44] "같은 취지의 원심의 판단은 정당하고" -/
  f2 : w.land = some (.selfDeveloped .landPromotion)

theorem holding (w : World) (hf : Findings w) : LandCostIs w .discountedSupply := by
  exact ⟨hf.f1, Or.inr ⟨.landPromotion, hf.f2, Or.inl ⟨trivial, rfl⟩⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    land := some (.selfDeveloped .landPromotion) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Civil.RentalConversion.Cases.C2009Da97079
