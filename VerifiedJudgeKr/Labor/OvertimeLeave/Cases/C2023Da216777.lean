import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2025-08-14 선고 2023다216777 (임금[성과급의 통상임금성이 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2025-08-14_2023다216777.md` (sha256 `929f7c5cdf7a37bc…`).
원심: 서울고등법원 2023-01-13 선고 2017나2016158, precedent-kr `민사/하급심/서울고등법원_2023-01-13_2017나2016158.md` (sha256 `4be49b20c44a592c…`).
제1심: 서울중앙지방법원 2017-02-03 선고 2013가합64415, precedent-kr `민사/하급심/서울중앙지방법원_2017-02-03_2013가합64415.md` (sha256 `cbb5ae97f87965bb…`).
문장 대장: `docs/overt56/ledger/2023다216777.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2023Da216777

namespace I1

/-!
## 쟁점 2023다216777-1 — 검증용(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당한다
[s26] 원문: "기본상여금은 재직조건에도 불구하고 소정근로의 대가로서 정기적, 일률적으로 지급하는 통상임금에 해당한다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "기준임금의 연간 300%에 해당하는 기본상여금을 연간 일정 주기로 나누어 지급하되" -/
  f1 : w.schedule = some .periodic
  /-- [s23] 원문: "지급기준일 현재 재직 중에 있는 사람에 한하고" -/
  f2 : w.employedCond = some true
  /-- [s27] 원문: "원심이 고정성을 통상임금의 개념적 징표로 전제하여 재직조건이 무효라고 판단한 부분은 적절하지 아니하나" -/
  f3 : w.parallel = some true
  /-- [원심 서울고등법원 2023-01-13 선고 2017나2016158 · a95] 원문: "계속근로관계를 유지하고 있는 근로자들은 근태계산기간 중 중도에 퇴직하거나 지급기준일 현재 휴직 또는 정직 중에 있어 이를 정산 받지 못하게 되는 예외적인 경우를 제외하고는 근로제공 당시 그 업적이나 성과 기타 추가적인 조건의 성취 여부와 무관하게 보수규정에 그 지급율과 지급방법이 정해진 기본상여금을 분기별로 고정적으로 지급받게 된다"
  상급심에서 파기·배척되지 않음: 피고는 재직조건 때문에 고정성이 없다고만 다투었고(a59, s24) 지급 대상은 다투어지지 않았다. 대법원은 재직조건이 무효라는 원심 판단만 적절하지 않다고 하고, 일률적으로 지급하는 통상임금이라는 결론을 유지했다(s26, s27). -/
  f4 : w.recipients = some .all
  /-- [s23] 원문: "기본급 등 기준임금의 연간 300%에 해당하는 기본상여금을 연간 일정 주기로 나누어 지급하되" -/
  f6 : w.basePayShare = some true
  /-- [원심 서울고등법원 2023-01-13 선고 2017나2016158 · a70] 원문: "여기에 평가결과나 업무성과 등을 별도로 요구하고 있지 않다"
  상급심에서 파기·배척되지 않음: 기본상여금의 지급 기준을 정리한 원심의 인정이다. 상고이유는 재직조건에 관한 것이었고(s24) 대법원은 재직조건이 무효라는 판단만 적절하지 않다고 하고 결론을 유지했다(s27). -/
  f7 : w.performance = some false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.condDays = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.extraQualification = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.statutoryAllowance = none

theorem holding (w : World) (hf : Findings w) : Ordinary w := by
  refine ⟨⟨Or.inl ⟨hf.f6, hf.f1⟩, ?_⟩, hf.f1, Or.inl hf.f4, Or.inl (Or.inr hf.f3)⟩
  simp [NotForWork, OverSchedDays, PurePerformance, hf.f7, hf.f8, hf.f9, hf.f10]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schedule := some .periodic
    employedCond := some true
    parallel := some true
    recipients := some .all
    basePayShare := some true
    performance := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2023다216777-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s59] 원문: "환송 후 원심은 위와 같은 파기 취지를 고려하여 기본성과급 중 최소지급분의 범위에 관하여 추가로 심리·판단하여"

**미증명** (court_undetermined): 대법원은 최소지급분이 기준임금의 200%라고 볼 수 없다고 했을 뿐이고, 최소지급분이 있는지와 그 범위는 환송 후 심리하게 했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s41] 원문: "기본성과급의 연간지급률은 200%로 전·하반기 각각 100%씩 지급함을 원칙으로 하며" -/
  f1 : w.schedule = some .periodic
  /-- [s42] 원문: "지급대상은 지급기준일(전년도 6. 15.과 12. 15.)에 재직 중인 사람에 한하며" -/
  f2 : w.employedCond = some true
  /-- [s4] 원문: "2023. 1. 13. 선고" -/
  f3 : w.parallel = some true
  /-- [s39] 원문: "기관 내부평가를 통해 업적·성과 등에 따라 차등 지급하는 성과급" -/
  f8 : w.performance = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schedule := some .periodic
    employedCond := some true
    parallel := some true
    performance := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2023다216777-3 — 검증용(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s55] 원문: "위 각 수당의 통상임금 해당성을 배척한 원심의 판단은 결과적으로 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s54] 원문: "전년도 실적에 대한 공공기관 경영평가결과에 따라 연간지급률이 결정되는 경영성과급" -/
  f1 : w.performance = some true
  /-- [제1심 서울중앙지방법원 2017-02-03 선고 2013가합64415 · b190] 원문: "피고가 위 공공기관 경영실적 평가결과 D등급을 받아 경평지급률이 0%가 되는 경우 피고 소속 직원들은 상반기에 지급받은 기준임금의 50% 상당액 전액을 반환하게 된다"
  상급심에서 파기·배척되지 않음: 원심도 연간지급률이 경영평가결과에 따라 정해진다고 인정하고(a124) 최소지급분이 확정되어 있었다고 볼 근거가 없다고 했다(a160). 대법원은 통상임금이 아니라는 원심 판단을 결과적으로 정당하다고 했고(s55) 이 지급 구조를 달리 보지 않았다. -/
  f2 : w.guaranteed = some false

theorem holding (w : World) (hf : Findings w) : NotOrdinary w := by
  exact Or.inl (Or.inr (Or.inl ⟨hf.f1, hf.f2⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    performance := some true
    guaranteed := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2023다216777-4 — 검증용(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s55] 원문: "위 각 수당의 통상임금 해당성을 배척한 원심의 판단은 결과적으로 정당하다"

**미증명** (no_facts): 대법원이 통상임금이 아니라고 본 이유를 적지 않았다. 자체성과급의 평가 방식과 최소 보장액 유무에 관한 구절이 없고, 장기근속격려금은 5년마다 지급했다는 것만 있어 배제 사유를 끌어낼 사실이 없다.
-/

end I4

end VJK.Labor.OvertimeLeave.Cases.C2023Da216777
