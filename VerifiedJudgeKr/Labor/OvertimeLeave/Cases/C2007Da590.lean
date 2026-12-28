import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2008-11-13 선고 2007다590 (임금)

원문: precedent-kr `민사/대법원/대법원_2008-11-13_2007다590.md` (sha256 `b929ad53f62b6dcb…`).
문장 대장: `docs/overt56/ledger/2007다590.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2007Da590

namespace I1

/-!
## 쟁점 2007다590-1 — 보정용

법원의 결론: 휴일근로 가산임금을 지급할 의무가 없다
[s11] 원문: "결국 적법한 휴일대체로 인정할 수 있는 모든 요건을 갖추었다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: substitution
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "단체협약에 휴일대체에 관한 근거규정을 두고 있고" -/
  f1 : w.substituteBasis = some true
  /-- [s7] 원문: "단체협약상 공휴일로 정해진 날에도 일정수의 근로자가 근로할 수밖에 없었던 것" -/
  f2 : w.dayKind = some .agreedHoliday
  /-- [s11] 원문: "그 공휴일 대신 쉬는 날을 근로자 본인이 정하여 이를 스케줄 표에 표시하도록 하였다면" -/
  f3 : w.substituteNotice = some true

theorem holding (w : World) (hf : Findings w) : NotHolidayWork w := by
  exact Or.inr (Or.inr ⟨Or.inl ⟨Or.inr hf.f2, hf.f1⟩, hf.f3⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    substituteBasis := some true
    substituteNotice := some true
    dayKind := some .agreedHoliday }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C2007Da590
