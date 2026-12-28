import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2018-06-21 선고 2011다112391 (임금등(휴일근로에 따른 가산임금과 연장근로에 따른 가산임금의 중복 지급을 구한 사건))

원문: precedent-kr `민사/대법원/대법원_2018-06-21_2011다112391.md` (sha256 `6dd15123c7034125…`).
문장 대장: `docs/overt56/ledger/2011다112391.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2011Da112391

namespace I1

/-!
## 쟁점 2011다112391-1 — 검증용(사후 검증)

법원의 결론: 연장근로 가산임금을 지급할 의무가 없다
[s61] 원문: "구 근로기준법상 휴일근로시간은 1주간 기준근로시간 및 1주간 연장근로시간에 포함되지 않는다고 보아야 하므로"

**미증명** (no_facts): 연장근로가 아니라는 결론 전체를 내려면 휴일이 아닌 날의 1주 실근로시간이 40시간 이하라는 사실이 필요하다. 판결문은 "주 40시간을 초과하여 토요일과 일요일에도 4시간씩"(s10)이라고만 하여 평일 근로가 정확히 40시간인지, 넘는지를 적지 않는다. 근로 기간의 마지막 날도 "퇴직할 때까지"라고만 하여 날짜가 없다. 다툼의 핵심인 휴일근로시간이 1주의 근로시간에 들어가지 않는다는 점은 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2005. 10.부터" -/
  f1 : w.workFirst = some 20051001
  /-- [s10] 원문: "토요일과 일요일에도 4시간씩 근무를 하였다" -/
  f2 : w.weekHolidayMin = some 480

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ d, w.workFirst = some d → ∀ m, WeekMinutes w d m → w.weekWorkdayMin = some m := by
  intro d hd m h
  rw [hf.f1] at hd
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
    workFirst := some 20051001
    weekHolidayMin := some 480 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011다112391-2 — 검증용(사후 검증)

법원의 결론: 휴일근로와 연장근로의 가산을 겹쳐 지급하지 않는다
[s61] 원문: "휴일근로에 따른 가산임금과 연장근로에 따른 가산임금은 중복하여 지급될 수 없다"

이 판결이 스스로 세운 법리로 증명함: no_overlap_within8
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "토요일과 일요일에도 4시간씩 근무를 하였다" -/
  f1 : w.dayMin = some 240
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.shorterLimit = none
  /-- [s9] 원문: "토요일과 일요일을 유급휴일로 정하였다" -/
  f3 : w.dayKind = some .agreedHoliday
  /-- [s9] 원문: "2005. 7. 1.부터 주 40시간 근무제를 시행하여 토요일과 일요일을 유급휴일로 정하였다" -/
  f4 : w.partTime = some false

theorem holding (w : World) (hf : Findings w) : NoDouble w := by
  exact Or.inl ⟨by simp [hf.f2], hf.f4, _, hf.f1, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dayMin := some 240
    dayKind := some .agreedHoliday
    partTime := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.OvertimeLeave.Cases.C2011Da112391
