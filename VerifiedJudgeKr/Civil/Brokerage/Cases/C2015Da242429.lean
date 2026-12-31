import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2018-02-13 선고 2015다242429 (임차권확인등)

원문: precedent-kr `민사/대법원/대법원_2018-02-13_2015다242429.md` (sha256 `3d4c8a7f8ce864ff…`).
문장 대장: `docs/broker33/ledger/2015다242429.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2015Da242429

namespace I1

/-!
## 쟁점 2015다242429-1 — 검증용(사후 검증)

법원의 결론: 과실상계를 한다
[s22] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같은 법리오해 등의 잘못이 없다"

**미증명** (rule_gap): 과실상계를 한다는 것은 상고한 피고들이 다투지 않았다. 다툰 것은 피고들의 책임범위를 개별적으로 판단한 것이 위법한지(s16)와 책임의 정도가 지나치게 무거운지(s23)다. 규칙은 과실상계를 하는지만 정하고, 고용했을 뿐 가담하지 않은 개업공인중개사의 책임을 그 사정까지 고려해 따로 60%로 제한할 수 있는지와 그 비율이 적정한지는 담고 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "피고 2는 피고 3의 사용자인 개업공인중개사" -/
  f1 : w.defendant = some .broker
  /-- [s20] 원문: "피고 2가 중개보조원을 고용하였을 뿐 불법행위에 가담하지 않았다는 등의 사정" -/
  f2 : w.defendantIsCulprit = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "피해자인 원고에게도 과실이 있다는 이유로" -/
  a1 : w.victimCareless

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .broker
    defendantIsCulprit := some false
    victimCareless := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2015다242429-2 — 검증용(사후 검증)

법원의 결론: 과실상계를 한다
[s22] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같은 법리오해 등의 잘못이 없다"

**미증명** (rule_gap): 과실상계를 한다는 것은 상고한 피고들이 다투지 않았다. 다툰 것은 피고들의 책임범위를 개별적으로 판단한 것이 위법한지(s16)와 책임의 정도가 지나치게 무거운지(s23)다. 규칙은 과실상계를 하는지만 정하고, 과실로 가담한 중개보조원의 책임범위를 다른 공동불법행위자와 따로 70%로 정할 수 있는지와 그 비율이 적정한지는 담고 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "중개보조원인 피고 3" -/
  f1 : w.defendant = some .employee
  /-- [s19] 원문: "고의가 있는 소외 2와 공동으로 불법행위를 하였으나 과실에 의한 불법행위에 해당하고" -/
  f2 : w.defendantIsCulprit = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "피해자인 원고에게도 과실이 있다는 이유로" -/
  a1 : w.victimCareless

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .employee
    defendantIsCulprit := some false
    victimCareless := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2015다242429-3 — 검증용(사후 검증)

법원의 결론: 과실상계를 한다
[s22] 원문: "피고 3, 피고 2, 소외 3의 책임범위를 개별적으로 정한 원심의 위와 같은 판단에 상고이유 주장과 같은 법리오해 등의 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: lighter_limit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "피고 2가 중개보조원을 고용하였을 뿐 불법행위에 가담하지 않았다는 등의 사정" -/
  f1 : w.defendantIsCulprit = some false
  /-- [s20] 원문: "피고 2는 피고 3의 사용자인 개업공인중개사" -/
  f2 : w.defendant = some .broker
  /-- [s20] 원문: "위 피고들의 책임을 60%로 제한하였다" -/
  f3 : w.brokerSharePct = some 60
  /-- [s19] 원문: "피고 3의 책임을 70%로 제한하였다" -/
  f4 : w.employeeSharePct = some 70

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "피해자인 원고에게도 과실이 있다는 이유로" -/
  a1 : w.victimCareless

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : LighterLimitAllowed w := by
  exact ⟨hf.f2, ha.a1, 60, 70, hf.f3, hf.f4, Or.inr ⟨by decide, hf.f1⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .broker
    defendantIsCulprit := some false
    victimCareless := True
    brokerSharePct := some 60
    employeeSharePct := some 70 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.Brokerage.Cases.C2015Da242429
