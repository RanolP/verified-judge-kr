import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 1971-12-28 선고 71다1713 (임금등)

원문: precedent-kr `민사/대법원/대법원_1971-12-28_71다1713.md` (sha256 `e928ccfeb1014b19…`).
문장 대장: `docs/overt56/ledger/71다1713.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C71Da1713

namespace I1

/-!
## 쟁점 71다1713-1 — hold-out(사후 검증)

법원의 결론: 연장근로 가산임금을 지급할 의무가 없다
[s9] 원문: "그 범위 안에 있어서는 1일에 8시간을 넘어서 근로를 하였을지라도 이것을 근로기준법 제46조가 규정하고 있는 연장시간근로에 해당한다고 할 수 없다"

**미증명** (rule_conflict): 옛 법리다. 이 판결은 1주 60시간의 합의가 있으면 1일 8시간을 넘어도 가산임금을 줄 연장근로가 아니라고 했으나, 규칙(OverDay)은 합의와 관계없이 1일 8시간을 넘으면 연장근로 가산임금의 요건을 갖춘 것으로 본다. 규칙은 1일 8시간을 넘거나 1주 40시간을 넘는 연장근로에 모두 가산임금을 지급한다고 한 2020도15393을 따른다. 1주 60시간 합의를 담는 필드도 없다.
-/

end I1

namespace I2

/-!
## 쟁점 71다1713-2 — hold-out(사후 검증)

법원의 결론: 야간근로 가산임금을 지급해야 한다
[s13] 원문: "원심이 원고에 대한 야간근로수당으로서 47.97불을 인정한 것은 기본임금을 제외한 가산금만의 산정액이므로 정당하고"

**미증명** (rule_gap): 다툼은 야간근로수당을 줄 의무가 있는지가 아니라 그 금액(기본임금을 뺀 가산금만 산정한 것이 맞는지)이다. 규칙에는 야간근로수당의 금액이나 가산율이 없다. NightPremium은 이 다툼의 결론이 아니므로 증명한 것으로 세지 않고 그 요건만 부분으로 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원심이 원고에 대한 야간근로수당으로서 47.97불을 인정한 것" -/
  f1 : w.atNight = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.headcount = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w ∧ w.atNight = some true := by
  exact ⟨by intro n h; simp [hf.f2] at h, hf.f1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    atNight := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 71다1713-3 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s18] 원문: "근로자가 해임되기 이전에 연차 휴가청구권을 행사하지 아니하면 이 휴일임금을 청구하지 못한다는 취지로 판시한 원심판단은 법리를 오해한 것이라 할 것이다"

**미증명** (court_undetermined): 대법원은 해임 전에 휴가를 청구하지 않았다는 이유로 수당 청구를 물리칠 수 없다고만 하고 파기환송했다. 원고가 개근·정근해 휴가권을 얻었는지, 며칠을 쓰지 않았는지는 판단하지 않았다.
-/

end I3

end VJK.Labor.OvertimeLeave.Cases.C71Da1713
