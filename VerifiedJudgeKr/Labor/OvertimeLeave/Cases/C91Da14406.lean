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

법원의 결론: 1주 연장근로 한도를 넘지 않았다
[s10] 원문: "그와 같은 근무명령은 근로기준법 소정의 주당 46시간 근무제에 관한 규정을 위배한 것으로 보기는 어렵다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "휴게시간을 제외한 실근로시간을 1일 8시간, 1주 48시간으로 규정하고 있는데, 피고 회사가 근로기준법이 개정 시행되어 근로시간은 1일에 8시간, 1주일에 46시간을 초과할 수 없게 되었음에도 이의 시행을 미루어 오던 중 피고 회사 노동조합측의 토요일 6시간 근무요구에 대하여 피고 회사 노동조합과 주 46시간 근무제의 실시방법 등에 관하여 5회의 단체교섭을 가졌으나 결렬되자, 1989.9.30. 노사간에 주 46시간 근무제 실시방법 등에 관하여 합의에 이르게 될 때까지 잠정적으로 1989.10.1.부터 주 46시간 근무제(토요일 6시간 근무)를 실시하되 일요일 이외의 유급휴일이 포함된 주에 대해서는 토요일도 정상적으로 8시간 근무를 한다" -/
  f1 : ∃ m, w.weekWorkdayMin = some m ∧ m ≤ 2400
  /-- [s9] 원문: "1989.10.1.부터 주 46시간 근무제(토요일 6시간 근무)를 실시하되" -/
  f2 : w.workFirst = some 19891001
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.adopted40 = none

theorem holding (w : World) (hf : Findings w) : WithinWeekLimit w := by
  obtain ⟨m, hm, hle⟩ := hf.f1
  exact ⟨_, m, _, _, hf.f2, .before m hm (Or.inl (by decide)), .h46 (by decide) (by decide), .before40 (Or.inl (by decide)) hf.f3, Nat.le_trans hle (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    weekWorkdayMin := some 2400
    workFirst := some 19891001 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C91Da14406
