import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2022-05-12 선고 2022다203798 (임금[여객자동차 운수사업법상 보수교육이 근로시간에 포함됨을 전제로 임금을 청구한 사건])

원문: precedent-kr `민사/대법원/대법원_2022-05-12_2022다203798.md` (sha256 `5c6f0e5cd82c32d3…`).
문장 대장: `docs/overt56/ledger/2022다203798.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2022Da203798

namespace I1

/-!
## 쟁점 2022다203798-1 — 검증용(사후 검증)

법원의 결론: 휴일근로 가산임금을 지급해야 한다
[s10] 원문: "원고들의 만근 초과 근로일의 근로는 근로기준법상 가산수당이 지급되어야 하는 휴일근로라고 봄이 타당하다"

**미증명** (other): 순환: 다툼은 만근 초과 근로일이 휴일로 정한 날인지다. 판결문은 "그 판시와 같은 사정"이라고만 하고 단체협약·임금협정의 정함을 적지 않아, 휴일이라는 값은 원심의 결론과 이를 수긍한 문장(s10, s11)에서만 나온다.
-/

end I1

namespace I2

/-!
## 쟁점 2022다203798-2 — 검증용(사후 검증)

법원의 결론: 휴일근로와 연장근로의 가산을 겹쳐 지급해야 한다
[s10] 원문: "나머지 8시간에 대하여는 휴일근로임과 동시에 연장근로에 따른 수당을 지급할 의무가 있다"

**미증명** (other): 순환: 겹쳐 가산하려면 그날이 휴일이어야 하는데 그 점이 이 사건의 다툼이고(2022다203798-1) 결론 문장 말고는 휴일임을 말하는 사실이 없다. 근로한 때도 적혀 있지 않다. 휴일근로 가산 요건이 갖추어지면 8시간을 넘는 부분에 겹쳐 가산한다는 것만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "초과 근무일 중 8시간에 대하여는 휴일근로에 따른 수당을 지급할 의무가 있고, 나머지 8시간에 대하여는 휴일근로임과 동시에 연장근로에 따른 수당을 지급할 의무가 있다" -/
  f1 : w.dayMin = some 960

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : HolidayPremium w → DoublePremium w := by
  intro h
  exact ⟨h, 960, hf.f1, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dayMin := some 960 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.OvertimeLeave.Cases.C2022Da203798
