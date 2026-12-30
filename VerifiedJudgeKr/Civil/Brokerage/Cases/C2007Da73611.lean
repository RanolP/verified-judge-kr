import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2008-03-13 선고 2007다73611 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2008-03-13_2007다73611.md` (sha256 `662262636428cc53…`).
문장 대장: `docs/broker33/ledger/2007다73611.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2007Da73611

namespace I1

/-!
## 쟁점 2007다73611-1 — 보정용

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임) 또는 중개보조원 자신의 불법행위책임이 있다
[s55] 원문: "그로 인하여 원고가 입은 손해를 배상할 책임이 있다"

**미증명** (rule_gap): 대리권을 확인하지 못한 사실은 옮겼으나, 규칙의 확인·설명의무 위반은 권리를 취득하려는 중개의뢰인에 대한 것뿐이고 원고가 의뢰인이라는 구절이 없다. 직접 위탁관계가 없는 거래상대방에게도 신의칙상 대리관계의 적법성 등을 조사·확인할 의무를 진다는 이 판결의 법리가 규칙에 없다. 과실은 다투어진 점이어서 negligent를 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "중개인인" -/
  f1 : w.defendant = some .broker
  /-- [s32] 원문: "중개인인" -/
  f2 : w.actor = some .broker
  /-- [s40] 원문: "로부터 이 사건 아파트의 중개를 의뢰받은 사실" -/
  f3 : w.dealRole = some .intermediary
  /-- [s40] 원문: "이 사건 아파트의 중개를 의뢰받은 사실" -/
  f4 : w.object = some .building
  /-- [s40] 원문: "이 사건 매매계약 체결 당시" -/
  f5 : w.stage = some .forming
  /-- [s24] 원문: "매도인측은 매수인인 원고의 채무불이행이 없는 한" -/
  f6 : w.victim = some .party
  /-- [s40] 원문: "로부터 이 사건 아파트의 중개를 의뢰받은 사실" -/
  f7 : w.requested = some true
  /-- [s54] 원문: "의 적법한 대리인인지 여부를 위임장, 인감증명서 등의 방법으로" -/
  f8 : w.item = some .rights
  /-- [s46] 원문: "본인의 의사를 확인하지 못한 채" -/
  f9 : w.investigated = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.defendant = some .broker ∧ Attributed w ∧ LiabilityAct w ∧ w.victim = some .party ∧ DutyItem w ∧ w.investigated = some false := by
  exact ⟨hf.f1, Or.inl hf.f2, Or.inl (brokerageAct_of_forming w (objectOk_of w hf.f4 (by simp [Obj.Covered])) hf.f3 hf.f5), hf.f6, by simp [DutyItem, hf.f8], hf.f9⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := some .rights
    investigated := some false
    defendant := some .broker
    actor := some .broker
    dealRole := some .intermediary
    object := some .building
    stage := some .forming
    victim := some .party
    requested := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2007Da73611
