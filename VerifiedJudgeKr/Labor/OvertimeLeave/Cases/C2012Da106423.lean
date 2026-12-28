import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2018-06-28 선고 2012다106423 (임금등)

원문: precedent-kr `민사/대법원/대법원_2018-06-28_2012다106423.md` (sha256 `198758e17d644e32…`).
문장 대장: `docs/overt56/ledger/2012다106423.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2012Da106423

namespace I1

/-!
## 쟁점 2012다106423-1 — 검증용(사후 검증)

법원의 결론: 휴일근로와 연장근로의 가산을 겹쳐 지급하지 않는다
[s17] 원문: "휴일근로에 따른 가산임금과 연장근로에 따른 가산임금은 중복하여 지급될 수 없다고 보아야 한다"

**미증명** (no_facts): 규칙에서 겹쳐 가산하지 않는 것은 1일 8시간 이내의 휴일근로다. 판결문은 토·일요일에 하루 몇 시간 근로했는지를 적지 않고 원심판결 별지 제2목록을 인용할 뿐이다(s10). 휴일근로라는 점과 휴일근로시간이 1주의 근로시간에 들어가지 않는다는 점만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "토요일과 일요일을 유급휴일로 정하였다" -/
  f1 : w.dayKind = some .agreedHoliday
  /-- [s10] 원문: "2006. 6.부터 2008. 6.까지" -/
  f2 : w.workFirst = some 20060601
  /-- [s10] 원문: "2006. 6.부터 2008. 6.까지" -/
  f3 : w.workLast = some 20080630
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.substituteBasis = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Holiday w ∧ (∀ d, w.workFirst = some d → ∀ m, WeekMinutes w d m → w.weekWorkdayMin = some m) := by
  refine ⟨⟨Or.inr (Or.inr (Or.inl hf.f1)), ?_⟩, ?_⟩
  · simp [Substituted, hf.f1, hf.f4]
  · intro d hd m h
    rw [hf.f2] at hd
    cases hd
    cases h with
    | before _ hm _ => exact hm
    | noHoliday _ hm _ => exact hm
    | after a b _ _ hc =>
      exfalso
      rcases hc with hc | ⟨s, hs, hle⟩
      · exact absurd hc (by decide)
      · have h7 : 20180701 ≤ s := by
          unfold startWeek7 at hs
          repeat' split at hs
          all_goals first
            | (cases hs; decide)
            | cases hs
        exact absurd (Nat.le_trans h7 hle) (by decide)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    workFirst := some 20060601
    workLast := some 20080630
    dayKind := some .agreedHoliday }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C2012Da106423
