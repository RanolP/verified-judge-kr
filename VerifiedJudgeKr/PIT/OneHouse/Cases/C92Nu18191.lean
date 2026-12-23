import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1993-09-14 선고 92누18191 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-09-14_92누18191.md` (sha256 `e817a71b48a460a9…`).
문장 대장: `docs/pit_onehouse/ledger/92누18191.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C92Nu18191

namespace I1

/-!
## 쟁점 92누18191-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s10] 원문: "원고가 이 사건 주택을 양도함으로 인하여 발생한 소득은 이른바 “1세대 1주택”을 양도함으로 인하여 발생하는 소득에 해당되지 않음이 명백하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s10] 원문: "1989.5.8. 위 소외 2에게 이 사건 주택을 양도하였으므로" -/
  f3 : w.subject = .house
  /-- [s8] 원문: "위 소외 1이 원고에 대한 위자료의 일부를 지급하기 위한 방법으로써 7.20. 이 사건 주택에 관하여 원고의 명의로 소유권이전등기를 한 사실" -/
  f4 : w.rebuilt = false
  /-- [s10] 원문: "1989.5.8. 위 소외 2에게 이 사건 주택을 양도하였으므로" -/
  f5 : w.transfer = some 19890508

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "원고는 1988.7.20. 이 사건 주택을 취득하여 소유하면서 거주하다가" -/
  a1 : w.acquired = some 19880720

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ OneHouse w := by
  apply not_oneHouse_of_not_period
  intro ⟨e, hr, hp⟩
  simp [RefDate, hf.f3, hf.f5] at hr
  subst hr
  simp [PeriodBy, On, Off, HoldBy, plusYears, hf.f2, hf.f4, ha.a1, hf.f5] at hp

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acquired := some 19880720
    transfer := some 19890508 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C92Nu18191
