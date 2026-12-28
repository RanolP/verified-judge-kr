import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2003-02-26 선고 2001다68990 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2003-02-26_2001다68990.md` (sha256 `3ebcc43fc548835a…`).
문장 대장: `docs/broker33/ledger/2001다68990.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2001Da68990

namespace I1

/-!
## 쟁점 2001다68990-1 — 보정용

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임) 또는 중개보조원 자신의 불법행위책임이 있다
[s21] 원문: "피고의 과실과 원고의 손해 사이의 상당인과관계를 인정하였는바, 기록에 비추어 살펴보면 상당인과관계에 관한 원심의 판단은 수긍할 만하고"

**미증명** (no_facts): 순환: 피고가 상고심에서 다툰 것이 상당인과관계인데, 인과관계는 법원의 결론으로만 나오고 규칙에 이를 사실에서 끌어내는 길이 없다. 인과관계를 뺀 나머지 요건은 모두 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "부동산 중개업을 하는 피고" -/
  f1 : w.defendant = some .broker
  /-- [s13] 원문: "피고는 소외 2의 권리를 확인해 보지 않은 채 소외 2의 말만 믿고 원고에게" -/
  f2 : w.actor = some .broker
  /-- [s10] 원문: "추첨을 통해 ○○아파트 1001호를 분양받은 후" -/
  f3 : w.object = some .designatedUnit
  /-- [s14] 원문: "피고의 소개로 소외 2와 사이에" -/
  f4 : w.dealRole = some .intermediary
  /-- [s13] 원문: "원고 경영의 커피전문점을 교환할 것을 소개하였다" -/
  f5 : w.stage = some .forming
  /-- [s13] 원문: "소외 2의 권리를 확인해 보지 않은 채" -/
  f6 : w.item = some .rights
  /-- [s14] 원문: "위 아파트 1001호의 가액을 1억 8,000만 원으로 평가하여 소외 2로부터 양도받는 대신" -/
  f7 : w.clientSide = some .acquirer
  /-- [s13] 원문: "피고는 소외 2의 권리를 확인해 보지 않은 채 소외 2의 말만 믿고" -/
  f8 : w.investigated = some false
  /-- [s14] 원문: "원고는 1996. 6. 28. 피고의 소개로 소외 2와 사이에" -/
  f9 : w.victim = some .party

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "1억 8,000만 원의 손해를 입었으므로" -/
  a1 : w.damage

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.defendant = some .broker ∧ Attributed w ∧ LiabilityAct w ∧ ExplanationBreach w ∧ Fault w ∧ w.victim = some .party ∧ w.damage := by
  have hb : ExplanationBreach w := ⟨by simp [DutyItem, hf.f6], hf.f7, Or.inr (Or.inl hf.f8)⟩
  exact ⟨hf.f1, Or.inl hf.f2, Or.inl (brokerageAct_of_forming w (objectOk_of w hf.f3 (by simp [Obj.Covered])) hf.f4 hf.f5), hb, Or.inr (Or.inl (Or.inl hb)), hf.f9, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .broker
    actor := some .broker
    object := some .designatedUnit
    dealRole := some .intermediary
    stage := some .forming
    item := some .rights
    clientSide := some .acquirer
    investigated := some false
    victim := some .party
    damage := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2001다68990-2 — 보정용

법원의 결론: 과실상계를 한다
[s19] 원문: "원고의 과실을 참작하여 피고의 책임 비율을 손해의 50%로 제한한다고 판단하였는바, 과실상계의 사유 및 비율에 관한 원심의 판단은 모두 정당하고"

**미증명** (no_facts): 순환: 원고의 상고이유가 과실상계의 사유를 다투었고, 규칙은 피해자의 과실(victimCareless)을 평가로만 받는다. 피고가 고의의 불법행위에 가담하지 않았다는 사실은 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "부동산 중개업을 하는 피고" -/
  f1 : w.defendant = some .broker
  /-- [s17] 원문: "피고가 소외 2의 말을 그대로 믿고 원고와 소외 2 사이의 교환계약을 중개하였을 뿐이고" -/
  f2 : w.defendantIsCulprit = some false
  /-- [s19] 원문: "만연히 피고의 말만을 믿고 섣불리 계약을 체결한" -/
  f3 : w.reliedOn = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .broker
    defendantIsCulprit := some false
    reliedOn := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C2001Da68990
