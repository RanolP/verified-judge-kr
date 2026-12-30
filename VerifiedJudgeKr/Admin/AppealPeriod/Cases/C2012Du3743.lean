import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 2012-11-29 선고 2012두3743 (보조금 회수 처분 취소등)

원문: precedent-kr `일반행정/대법원/대법원_2012-11-29_2012두3743.md` (sha256 `ff520aee19d85d51…`).
문장 대장: `docs/admappeal27/ledger/2012두3743.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C2012Du3743

namespace I1

/-!
## 쟁점 2012두3743-1 — hold-out(사후 검증)

법원의 결론: 심판청구가 청구기간 안에 있었다(또는 기간이 지나지 않았다)
[s25] 원문: "위 처분에 대하여 2008. 3. 21. 제기된 행정심판청구는 적법하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "위 처분에 대하여 2008. 3. 21. 제기된 행정심판청구" -/
  f1 : w.filed = some 20080321
  /-- [s22] 원문: "위 통지서에는 행정심판청구기간이 기재되어 있지 아니한 사실을 알 수 있고, 그 밖에 이 사건 기록상 피고가 위 처분을 하면서 원고에게 행정심판청구기간을 알렸음을 알 수 있는 자료를 찾아볼 수 없다" -/
  f2 : w.notice = some .missing
  /-- [s22] 원문: "피고는 이 사건 제1처분 당시 원고에게" -/
  f3 : w.thirdParty = some false
  /-- [s22] 원문: "이 사건 제1처분 당시 원고에게 2007. 11. 30.자" -/
  f4 : ∃ a, w.acted = some a ∧ 20071130 ≤ a
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.actedMonths = none

theorem holding (w : World) (hf : Findings w) : Timely w := by
  obtain ⟨a, ha, hle⟩ := hf.f4
  refine timely_of_unnotified w (Or.inl hf.f1) ⟨hf.f2, hf.f3⟩ (Or.inl ⟨a, ha, Or.inl ⟨hf.f5, within_of w ?_⟩⟩)
  have key : ∀ x : Nat, 20071130 ≤ x → dayNum 20080321 ≤ dayNum x + 180 := by
    intro x hx
    have e : dayNum 20080321 = 2486592 := by decide
    rw [e]
    have hy : x / 10000 = 2007 ∨ x / 10000 = 2008 ∨ 2009 ≤ x / 10000 := by omega
    have hq : (14 - x / 100 % 100) / 12 = 0 ∨ (14 - x / 100 % 100) / 12 = 1 := by omega
    have hc : x / 100 / 100 = x / 10000 := by omega
    rcases hy with hy | hy | hy <;> rcases hq with hq | hq <;> simp only [dayNum, hy, hq] <;> omega
  exact key a hle

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 20080321
    notice := some .missing
    thirdParty := some false
    acted := some 20071130 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C2012Du3743
