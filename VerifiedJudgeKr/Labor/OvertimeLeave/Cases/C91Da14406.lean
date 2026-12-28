import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 1992-10-09 선고 91다14406 (부당정직무효확인등)

원문: precedent-kr `민사/대법원/대법원_1992-10-09_91다14406.md` (sha256 `f25bf63ee5a12b0a…`).
문장 대장: `docs/overt56/ledger/91다14406.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C91Da14406

namespace I1

/-!
## 쟁점 91다14406-1 — hold-out(사후 검증)

법원의 결론: 1주의 근로시간이 기준근로시간을 넘지 않았다
[s10] 원문: "그와 같은 근무명령은 근로기준법 소정의 주당 46시간 근무제에 관한 규정을 위배한 것으로 보기는 어렵다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: actual_hours
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "휴게시간을 제외한 실근로시간을 1일 8시간, 1주 48시간으로 규정하고 있는데, 피고 회사가 근로기준법이 개정 시행되어 근로시간은 1일에 8시간, 1주일에 46시간을 초과할 수 없게 되었음에도 이의 시행을 미루어 오던 중 피고 회사 노동조합측의 토요일 6시간 근무요구에 대하여 피고 회사 노동조합과 주 46시간 근무제의 실시방법 등에 관하여 5회의 단체교섭을 가졌으나 결렬되자, 1989.9.30. 노사간에 주 46시간 근무제 실시방법 등에 관하여 합의에 이르게 될 때까지 잠정적으로 1989.10.1.부터 주 46시간 근무제(토요일 6시간 근무)를 실시하되 일요일 이외의 유급휴일이 포함된 주에 대해서는 토요일도 정상적으로 8시간 근무를 한다" -/
  f1 : w.weekWorkdayMin = some 2400
  /-- [s15] 원문: "토요일인 같은 해 10.7.에 6시간만 근무하고 퇴근하기로 결의하고" -/
  f2 : w.workFirst = some 19891007
  /-- [s15] 원문: "토요일인 같은 해 10.7.에 6시간만 근무하고 퇴근하기로 결의하고" -/
  f3 : w.workLast = some 19891007
  /-- [s15] 원문: "같은 해 10.3. 이 개천절로서 유급휴일(취업규칙 제18조)이었음" -/
  f4 : w.weekHolidayMin = some 0
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.shorterLimit = none

theorem holding (w : World) (hf : Findings w) : WithinStdWeek w := by
  exact ⟨by simp [hf.f5], _, _, _, 2760, ⟨hf.f2, hf.f3, by decide, .h46 (by decide) (by decide), .h46 (by decide) (by decide)⟩, .noHoliday _ hf.f1 hf.f4, .noHoliday _ hf.f1 hf.f4, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    weekWorkdayMin := some 2400
    workFirst := some 19891007
    workLast := some 19891007
    weekHolidayMin := some 0 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C91Da14406
