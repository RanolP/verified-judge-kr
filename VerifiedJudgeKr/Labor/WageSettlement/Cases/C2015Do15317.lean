import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2018-04-24 선고 2015도15317 (근로기준법위반·근로자퇴직급여보장법위반)

원문: precedent-kr `형사/대법원/대법원_2018-04-24_2015도15317.md` (sha256 `7737654126154ed6…`).
문장 대장: `docs/wage36/ledger/2015도15317.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2015Do15317

namespace I1

/-!
## 쟁점 2015도15317-1 — 검증용(사후 검증)

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s13] 원문: "퇴직급여법 제44조 제1호, 제9조 위반죄와 근로기준법 제109조 제1항, 제36조 위반죄도 성립하지 않는다고 보아야 한다"

이 판결이 스스로 세운 법리로 증명함: lawful_termination
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로기준법 제36조" -/
  f1 : w.charge = .lsa
  /-- [s11] 원문: "공소외 2는 2013. 4. 16.경 공소외 1을 해고하면서" -/
  f2 : w.endKind = some .dismissal
  /-- [s11] 원문: "2013. 4. 16.경 공소외 1을 해고하면서" -/
  f3 : w.dismissedOn = some 20130416
  /-- [s11] 원문: "그 해고사유와 해고시기를 서면으로 통지하지 않은 사실" -/
  f4 : w.dismissalInWriting = some false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.noticeRuleExcluded = none

theorem holding (w : World) (hf : Findings w) : ¬ Offense w := by
  have _ := hf.f1
  exact not_offense_of_not_terminated w
    (not_terminated_of_unwritten w hf.f2 ⟨hf.f4, by simp [hf.f5], 20130416, hf.f3, by decide⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .lsa
    endKind := some .dismissal
    dismissedOn := some 20130416
    dismissalInWriting := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2015도15317-2 — 검증용(사후 검증)

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s13] 원문: "퇴직급여법 제44조 제1호, 제9조 위반죄와 근로기준법 제109조 제1항, 제36조 위반죄도 성립하지 않는다고 보아야 한다"

이 판결이 스스로 세운 법리로 증명함: lawful_termination
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로자퇴직급여 보장법 제9조" -/
  f1 : w.charge = .rba
  /-- [s11] 원문: "공소외 2는 2013. 4. 16.경 공소외 1을 해고하면서" -/
  f2 : w.endKind = some .dismissal
  /-- [s11] 원문: "2013. 4. 16.경 공소외 1을 해고하면서" -/
  f3 : w.dismissedOn = some 20130416
  /-- [s11] 원문: "그 해고사유와 해고시기를 서면으로 통지하지 않은 사실" -/
  f4 : w.dismissalInWriting = some false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.noticeRuleExcluded = none

theorem holding (w : World) (hf : Findings w) : ¬ Offense w := by
  have _ := hf.f1
  exact not_offense_of_not_terminated w
    (not_terminated_of_unwritten w hf.f2 ⟨hf.f4, by simp [hf.f5], 20130416, hf.f3, by decide⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .rba
    endKind := some .dismissal
    dismissedOn := some 20130416
    dismissalInWriting := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.WageSettlement.Cases.C2015Do15317
