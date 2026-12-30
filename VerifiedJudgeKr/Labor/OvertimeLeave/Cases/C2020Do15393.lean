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

법원의 결론: 제53조 제1항의 1주 연장근로 한도를 넘지 않았다
[s33] 원문: "총연장근로시간은 9시간 30분이 되어 1주간 연장근로시간의 한도인 12시간을 초과하지 않는다"

이 판결이 스스로 세운 법리로 증명함: week_limit_by_week
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "4시간 이상의 연장근로에 대한 휴게시간을 고려하지 않을 경우, 49시간 30분(= 4. 15. 12시간 + 4. 16. 11시간 30분 + 4. 17. 14시간 30분 + 4. 20. 11시간 30분)" -/
  f1 : ∃ m, w.weekWorkdayMin = some m ∧ m ≤ 2970
  /-- [s33] 원문: "2014. 4. 14.(월요일)부터 2014. 4. 20.(일요일)까지" -/
  f2 : w.workFirst = some 20140414
  /-- [s33] 원문: "2014. 4. 14.(월요일)부터 2014. 4. 20.(일요일)까지" -/
  f3 : w.workLast = some 20140420
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.shorterLimit = none
  /-- [s33] 원문: "49시간 30분(= 4. 15. 12시간 + 4. 16. 11시간 30분 + 4. 17. 14시간 30분 + 4. 20. 11시간 30분)이 되고, 총연장근로시간은 9시간 30분이 되어" -/
  f5 : w.flexHours = some false

theorem holding (w : World) (hf : Findings w) : WithinWeekLimit w := by
  obtain ⟨m, hm, hle⟩ := hf.f1
  exact ⟨by simp [hf.f4], hf.f5, _, _, m, 2400, ⟨hf.f2, hf.f3, by decide, .h40all (by decide), .h40all (by decide)⟩, .before m hm (Or.inl (by decide)), .before m hm (Or.inl (by decide)), Or.inl (Nat.le_trans hle (by decide))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    weekWorkdayMin := some 2970
    workFirst := some 20140414
    workLast := some 20140420
    flexHours := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C2020Do15393
