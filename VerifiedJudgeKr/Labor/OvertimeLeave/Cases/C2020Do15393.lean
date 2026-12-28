import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2023-12-07 선고 2020도15393 (근로기준법위반·근로자퇴직급여보장법위반[1주간 12시간의 연장근로한도 위반 여부가 문제된 사건])

원문: precedent-kr `형사/대법원/대법원_2023-12-07_2020도15393.md` (sha256 `4accd569bf10ce9f…`).
문장 대장: `docs/overt56/ledger/2020도15393.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2020Do15393

namespace I1

/-!
## 쟁점 2020도15393-1 — 검증용(사후 검증)

법원의 결론: 1주 연장근로 한도를 넘지 않았다
[s33] 원문: "총연장근로시간은 9시간 30분이 되어 1주간 연장근로시간의 한도인 12시간을 초과하지 않는다"

**미증명** (no_facts): 2014. 4. 14.은 규칙(WeekCap)이 한도를 정하려면 주 40시간제 시행일, 곧 상시 근로자 수를 알아야 하는 때다. 근로자 수(상시 500명)는 공소사실 요지(s10)에만 있어 인정사실로 받을 수 없다. 2014. 2. 17. 주는 시간 수가, 2016. 8. 29. 주는 시간 수와 휴게시간 부여 여부가 정해져 있지 않다. 1주 근로시간이 기준근로시간에 12시간을 더한 시간을 넘지 않는다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "49시간 30분(= 4. 15. 12시간 + 4. 16. 11시간 30분 + 4. 17. 14시간 30분 + 4. 20. 11시간 30분)" -/
  f1 : ∃ m, w.weekWorkdayMin = some m ∧ m ≤ 2970
  /-- [s33] 원문: "2014. 4. 14.(월요일)부터 2014. 4. 20.(일요일)까지" -/
  f2 : w.workFirst = some 20140414

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ d m s, w.workFirst = some d ∧ WeekMinutes w d m ∧ StdWeek w d s ∧ m ≤ s + 720 := by
  obtain ⟨m, hm, hle⟩ := hf.f1
  exact ⟨_, m, _, hf.f2, .before m hm (Or.inl (by decide)), .h40all (by decide), Nat.le_trans hle (by decide)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    weekWorkdayMin := some 2970
    workFirst := some 20140414 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C2020Do15393
