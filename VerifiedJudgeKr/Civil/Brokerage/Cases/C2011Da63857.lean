import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2012-01-26 선고 2011다63857 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2012-01-26_2011다63857.md` (sha256 `4853b398c82b3817…`).
문장 대장: `docs/broker33/ledger/2011다63857.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2011Da63857

namespace I1

/-!
## 쟁점 2011다63857-1 — 보정용

법원의 결론: 중개업자의 확인·설명의무 등 주의의무 위반이 있다
[s15] 원문: "부동산중개업자의 중개목적물에 관한 권리관계의 확인·설명의무의 범위에 관한 법리오해의 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: other_tenancies
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 다가구주택에 당시 거주하던 다른 임차인의 임대차보증금 액수, 임대차계약의 시기와 종기 등에 관한 사항" -/
  f1 : w.item = some .otherTenancies
  /-- [s14] 원문: "원고는 2009. 1. 6. 소외인과 이 사건 다가구주택 중 301호에 관하여 임대차보증금을 7,000만 원으로 정하여 이를 임차하기로" -/
  f2 : w.clientSide = some .acquirer
  /-- [s14] 원문: "다른 임차인의 임대차보증금 액수, 임대차계약의 시기와 종기 등에 관한 사항을 확인하여 원고에게 설명하지 않았고" -/
  f3 : w.explained = some false
  /-- [s14] 원문: "이 사건 다가구주택 중 301호에 관하여" -/
  f4 : w.multiHousehold = some true

theorem holding (w : World) (hf : Findings w) : ExplanationBreach w := by
  exact ⟨by simp only [DutyItem, hf.f1]; exact Or.inl hf.f4, hf.f2, Or.inl hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := some .otherTenancies
    clientSide := some .acquirer
    explained := some false
    multiHousehold := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011다63857-2 — 보정용

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임) 또는 중개보조원 자신의 불법행위책임이 있다
[s14] 원문: "피고들은 연대하여 원고에게 이 사건 임대차계약과 관련하여 원고가 입은 손해를 배상할 책임이 있다"

**미증명** (vocab_gap): 순환: 인과관계가 상고이유 제3점에서 다투어진 바로 그 점인데, 경매 배당의 경과 등 사실에서 인과관계를 끌어낼 규칙이 없어 causation을 법원의 판단으로 받아야만 한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 다가구주택 중 301호에 관하여 임대차보증금을 7,000만 원으로 정하여 이를 임차하기로 하는 이 사건 임대차계약을 체결한" -/
  f1 : w.object = some .building
  /-- [s14] 원문: "피고 1은 공인중개사법에 의한 중개업자로서 이 사건 임대차계약을 중개하면서" -/
  f2 : w.dealRole = some .intermediary
  /-- [s14] 원문: "이 사건 임대차계약을 중개하면서" -/
  f3 : w.stage = some .forming
  /-- [s14] 원문: "이 사건 다가구주택에 당시 거주하던 다른 임차인의 임대차보증금 액수, 임대차계약의 시기와 종기 등에 관한 사항" -/
  f4 : w.item = some .otherTenancies
  /-- [s14] 원문: "원고는 2009. 1. 6. 소외인과 이 사건 다가구주택 중 301호에 관하여 임대차보증금을 7,000만 원으로 정하여 이를 임차하기로" -/
  f5 : w.clientSide = some .acquirer
  /-- [s14] 원문: "다른 임차인의 임대차보증금 액수, 임대차계약의 시기와 종기 등에 관한 사항을 확인하여 원고에게 설명하지 않았고" -/
  f6 : w.explained = some false
  /-- [s14] 원문: "피고 1은 공인중개사법에 의한 중개업자로서" -/
  f7 : w.defendant = some .broker
  /-- [s14] 원문: "피고 1은 공인중개사법에 의한 중개업자로서 이 사건 임대차계약을 중개하면서" -/
  f8 : w.actor = some .broker
  /-- [s14] 원문: "원고는 2009. 1. 6. 소외인과 이 사건 다가구주택 중 301호에 관하여" -/
  f9 : w.victim = some .party
  /-- [s14] 원문: "이 사건 다가구주택 중 301호에 관하여" -/
  f10 : w.multiHousehold = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "원고가 이 사건 임대차보증금을 반환받지 못하는 손해가 발생한" -/
  a1 : w.damage

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.defendant = some .broker ∧ Attributed w ∧ LiabilityAct w ∧ Fault w ∧ w.victim = some .party ∧ w.damage := by
  exact ⟨hf.f7, Or.inl hf.f8, Or.inl (brokerageAct_of_forming w (objectOk_of w hf.f1 (by simp [Obj.Covered])) hf.f2 hf.f3), Or.inr (Or.inl (Or.inl ⟨by simp only [DutyItem, hf.f4]; exact Or.inl hf.f10, hf.f5, Or.inl hf.f6⟩)), hf.f9, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    dealRole := some .intermediary
    stage := some .forming
    item := some .otherTenancies
    clientSide := some .acquirer
    explained := some false
    defendant := some .broker
    actor := some .broker
    victim := some .party
    damage := True
    multiHousehold := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C2011Da63857
