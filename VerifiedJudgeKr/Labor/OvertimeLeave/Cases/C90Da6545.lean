import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 1991-03-22 선고 90다6545 (퇴직금등)

원문: precedent-kr `민사/대법원/대법원_1991-03-22_90다6545.md` (sha256 `dec7cd59d0f8bf34…`).
문장 대장: `docs/overt56/ledger/90다6545.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C90Da6545

namespace I1

/-!
## 쟁점 90다6545-1 — hold-out(사후 검증)

법원의 결론: 휴일근로와 연장근로의 가산을 겹쳐 지급해야 한다
[s11] 원문: "휴일 근로나 시간외 근로가 중복되는 경우에 있어서는 각각 소정의 가산임금이 지급되어야 하는 것은 소론과 같지만"

이 판결이 스스로 세운 법리로 증명함: overlap_over8
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "그 판시와 같은 일수의 휴일 근로를 한 사실" -/
  f1 : w.dayKind = some .legalHoliday ∨ w.dayKind = some .agreedHoliday
  /-- [s7] 원문: "법정제수당을 청구하고 있는 기간인 1985.4.부터 1988.1.까지" -/
  f2 : w.workFirst = some 19850401
  /-- [s11] 원문: "휴일의 소정 근로 8시간에 대한 시간급 통상임금의 150%에다가 휴일 겸 시간외 근로시간에 대한 시간급 통상임금의 50%를 다시 할증가산하는 방식으로 계산하였는 바" -/
  f3 : ∃ m, w.dayMin = some m ∧ 480 < m
  /-- [s9] 원문: "원심의 위와 같은 사실인정은 1987.7.까지의 기간에 있어서는 정당하나" -/
  f6 : w.workLast = some 19870731
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.headcount = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.substituteBasis = none

theorem holding (w : World) (hf : Findings w) : DoublePremium w := by
  refine ⟨⟨?_, ⟨?_, ?_⟩, ?_⟩, hf.f3⟩
  · intro n h; rw [hf.f4] at h; cases h
  · rcases hf.f1 with h | h <;> simp [h]
  · rcases hf.f1 with h | h <;> simp [Substituted, h, hf.f5]
  · intro d h; rw [hf.f2] at h; cases h; decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    workFirst := some 19850401
    workLast := some 19870731
    dayMin := some 540
    dayKind := some .legalHoliday }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 90다6545-2 — hold-out(사후 검증)

법원의 결론: 연장근로 가산임금을 지급해야 한다
[s9] 원문: "근무일 1일에 대해 2시간씩의 시간외 근로를 인정하여 그에 상응하는 시간외 근로수당과 휴일 근로수당을 산정하였어야 할 것이다"

**미증명** (rule_gap): 다툼은 1987. 8.부터의 시간외근로를 하루 몇 시간으로 인정할지라는 사실인정(급여대장에 따른 간주 시간)이다. 규칙은 시간외근로시간을 추정·인정하는 법리를 담지 않고 목표 OvertimePremium에는 시간 수가 없다. 1일 2시간이라는 법원의 인정을 받아 가산임금 의무만 증명하면 다툰 점을 전제로 받는 것이 되어 두지 않았다.
-/

end I2

end VJK.Labor.OvertimeLeave.Cases.C90Da6545
