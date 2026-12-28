import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 울산지방법원 None 선고 2019구단1835 (산업재해사고 영구장해 손해배상)

원문: precedent-kr `일반행정/하급심/울산지방법원_0000-00-00_2019구단1835.md` (sha256 `598bb9043705d269…`).
문장 대장: `docs/admappeal27/ledger/2019구단1835.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C2019GuDan1835

namespace I1

/-!
## 쟁점 2019구단1835-1 — hold-out(사후 검증)

법원의 결론: 심판청구가 청구기간을 지나 부적법하다
[s22] 원문: "원고는 그때로부터 180일 이내에 행정심판을 청구하거나 1년 이내에 취소소송을 제기하지 않았으므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고는 2019. 7. 8. 이 사건 처분의 취소를 구하는 심사청구를 하였으나" -/
  f1 : w.filed = some 20190708
  /-- [s22] 원문: "이 사건 처분은 2018. 6. 5.경에 있었다고" -/
  f2 : ∃ a, w.acted = some a ∧ 20180501 ≤ a ∧ a ≤ 20180731
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.actedMonths = none

theorem holding (w : World) (hf : Findings w) : PastPeriod w := by
  obtain ⟨a, ha, h1, h2⟩ := hf.f2
  refine ⟨20190708, Or.inl hf.f1, Or.inr ⟨a, ha, Or.inl ⟨hf.f3, not_within_of w ?_⟩⟩⟩
  have key : ∀ x : Nat, 20180501 ≤ x → x ≤ 20180731 → dayNum x + 180 + 10 < dayNum 20190708 := by
    intro x h1 h2
    have a1 : x / 10000 = 2018 := by omega
    have a2 : x / 100 = 201805 ∨ x / 100 = 201806 ∨ x / 100 = 201807 := by omega
    rcases a2 with a2 | a2 | a2 <;> simp only [dayNum, a1, a2] <;> omega
  exact key a h1 h2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 20190708
    acted := some 20180605 }

theorem consistent : Findings model := by
  exact ⟨rfl, ⟨20180605, rfl, by decide, by decide⟩, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C2019GuDan1835
