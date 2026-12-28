import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2019-02-14 선고 2015다66052 (임금)

원문: precedent-kr `민사/대법원/대법원_2019-02-14_2015다66052.md` (sha256 `4d4c61032f94ffb1…`).
문장 대장: `docs/overt56/ledger/2015다66052.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2015Da66052

namespace I1

/-!
## 쟁점 2015다66052-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s36] 원문: "적법한 직장폐쇄기간을 소정근로일수에서 제외할 것인지 또는 결근 처리할 것인지를 판단하였어야 한다"

**미증명** (court_undetermined): 대법원은 원고들이 위법한 쟁의행위에 참가한 기간이 있는지 심리한 다음 뺄지 결근으로 볼지 정했어야 한다며 파기했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "피고의 아산공장에 대한 적법한 직장폐쇄가 이루어졌고" -/
  f1 : w.absence = some .lockout

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s34] 원문: "피고의 아산공장에 대한 적법한 직장폐쇄가 이루어졌고" -/
  a1 : w.lockoutLawful

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    absence := some .lockout
    lockoutLawful := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2015다66052-2 — 검증용(사후 검증)

법원의 결론: 그 기간은 출근한 것으로 본다
[s43] 원문: "위법한 직장폐쇄기간을 연월차휴가일수 산정을 위한 연간 또는 월간 소정근로일수 및 각 출근일수에 모두 산입한 원심의 결론은 정당한 것으로 수긍할 수 있다"

**미증명** (other): 순환: 이 기간의 직장폐쇄가 적법한지를 피고가 상고이유로 다투었고(s13~s15) 위법하다는 것은 그에 대한 법원의 판단이다. 이를 전제로 받지 않았다. 적법성을 사실에서 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s43] 원문: "아산공장 및 영동공장의 위법한 직장폐쇄기간" -/
  f1 : w.absence = some .lockout

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ w.lockoutLawful → Counted w .attended := by
  exact fun h => .lockoutUnlawful hf.f1 h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    absence := some .lockout }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2015다66052-3 — 검증용(사후 검증)

법원의 결론: 그 기간은 소정근로일수에서 뺀다
[s47] 원문: "원고 35 등의 노조전임기간은 연차휴가일수 산정을 위한 연간 소정근로일수에서 제외함이 타당하다"

이 판결이 스스로 세운 법리로 증명함: union_officer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s46] 원문: "2011년의 소정근로일 중 일정 기간 동안 노조전임자의 지위에 있었음을 알 수 있다" -/
  f1 : w.absence = some .unionOfficer

theorem holding (w : World) (hf : Findings w) : Counted w .excluded := by
  exact .unionOfficer hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    absence := some .unionOfficer }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Labor.OvertimeLeave.Cases.C2015Da66052
