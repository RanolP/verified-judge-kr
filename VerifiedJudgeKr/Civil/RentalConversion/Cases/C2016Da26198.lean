import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2020-08-27 선고 2016다26198 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2020-08-27_2016다26198.md` (sha256 `f3526010efa46071…`).
문장 대장: `docs/rent21/ledger/2016다26198.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2016Da26198

namespace I1

/-!
## 쟁점 2016다26198-1 — 검증용(사후 검증)

법원의 결론: 상한가격(표준건축비 상한)의 산정이 기준에 맞는다
[s12] 원문: "이러한 원심의 판단에 상고이유와 같이 분양전환가격의 상한가격 산정에 관한 법리를 오해하여 판결에 영향을 미친 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: cap_depreciation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 아파트의 분양전환 당시 표준건축비에 따라 산정가격을 계산한 뒤" -/
  f1 : w.capBuild = some .standardAtConversion
  /-- [s11] 원문: "최초 입주자 모집 당시 주택가격을 토대로 한 ‘임대기간 중의 감가상각비’를 공제하였다" -/
  f2 : w.capDepBase = some .priceAtRecruit

theorem holding (w : World) (hf : Findings w) : CapBasisOk w := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    capBuild := some .standardAtConversion
    capDepBase := some .priceAtRecruit }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2016다26198-2 — 검증용(사후 검증)

법원의 결론: 산정기준을 넘는 범위에서 분양계약이 무효다(초과분 반환)
[s40] 원문: "피고가 우선분양전환권자인 원고들로부터 지급받은 분양대금이 구 임대주택법 등 관련 법령에 따라 산정한 분양전환가격을 초과한다면 그 초과하는 범위에서 분양계약은 무효이고"

**미증명** (no_facts): 공공건설임대주택이고 전용면적이 85제곱미터 이하라는 사실을 이 아파트에 대해 적은 구절과 분양전환일이 없어 `PriceRegulated`가 서지 않는다. 원심 판단도 "초과한다면"이라는 가정이고, 정당한 가격의 산정이 다툰 점이며 그 부분이 파기환송되어 초과 판단을 `exceedsJudged`로 받을 수 없다(순환).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s40] 원문: "우선분양전환권자인 원고들로부터 지급받은 분양대금" -/
  f1 : w.priorityBuyer = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorityBuyer := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2016다26198-3 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s61] 원문: "원심의 판단에 상고이유와 같이 취득세 과세표준과 분양전환가격 산정의 기준이 되는 실제 건축비의 해석에 관한 법리를 오해하거나"

**미증명** (rule_gap): 규칙은 실제 건축비(`costActual`)를 금액으로만 받고 무엇으로 증명하는지는 다루지 않는다. 산정에 쓴 건축비·표준건축비·실제 건축비의 금액도 판결문에 없다.
-/

end I3

namespace I4

/-!
## 쟁점 2016다26198-4 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s68] 원문: "선납금에 대한 기간이자를 가산하지 않은 것은 택지비 산정과 관련한 기간이자에 관한 법리를 오해한 위법이 있다"

**미증명** (rule_gap): 규칙은 택지비의 항목별 산정을 다루지 않는다(Rules.lean "다루지 않는 것"). 법원의 결론은 선납할인금을 공제한 실제 납부 대금에 선납일부터 입주자모집공고 후 6개월까지의 기간이자를 가산해야 한다는 것이다.
-/

end I4

end VJK.Civil.RentalConversion.Cases.C2016Da26198
