import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2017-07-11 선고 2013도7896 (근로기준법위반·노동조합및노동관계조정법위반)

원문: precedent-kr `형사/대법원/대법원_2017-07-11_2013도7896.md` (sha256 `d8e3b65bc61bab52…`).
문장 대장: `docs/overt56/ledger/2013도7896.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2013Do7896

namespace I1

/-!
## 쟁점 2013도7896-1 — 검증용(사후 검증)

법원의 결론: 제53조 제1항의 1주 연장근로 한도를 넘었다
[s23] 원문: "연장근로시간 초과에 따른 근로기준법 위반의 공소사실을 유죄로 인정한 것은 정당하고"

**미증명** (no_facts): 판결문에 근로한 때, 1주의 근로시간, 적용이 다퉈진 구체적 사유가 없다("판시와 같은 이유로"라고만 적었다).
-/

end I1

namespace I2

/-!
## 쟁점 2013도7896-2 — 검증용(사후 검증)

법원의 결론: 그 기간은 소정근로일수에서 뺀다
[s33] 원문: "2007. 9. 21.부터 개시된 공소외 회사의 적법한 직장폐쇄 기간은 연차휴가일수 산정을 위한 연간 소정근로일수에서 제외되어야 한다"

**미증명** (no_facts): 적법한 직장폐쇄 기간을 빼려면 근로자가 그 기간에 위법한 쟁의행위에 참가하지 않았다는 사실(joinedStrike = some false)이 있어야 하는데 그런 구절이 없다. 불법적인 쟁의행위가 일어나지 않았다는 인정(s28 ②)은 2007. 11. 29. 이후에 관한 것뿐이고, s33은 일부 위법적인 행위가 있었다고 했다. 쟁의행위가 정당하다는 판단(s33, s34)은 상고이유로 다툰 점이기도 하다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "2007. 9. 21. 조합원들을 대상으로 직장폐쇄를 단행한 사실" -/
  f1 : w.absence = some .lockout

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s33] 원문: "공소외 회사의 적법한 직장폐쇄 기간" -/
  a1 : w.lockoutLawful

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    absence := some .lockout
    lockoutLawful := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2013도7896-3 — 검증용(사후 검증)

법원의 결론: 그 기간은 소정근로일수에서 뺀다
[s33] 원문: "2007. 7. 20.부터 개시된 공소외 회사 지회의 쟁의행위 기간과 2007. 9. 21.부터 개시된 공소외 회사의 적법한 직장폐쇄 기간은 연차휴가일수 산정을 위한 연간 소정근로일수에서 제외되어야 한다"

**미증명** (other): 순환: 쟁의행위의 정당성(strikeLawful)이 상고이유 제5점에서 다툰 바로 그 점이다. 원심의 "목적·절차·방법이 적법"하다는 판단을 전제로 받지 않았다. 정당성을 사실에서 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "2007. 7. 20.부터 개시된 공소외 회사 지회의 쟁의행위 기간" -/
  f1 : w.absence = some .strike

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    absence := some .strike }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Labor.OvertimeLeave.Cases.C2013Do7896
