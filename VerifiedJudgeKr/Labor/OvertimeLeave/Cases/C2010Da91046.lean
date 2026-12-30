import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2012-03-29 선고 2010다91046 (임금)

원문: precedent-kr `민사/대법원/대법원_2012-03-29_2010다91046.md` (sha256 `98ea97281e757bd2…`).
문장 대장: `docs/overt56/ledger/2010다91046.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2010Da91046

namespace I1

/-!
## 쟁점 2010다91046-1 — 보정용

법원의 결론: 그 임금은 통상임금에 해당한다
[s29] 원문: "정기적·일률적으로 지급되는 고정적인 임금이므로 통상임금에 포함된다고 판단하였다"

**미증명** (other): 순환: 고정적인 임금으로서 통상임금인지가 다툼이었으므로 "고정적인 임금이므로 통상임금에 포함된다"(s29)를 fixedInAdvance·forWork로 받지 않는다. 소정근로 대가성은 이 임금에 관해 따로 말한 구절도 없다(s24는 연장·야간근로를 포함하는 약정 근로시간에 대한 대가라고 한다). 정기성과 일률성만 사실에서 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "근무성적과 상관없이 매월 일정하게 지급된 것" -/
  f1 : w.schedule = some .periodic
  /-- [s29] 원문: "1년을 초과하여 계속 근무한 근로자에게 근속연수가 증가함에 따라 일정 금액을 가산하여 1년 근속당 일정금액을 지급한" -/
  f2 : w.recipients = some .byJob
  /-- [s29] 원문: "근무성적과 상관없이 매월 일정하게 지급된 것" -/
  f3 : w.variesWithActual = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Regular w ∧ Uniform w := by
  exact ⟨hf.f1, Or.inr (Or.inl hf.f2)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schedule := some .periodic
    recipients := some .byJob
    variesWithActual := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010다91046-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s38] 원문: "정기적·일률적으로 지급되는 통상임금에 해당하는지를 살펴보았어야 한다"

**미증명** (court_undetermined): 대법원은 "통상임금에 해당한다고 볼 여지가 있다"고만 하고, 단체협약 제27조의 구체적 의미와 지급실태를 심리했어야 한다며 파기환송했다(s37-s39). 재직자 지급 조항과 퇴직자 월별 계산 조항의 의미를 정하지 않았으므로 employedCond·proRata는 옮기지 않았다. 기본급의 일정 비율로 정한 상여금이지만 실제 근무성적에 따라 달라지는지가 심리할 점으로 남아 있어 basePayShare도 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "상여금 지급은 분기별로 지급하며" -/
  f1 : w.schedule = some .periodic
  /-- [s34] 원문: "6개월 이상 근무 시 350%, 3년 이상 근무 시 550%, 8년 이상 근무 시 650%, 12년 이상 근무 시 750%를 지급" -/
  f2 : w.recipients = some .byJob

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Regular w ∧ Uniform w := by
  exact ⟨hf.f1, Or.inr (Or.inl hf.f2)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schedule := some .periodic
    recipients := some .byJob }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2010다91046-3 — 보정용

법원의 결론: 월의 통상임금 산정 기준시간 수를 정했다
[s24] 원문: "그 근속수당을 월의 통상임금 산정 기준시간 수에 월평균 주휴 근로의제시간과 각 가산율까지 고려한 월평균 연장 및 야간근로시간을 모두 합산한 총 근로시간으로 나누는 방법에 의하여야 한다"

**미증명** (rule_gap): 대법원은 약정 연장·야간근로의 대가가 섞인 월 고정수당은 기준시간 수에 가산율을 고려한 약정 연장·야간근로시간까지 합한 총 근로시간으로 나눈다고 했다. MonthlyHours는 1주의 소정근로시간과 유급 처리 시간에 평균 주수를 곱한 기준시간 수만 담고 이 방법을 담지 않는다. 판결문에 총 근로시간의 숫자도 없다.
-/

end I3

end VJK.Labor.OvertimeLeave.Cases.C2010Da91046
