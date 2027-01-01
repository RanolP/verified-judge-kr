import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2001-07-13 선고 2000두1263 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-07-13_2000두1263.md` (sha256 `31f89395b21f180a…`).
문장 대장: `docs/pit_onehouse/ledger/2000두1263.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2000Du1263

namespace I1

/-!
## 쟁점 2000두1263-1 — 보정용

법원의 결론: 비과세하지 않는다(과세)
[s10] 원문: "원심은 이 사건 대지의 양도시기를 이 사건 주택의 철거일인 1997. 1. 21.로 보고서 원고가 혼인한 날인 1996. 5. 20.부터 1년 이내에 양도되었으므로 1세대 1주택으로 비과세되어야 한다고 판단하였으니, 원심판결에는 1세대 1주택에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: transfer_timing
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1998. 12. 28. 법률 제5580호로 개정되기 전의 것) 제89조 제3호" -/
  f1 : w.lawBefore = some 5580
  /-- [m1] 원문: "구 소득세법시행령(1999. 12. 31. 대통령령 제16664호로 개정되기 전의 것) 제154조, 제155조 제5항" -/
  f2 : w.decreeBefore = some 16664
  /-- [s10] 원문: "원고가 혼인한 날인 1996. 5. 20." -/
  f3 : w.marriage = some 19960520
  /-- [s7] 원문: "각 1세대 1주택의 요건을 갖추고 있던 원고와 소외인이 1996. 5. 20. 혼인신고를 마친 사실" -/
  f4 : ∃ a, w.others = [{ owner := .spouse, how := .atMarriage, acquired := a }] ∧ ∀ d, a = some d → d ≤ 19960520
  /-- [s9] 원문: "1997. 8. 2. 소외 조합으로부터 위 매매잔금을 지급받아 그 대금청산을 하였다는 것이므로" -/
  f5 : w.settledOut = some 19970802

theorem holding (w : World) (hf : Findings w) : PaidFirst w.settledOut w.regOut → ¬ OneHouse w.timedOut := by
  intro hp
  have ht : w.timedOut.transfer = some 19970802 := settleDate_of_paidFirst hf.f5 hp
  have hd : w.timedOut.decreeBefore = some 16664 := hf.f2
  have hm : w.timedOut.marriage = some 19960520 := hf.f3
  obtain ⟨a, ho, ha⟩ := hf.f4
  have ho' : w.timedOut.others = [{ owner := .spouse, how := .atMarriage, acquired := a }] := ho
  generalize w.timedOut = v at *
  apply not_oneHouse_of_not_single
  apply not_single_of_only v { owner := .spouse, how := .atMarriage, acquired := a }
  · refine ⟨by simp [ho'], ⟨Or.inr (Or.inl rfl), by simp [IsHouse], ?_⟩, ?_⟩
    · intro t h
      rw [ht] at h
      cases h
      refine ⟨?_, trivial⟩
      cases a with
      | none => trivial
      | some d => exact Nat.le_trans (ha d rfl) (by decide)
    · intro o' h _
      simpa [ho'] using h
  · simp [TempOk, SpecialOk, MarriageOk, MergeOk, On, Off, plusYears, hd, hm, ht]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5580
    decreeBefore := some 16664
    settledOut := some 19970802
    marriage := some 19960520
    others := [{ owner := .spouse, how := .atMarriage }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ⟨none, ?_, ?_⟩, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2000Du1263
