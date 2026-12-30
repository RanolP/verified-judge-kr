import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2017-07-11 선고 2016다261175 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2017-07-11_2016다261175.md` (sha256 `a5d37ccd35cb029c…`).
문장 대장: `docs/broker33/ledger/2016다261175.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2016Da261175

namespace I1

/-!
## 쟁점 2016다261175-1 — 검증용(사후 검증)

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임) 또는 중개보조원 자신의 불법행위책임이 있다
[s47] 원문: "피고 3의 원고에 대한 손해배상책임을 인정한 원심의 판단은 정당하다"

**미증명** (no_facts): 순환: 의무 위반과 손해 사이의 인과관계가 상고이유로 다투어졌으므로 이를 인정한 법원의 판단을 전제로 받을 수 없고, 사실에서 인과관계를 끌어내는 규칙도 없다. 의무 위반까지만 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "이 사건 임대차계약상의 임차권을 원고에게 이전하는 임차권양도계약이 포함되어 있고" -/
  f1 : w.object = some .building
  /-- [s15] 원문: "피고 3 운영의 공인중개사사무소 직원인 피고 2의 중개로 피고 1과" -/
  f2 : w.dealRole = some .intermediary
  /-- [s39] 원문: "피고 3의 직원 피고 2가 중개한 이 사건 권리양도계약" -/
  f3 : w.stage = some .forming
  /-- [s15] 원문: "피고 3 운영의 공인중개사사무소" -/
  f4 : w.defendant = some .broker
  /-- [s43] 원문: "피고 3, 피고 2는 당시 이와 같은 내용을 확인하였는데도 원고에게 이를 설명하지 않았다" -/
  f5 : w.actor = some .broker
  /-- [s42] 원문: "환산보증금은 3억 3,200만 원(= 임대차보증금 6,200만 원 + 월차임 270만 원 × 100)이 되어 상가임대차법의 보호대상에 포함되지 않는다" -/
  f6 : w.item = some .rights
  /-- [s15] 원문: "원고가 피고 1한테서 이 사건 임대차계약에 따른 임차권을 양수하고" -/
  f7 : w.clientSide = some .acquirer
  /-- [s43] 원문: "원고에게 이를 설명하지 않았다" -/
  f8 : w.explained = some false
  /-- [s15] 원문: "원고가 피고 1한테서 이 사건 임대차계약에 따른 임차권을 양수하고" -/
  f9 : w.victim = some .party

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.defendant = some .broker ∧ Attributed w ∧ LiabilityAct w ∧ ExplanationBreach w ∧ w.victim = some .party := by
  exact ⟨hf.f4, Or.inl hf.f5, Or.inl (brokerageAct_of_forming w (objectOk_of w hf.f1 (by simp [Obj.Covered])) hf.f2 hf.f3), ⟨by simp [DutyItem, hf.f6], hf.f7, Or.inl hf.f8⟩, hf.f9⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    dealRole := some .intermediary
    stage := some .forming
    defendant := some .broker
    actor := some .broker
    item := some .rights
    clientSide := some .acquirer
    explained := some false
    victim := some .party }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2016Da261175
