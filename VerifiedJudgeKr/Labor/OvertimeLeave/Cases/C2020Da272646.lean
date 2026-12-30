import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2025-02-13 선고 2020다272646 (임금)

원문: precedent-kr `민사/대법원/대법원_2025-02-13_2020다272646.md` (sha256 `b6ebb0e0f9ce6efa…`).
문장 대장: `docs/overt56/ledger/2020다272646.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2020Da272646

namespace I1

/-!
## 쟁점 2020다272646-1 — 검증용(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s36] 원문: "소정근로 대가성이 결여되어 통상임금에 해당한다고 볼 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "1년간 무사고를 달성하고 지급일 현재 재직 중이며 연 80% 이상 근무한 경우 특별수당, 교통사고 발생 시 근로자의 과실이 20% 이하이고 월 12일 이상 근무한 경우 무사고수당을 각 지급하도록 정한 사실" -/
  f1 : w.extraQualification = some true

theorem holding (w : World) (hf : Findings w) : NotOrdinary w := by
  exact Or.inl (Or.inr (Or.inr (Or.inl hf.f1)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    extraQualification := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2020다272646-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s39] 원문: "원심은 위 각 임금 항목이 소정근로 대가성, 정기성, 일률성을 갖추었는지에 관하여 심리하지 않은 채"

**미증명** (court_undetermined): 대법원은 조건이 붙었다는 사정만으로 통상임금성이 부정되지 않는다고 했을 뿐이고, 소정근로 대가성·정기성·일률성은 환송 후 심리하게 했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "월 소정근로일수를 13일로 정하면서" -/
  f1 : w.schedDays = some 13
  /-- [s25] 원문: "월 5일, 8일 또는 11일 이상 근무한 경우 근무수당, 근속수당, 자율수당, 성실수당" -/
  f2 : w.condDays = some 5 ∨ w.condDays = some 8 ∨ w.condDays = some 11
  /-- [s4] 원문: "2020. 9. 17. 선고" -/
  f3 : w.parallel = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ OverSchedDays w := by
  rintro ⟨c, s, hc, hs, hlt⟩
  rw [hf.f1] at hs; cases hs
  rcases hf.f2 with h | h | h <;> rw [h] at hc <;> cases hc <;> omega

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schedDays := some 13
    condDays := some 5
    parallel := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2020다272646-3 — 검증용(사후 검증)

법원의 결론: 연장근로 가산임금을 지급할 의무가 없다
[s42] 원문: "1일 8시간의 법정근로시간을 초과하는 근무와 1주 40시간의 법정근로시간을 초과하는 근무에 대하여 연장근로수당을 중첩하여 구할 수도 없다는 등의 이유를 들어, 원고들의 주 40시간 초과 근로에 따른 연장근로수당 청구를 기각하였다"

**미증명** (rule_gap): 1일 8시간 초과분과 1주 40시간 초과분의 연장근로 가산을 겹쳐 받을 수 없다는 법리가 규칙에 없다. 규칙의 OvertimePremium은 가산 대상인지만 말하고 이미 지급된 가산과의 중복은 말하지 않는다. 8시간 초과분은 이미 지급되었으므로 그 부정을 결론으로 삼을 수도 없다. 원심은 인정된 근로시간을 넘는 연장근로의 증명이 없다는 점도 이유로 들었다(s42).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s42] 원문: "1일 근로시간 17시간 중 8시간의 법정근로시간을 초과하는 9시간에 대하여 50%의 가산율을 적용한 연장근로수당이 지급된 사실을 인정한 다음" -/
  f1 : w.dayMin = some 1020

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dayMin := some 1020 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Labor.OvertimeLeave.Cases.C2020Da272646
