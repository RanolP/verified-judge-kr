import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2013-12-18 선고 2012다89399 (퇴직금)

원문: precedent-kr `민사/대법원/대법원_2013-12-18_2012다89399.md` (sha256 `1fd41ad26cdd11fb…`).
문장 대장: `docs/overt56/ledger/2012다89399.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2012Da89399

namespace I1

/-!
## 쟁점 2012다89399-1 — 보정용

법원의 결론: 그 임금은 통상임금에 해당한다
[s98] 원문: "정기적·일률적으로 지급되는 고정적인 임금인 통상임금에 해당한다"

이 판결이 스스로 세운 법리로 증명함: prorata_fixed, regular_any_interval, uniform_tenure
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s126] 원문: "짝수달에 지급되는 상여금" -/
  f1 : w.schedule = some .periodic
  /-- [s97] 원문: "이 사건 상여금을 근속기간이 2개월을 초과한 근로자에게는 전액을" -/
  f2 : w.recipients = some .byJob
  /-- [s97] 원문: "상여금 지급 대상기간 중에 퇴직한 근로자에 대해서는 근무일수에 따라 일할계산하여 지급한" -/
  f3 : w.proRata = some true
  /-- [s126] 원문: "짝수달에 지급되는 상여금은 위와 같은 통상임금의 산정 기초 임금에 20,000원과 연장근로 35시간분을 합산한 금액의 연 600%로 산정된다" -/
  f4 : w.basePayShare = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.condDays = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.performance = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.extraQualification = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.statutoryAllowance = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.variesWithActual = none

theorem holding (w : World) (hf : Findings w) : Ordinary w := by
  refine ⟨⟨Or.inl ⟨hf.f4, hf.f1⟩, ?_⟩, hf.f1, Or.inr (Or.inl hf.f2), Or.inr ⟨Or.inr ⟨hf.f4, hf.f3, by simp [hf.f5]⟩, ?_⟩⟩
  · simp [NotForWork, OverSchedDays, PurePerformance, hf.f5, hf.f6, hf.f7, hf.f8]
  · simp [BreaksFixity, PurePerformance, hf.f3, hf.f5, hf.f6, hf.f9]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schedule := some .periodic
    recipients := some .byJob
    proRata := some true
    basePayShare := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C2012Da89399
