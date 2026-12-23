import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1993-06-29 선고 92누14601 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-06-29_92누14601.md` (sha256 `5bb7e1f82db9fbf9…`).
문장 대장: `docs/pit_onehouse/ledger/92누14601.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C92Nu14601

namespace I1

/-!
## 쟁점 92누14601-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s8] 원문: "이 사건 아파트의 양도는 1세대 1주택의 비과세요건을 충족하지 못하였다고 할 것이고 따라서 이 사건 부과처분은 정당하다고 판단하였는 바, 관계법령 및 기록에 비추어 보건대 원심의 인정판단은 정당하여 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s8] 원문: "이 사건 아파트(대지권 포함)를 특별분양받아 1987.11.20. 그 명의로 소유권이전등기를 경료하여 이를 취득하고" -/
  f3 : w.subject = .house ∧ w.apartment = true
  /-- [s8] 원문: "이 사건 아파트(대지권 포함)를 특별분양받아 1987.11.20. 그 명의로 소유권이전등기를 경료하여 이를 취득하고" -/
  f4 : w.acquired = some 19871120
  /-- [s8] 원문: "1989.10.23. 소외 박실경에게 이를 양도한 사실" -/
  f5 : w.transfer = some 19891023

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고의 이 사건 아파트의 취득이 도시재개발법 소정의 재개발사업시행에 의한 것이 아님이 명백한 이상 이 사건 아파트의 취득일을 종전주택 및 대지의 취득시기로 소급기산한다거나 거주기간을 위와 같이 통산할 수 없다" -/
  a1 : w.rebuilt = false

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ OneHouse w := by
  apply not_oneHouse_of_not_period
  intro ⟨e, hr, hp⟩
  simp [RefDate, hf.f3.1, hf.f5] at hr
  subst hr
  simp [PeriodBy, On, Off, HoldBy, plusYears, hf.f2, hf.f4, hf.f5, ha.a1] at hp

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    apartment := true
    acquired := some 19871120
    transfer := some 19891023 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C92Nu14601
