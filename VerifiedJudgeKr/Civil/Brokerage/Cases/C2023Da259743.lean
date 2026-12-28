import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2023-11-30 선고 2023다259743 (임대차보증금[다가구주택 임대차계약을 중개한 공인중개사의 주의의무 이행 여부가 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2023-11-30_2023다259743.md` (sha256 `bcd2c03114e83bf8…`).
문장 대장: `docs/broker33/ledger/2023다259743.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2023Da259743

namespace I1

/-!
## 쟁점 2023다259743-1 — 검증용(사후 검증)

법원의 결론: 중개업자의 확인·설명의무 등 주의의무 위반이 있다
[s21] 원문: "다가구주택의 중개업자로서 준수하여야 할 선량한 관리자의 주의의무를 다하지 않았고"

이 판결이 스스로 세운 법리로 증명함: other_tenancies
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "위 주택에 거주하던 다른 임차인의 임대차보증금 액수, 임대차의 시기와 종기 등에 관한 사항" -/
  f1 : w.item = some .otherTenancies
  /-- [s13] 원문: "원고는 2018. 4. 27. 위 다가구주택 중 (호수 생략)을 임대차보증금 90,000,000원에 임차하였다" -/
  f2 : w.clientSide = some .acquirer
  /-- [s14] 원문: "다른 임차인의 임대차보증금 액수, 임대차의 시기와 종기 등에 관한 사항을 구체적으로 확인하여 원고에게 설명하거나 그 근거자료를 제시하지 않았다" -/
  f3 : w.explained = some false

theorem holding (w : World) (hf : Findings w) : ExplanationBreach w := by
  exact ⟨by simp [DutyItem, hf.f1], hf.f2, Or.inl hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := some .otherTenancies
    clientSide := some .acquirer
    explained := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2023다259743-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s23] 원문: "필요한 심리를 다하지 않음으로써 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 의무 위반과 상당인과관계 있는 손해가 있는지는 "여지가 크다"고만 하고 심리미진으로 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "피고 1은 공인중개사법에 의한 중개업자로서 이 사건 임대차계약을 중개하면서" -/
  f1 : w.defendant = some .broker
  /-- [s14] 원문: "피고 1은 공인중개사법에 의한 중개업자로서 이 사건 임대차계약을 중개하면서" -/
  f2 : w.actor = some .broker
  /-- [s14] 원문: "이 사건 임대차계약을 중개하면서" -/
  f3 : w.dealRole = some .intermediary
  /-- [s14] 원문: "이 사건 임대차계약을 중개하면서" -/
  f4 : w.stage = some .forming
  /-- [s13] 원문: "위 다가구주택 중 (호수 생략)을 임대차보증금 90,000,000원에 임차하였다" -/
  f5 : w.object = some .building
  /-- [s13] 원문: "원고는 2018. 4. 27. 위 다가구주택 중 (호수 생략)을 임대차보증금 90,000,000원에 임차하였다" -/
  f6 : w.victim = some .party

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.defendant = some .broker ∧ Attributed w ∧ LiabilityAct w ∧ w.victim = some .party := by
  exact ⟨hf.f1, Or.inl hf.f2, Or.inl (brokerageAct_of_forming w (objectOk_of w hf.f5 (by simp [Obj.Covered])) hf.f3 hf.f4), hf.f6⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .broker
    actor := some .broker
    dealRole := some .intermediary
    stage := some .forming
    object := some .building
    victim := some .party }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C2023Da259743
