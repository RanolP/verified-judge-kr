import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2025-12-04 선고 2024다283668 (공제금등청구의소[다가구주택 임대차계약을 중개한 개업공인중개사의 주의의무 이행 여부가 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2025-12-04_2024다283668.md` (sha256 `415da7f126934ba7…`).
문장 대장: `docs/broker33/ledger/2024다283668.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2024Da283668

namespace I1

/-!
## 쟁점 2024다283668-1 — 검증용(사후 검증)

법원의 결론: 중개업자의 확인·설명의무 등 주의의무 위반이 있다
[s28] 원문: "참가인이 개업공인중개사로서 준수하여야 할 선량한 관리자의 주의의무를 다하였다고 볼 수 없고"

이 판결이 스스로 세운 법리로 증명함: refusal_not_enough
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "선순위 임대차보증금채권이 얼마나 있을 수 있는지 조사·확인하여 원고에게 설명하지 않았다" -/
  f1 : w.item = some .otherTenancies
  /-- [s18] 원문: "원고는 개업공인중개사인 피고보조참가인(이하 ‘참가인’이라고 한다)의 중개로 2020. 4. 8. 소외인으로부터 총 8개 호실로 이루어진 이 사건 다가구주택 중 (호수 생략)을 임대차보증금 1억 1,000만 원, 임대차기간 2020. 4. 26.부터 2022. 4. 26.까지로 정하여 임차하는" -/
  f2 : w.clientSide = some .acquirer
  /-- [s25] 원문: ""임대인의 자료 제출 불응으로 선순위 다수 있음을 원고에게 구두로 설명하였다."라는 내용이 전부이고, 이 사건 다가구주택 임차인들의 임대차보증금이 얼마인지, 그중 소액보증금이 얼마인지 전혀 알 수 없게 되어 있다" -/
  f3 : w.toldOnlyRefusal = some true
  /-- [s27] 원문: "위와 같이 기재하였을 뿐 선순위 임대차보증금채권이 얼마나 있을 수 있는지 조사·확인하여 원고에게 설명하지 않았다" -/
  f9 : w.toldOnlyRefusal = some true
  /-- [s18] 원문: "총 8개 호실로 이루어진 이 사건 다가구주택 중 (호수 생략)을" -/
  f4 : w.multiHousehold = some true

theorem holding (w : World) (hf : Findings w) : DutyBreach w := by
  exact Or.inl ⟨by simp [DutyItem, hf.f1, hf.f4], hf.f2, Or.inr (Or.inr ⟨hf.f1, hf.f4, hf.f3⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := some .otherTenancies
    clientSide := some .acquirer
    toldOnlyRefusal := some true
    multiHousehold := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2024다283668-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s30] 원문: "개업공인중개사의 주의의무와 상당인과관계에 관한 법리를 오해하여 필요한 심리를 다하지 않음으로써"

**미증명** (court_undetermined): 인과관계가 없다고 본 원심에 법리오해와 심리미진이 있다고만 했고, 손해와 인과관계를 갖춘 공제금 책임의 결론은 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "선순위 임대차보증금채권이 얼마나 있을 수 있는지 조사·확인하여 원고에게 설명하지 않았다" -/
  f1 : w.item = some .otherTenancies
  /-- [s18] 원문: "임차하는 이 사건 임대차계약을 체결하였다" -/
  f2 : w.clientSide = some .acquirer
  /-- [s27] 원문: "선순위 임대차보증금채권이 얼마나 있을 수 있는지 조사·확인하여 원고에게 설명하지 않았다" -/
  f3 : w.explained = some false
  /-- [s18] 원문: "개업공인중개사인 피고보조참가인(이하 ‘참가인’이라고 한다)의 중개로" -/
  f4 : w.actor = some .broker
  /-- [s18] 원문: "이 사건 다가구주택 중 (호수 생략)을" -/
  f5 : w.object = some .building
  /-- [s18] 원문: "피고보조참가인(이하 ‘참가인’이라고 한다)의 중개로" -/
  f6 : w.dealRole = some .intermediary
  /-- [s27] 원문: "참가인은 중개대상물 확인·설명서에 위와 같이 기재하였을 뿐" -/
  f7 : w.stage = some .forming
  /-- [s18] 원문: "원고는 개업공인중개사인 피고보조참가인(이하 ‘참가인’이라고 한다)의 중개로 2020. 4. 8. 소외인으로부터 총 8개 호실로 이루어진 이 사건 다가구주택 중 (호수 생략)을 임대차보증금 1억 1,000만 원, 임대차기간 2020. 4. 26.부터 2022. 4. 26.까지로 정하여 임차하는 이 사건 임대차계약을 체결하였다" -/
  f8 : w.victim = some .party
  /-- [s29] 원문: "참가인의 공제사업자인 피고를 상대로 손해배상을 구하는 원고의 청구" -/
  f9 : w.defendant = some .association
  /-- [s18] 원문: "총 8개 호실로 이루어진 이 사건 다가구주택 중 (호수 생략)을" -/
  f10 : w.multiHousehold = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.defendant = some .association ∧ Attributed w ∧ LiabilityAct w ∧ Fault w ∧ w.victim = some .party := by
  exact ⟨hf.f9, Or.inl hf.f4,
    Or.inl (brokerageAct_of_forming w (objectOk_of w hf.f5 (by simp [Obj.Covered])) hf.f6 hf.f7),
    Or.inr (Or.inl (Or.inl ⟨by simp [DutyItem, hf.f1, hf.f10], hf.f2, Or.inl hf.f3⟩)), hf.f8⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := some .otherTenancies
    clientSide := some .acquirer
    explained := some false
    actor := some .broker
    object := some .building
    dealRole := some .intermediary
    stage := some .forming
    victim := some .party
    defendant := some .association
    multiHousehold := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C2024Da283668
