import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 1971-12-28 선고 71다1713 (임금등)

원문: precedent-kr `민사/대법원/대법원_1971-12-28_71다1713.md` (sha256 `e928ccfeb1014b19…`).
원심: 서울고등법원 1971-06-23 선고 70나2264, precedent-kr `민사/하급심/서울고등법원_1971-06-23_70나2264.md` (sha256 `1cd8e81b9e825d24…`).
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

이 판결이 스스로 세운 법리로 증명함: night_surcharge_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [원심 서울고등법원 1971-06-23 선고 70나2264 · a41] 원문: "그 근로시간중에는 6시간 30분 동안의 야간근로가 포함되어 있으므로"
  상급심이 수긍함: [s13] "원심이 원고에 대한 야간근로수당으로서 47.97불을 인정한 것은 기본임금을 제외한 가산금만의 산정액이므로 정당하고" -/
  f1 : w.atNight = some true
  /-- [원심 서울고등법원 1971-06-23 선고 70나2264 · a41] 원문: "320시간의 격일제 야간근로시간은 모두 117시간임을 인정할 수 있다"
  상급심이 수긍함: [s13] "원심이 원고에 대한 야간근로수당으로서 47.97불을 인정한 것은 기본임금을 제외한 가산금만의 산정액이므로 정당하고" -/
  f2 : w.nightHours = some 117
  /-- [원심 서울고등법원 1971-06-23 선고 70나2264 · a42] 원문: "1시간당 0.82불(213.6불/260시간, 소수점 셋째자리 이하는 원고가 버림)"
  상급심이 수긍함: [s13] "원심이 원고에 대한 야간근로수당으로서 47.97불을 인정한 것은 기본임금을 제외한 가산금만의 산정액이므로 정당하고" -/
  f3 : w.hourlyWage100 = some 82

theorem holding (w : World) (hf : Findings w) : NightSurcharge w 4797 := by
  refine ⟨hf.f1, 117, 82, hf.f2, hf.f3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    atNight := some true
    nightHours := some 117
    hourlyWage100 := some 82 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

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
