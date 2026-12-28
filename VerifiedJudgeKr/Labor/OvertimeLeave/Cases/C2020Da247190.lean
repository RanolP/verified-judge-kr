import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2024-12-19 선고 2020다247190 (임금[특정 시점에 재직 중인 근로자에게만 지급하는 조건이 부가된 정기상여금 등의 통상임금 해당 여부가 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2024-12-19_2020다247190.md` (sha256 `c1ad6ec14f4d6a5c…`).
문장 대장: `docs/overt56/ledger/2020다247190.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2020Da247190

namespace I1

/-!
## 쟁점 2020다247190-1 — 검증용(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당한다
[s156] 원문: "이 사건 상여금은 재직조건에도 불구하고 소정근로의 대가로서 정기적, 일률적으로 지급하는 통상임금에 해당한다"

이 판결이 스스로 세운 법리로 증명함: extra_qualification, no_fixity_2024, over_sched_days, pure_performance, regular_bonus, statutory_allowance
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s155] 원문: "정기상여금(짝수 월), 설·추석상여금, 하계상여금으로 나누어 연간 총 9회 분할 지급하도록 정하면서" -/
  f1 : w.schedule = some .periodic
  /-- [s124] 원문: "이 사건 및 이 판결 선고 시점에 이 판결이 변경하는 법리가 재판의 전제가 되어 통상임금 해당 여부가 다투어져 법원에 계속 중인 사건들(이하 ‘병행사건’이라 한다)에는 구체적 사건의 권리구제를 목적으로 하는 사법의 본질상 새로운 법리를 소급 적용하여야 한다" -/
  f2 : w.parallel = some true
  /-- [s155] 원문: "호봉제 근로자에게 월 기준급여의 850%를 상여금으로 지급하되" -/
  f3 : w.recipients = some .all
  /-- [s155] 원문: "상여금은 지급일 현재 재직 중인 직원에 한하여 지급하며" -/
  f4 : w.employedCond = some true
  /-- [s155] 원문: "지급일 이전에 퇴직한 직원에게는 지급하지 않는다" -/
  f5 : w.proRata = some false
  /-- [s155] 원문: "월 기준급여의 850%를 상여금으로 지급하되" -/
  f6 : w.basePayShare = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f11 : w.condDays = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f12 : w.performance = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f13 : w.extraQualification = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f14 : w.statutoryAllowance = none

theorem holding (w : World) (hf : Findings w) : Ordinary w := by
  refine ⟨⟨Or.inl ⟨hf.f6, hf.f1⟩, ?_⟩, hf.f1, Or.inl hf.f3, Or.inl (Or.inr hf.f2)⟩
  simp [NotForWork, OverSchedDays, PurePerformance, hf.f11, hf.f12, hf.f13, hf.f14]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schedule := some .periodic
    parallel := some true
    recipients := some .all
    employedCond := some true
    proRata := some false
    basePayShare := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2020다247190-2 — 검증용(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당한다
[s162] 원문: "재직조건이 부가되어 있더라도 근무실적과 무관하게 지급하기로 정해진 월 최소 보장액은 소정근로의 대가로서 정기적, 일률적으로 지급하는 통상임금에 해당하므로"

**미증명** (other): 순환: 소정근로의 대가인지(통상임금인지)가 이 쟁점의 다툼이고, 소정근로 대가성을 말하는 구절은 통상임금에 해당한다는 결론 문장뿐이다. 그 구절에서 forWork를 받으면 결론을 전제로 두는 것이 되어 받지 않았다. 기관장 전원에게 준다는 구절도 없어 일률성을 옮기지 않았다. 정기성, 순수한 성과급이 아니라는 점, 새 법리의 적용은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s160] 원문: "기관장 성과급 중 월 하한 20만 원은 특정 시점 전에 퇴직하더라도 지급되는 월 최소 보장액으로" -/
  f1 : w.schedule = some .periodic
  /-- [s124] 원문: "이 사건 및 이 판결 선고 시점에 이 판결이 변경하는 법리가 재판의 전제가 되어 통상임금 해당 여부가 다투어져 법원에 계속 중인 사건들(이하 ‘병행사건’이라 한다)에는 구체적 사건의 권리구제를 목적으로 하는 사법의 본질상 새로운 법리를 소급 적용하여야 한다" -/
  f2 : w.parallel = some true
  /-- [s160] 원문: "월 하한 20만 원은 특정 시점 전에 퇴직하더라도 지급되는 월 최소 보장액으로" -/
  f3 : w.guaranteed = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Regular w ∧ ¬ PurePerformance w ∧ NewDoctrine w := by
  exact ⟨hf.f1, by simp [PurePerformance, hf.f3], Or.inr hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schedule := some .periodic
    parallel := some true
    guaranteed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2020다247190-3 — 검증용(사후 검증)

법원의 결론: 근로시간·휴게·휴일 규정의 적용에서 제외되지 않는다
[s164] 원문: "원고들은 근로기준법 제63조 제4호, 근로기준법 시행령 제34조에서 정한 관리·감독 업무에 종사하는 근로자에 해당하지 않는다고 판단하였다"

**미증명** (other): 순환: 관리·감독자인지가 다툼이고, 경영자와 일체를 이루는 지위와 근무시간의 자유재량을 부정한 구절은 그 다툼에 대한 판단이어서 전제로 받지 않았다. 노무관리·채용 결정에 참여한 증거가 없다는 점과 정해진 근무시간을 지킬 의무가 있었다는 점은 옮길 원자 필드가 없다.
-/

end I3

namespace I4

/-!
## 쟁점 2020다247190-4 — 검증용(사후 검증)

법원의 결론: 월의 통상임금 산정 기준시간 수를 정했다
[s170] 원문: "토요일에 유급으로 처리되는 시간을 8시간으로 보아 시간급 통상임금 산정을 위한 기준시간 수는 월 243시간이라고 판단하였다"

**미증명** (other): 순환: 다툼이 토요일의 유급 처리 시간이 8시간인지였다. 1주의 시간 수 56(= 40 + 토요일 8 + 일요일 8)을 전제로 두려면 다툼에 대한 판단(토요일 8시간)을 그대로 받아야 한다. 56시간이 주어지면 규칙은 월 243시간을 내므로 규칙과 법원 결론은 어긋나지 않는다.
-/

end I4

end VJK.Labor.OvertimeLeave.Cases.C2020Da247190
