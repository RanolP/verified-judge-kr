import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2012-11-29 선고 2012다69654 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2012-11-29_2012다69654.md` (sha256 `23753e743c0e24b6…`).
문장 대장: `docs/broker33/ledger/2012다69654.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2012Da69654

namespace I1

/-!
## 쟁점 2012다69654-1 — 보정용

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임) 또는 중개보조원 자신의 불법행위책임이 있다
[s10] 원문: "이러한 원심의 판단은 정당하다고 수긍할 수 있고, 거기에 상고이유 주장과 같이 중개업자의 주의의무, 손해배상에서의 인과관계에 관한 법리를 오해하여 판결에 영향을 미친 위법이 없다"

**미증명** (vocab_gap): 순환: 잔금 부분까지 중개행위로 인한 손해인지가 상고이유로 다투어졌으므로(s9·s10) 인과관계의 평가(causation)를 전제로 받을 수 없고, 이를 끌어낼 값 필드가 없다. 피고가 공제사업자라는 점과 공제 가입을 말하는 인정사실도 없다
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "이 사건 주택에 관한 등기부등본상 이 사건 주택의 소유자는" -/
  f1 : w.object = some .building
  /-- [s9] 원문: "소외 1, 소외 2의 중개에 따라 체결된 이 사건 임대차계약" -/
  f2 : w.dealRole = some .intermediary
  /-- [s8] 원문: "원고측으로 하여금 이 사건 임대차계약을 체결하고 아무런 임대권한 없는 소외 3에게 5,000만 원의 임차보증금을 지급하도록 한" -/
  f3 : w.stage = some .forming
  /-- [s8] 원문: "중개업자인 소외 1, 소외 2가" -/
  f4 : w.actor = some .broker
  /-- [s8] 원문: "이 사건 주택의 소유자 및 소외 3의 대리권에 대한 조사·확인의무" -/
  f5 : w.item = some .rights
  /-- [s8] 원문: "원고측으로 하여금 이 사건 임대차계약을 체결하고 아무런 임대권한 없는 소외 3에게 5,000만 원의 임차보증금을 지급하도록 한" -/
  f6 : w.clientSide = some .acquirer
  /-- [s22] 원문: "임대차계약의 특약사항으로 잔금 지급일에 소외 5를 대면하기로 하였음에도" -/
  f7 : w.victim = some .party
  /-- [s8] 원문: "이 사건 주택의 소유자 및 소외 3의 대리권에 대한 조사·확인의무를 이행하지 아니한 채 소외 3의 말만 믿고" -/
  f8 : w.investigated = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Attributed w ∧ LiabilityAct w ∧ ExplanationBreach w ∧ w.victim = some .party := by
  exact ⟨Or.inl hf.f4, Or.inl (brokerageAct_of_forming w (objectOk_of w hf.f1 (by simp [Obj.Covered])) hf.f2 hf.f3),
    ⟨by simp [DutyItem, hf.f5], hf.f6, Or.inr (Or.inl hf.f8)⟩, hf.f7⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    dealRole := some .intermediary
    stage := some .forming
    actor := some .broker
    item := some .rights
    clientSide := some .acquirer
    victim := some .party
    investigated := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2012다69654-2 — 보정용

법원의 결론: 과실상계를 한다
[s24] 원문: "원심이 이러한 사정을 과실상계사유로 전혀 참작하지 아니하고 피고의 과실상계 주장을 배척한 것은 현저히 불합리하다고 하지 않을 수 없다"

**미증명** (vocab_gap): 순환: 원고에게 과실상계할 과실이 있는지가 바로 다투어진 점이고, 규칙은 그 평가(victimCareless)를 그대로 요구한다. 상속관계서류·위임장 등을 확인하지 않고 특약에 정한 대면 없이 잔금을 지급한 사실(s22)에서 이를 끌어낼 값 필드가 없다
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "소외 1, 소외 2조차 이러한 사항을 간과한 채 소외 3의 기망행위에 속아" -/
  f1 : w.memberIsCulprit = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.defendant = some .association → w.victimCareless → Offset w := by
  exact fun d v => offset_of_innocent_member w v d hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    memberIsCulprit := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C2012Da69654
