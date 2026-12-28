import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2025-08-14 선고 2023다216777 (임금[성과급의 통상임금성이 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2025-08-14_2023다216777.md` (sha256 `929f7c5cdf7a37bc…`).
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

**미증명** (no_facts): 지급 대상이 근로자 전부라는 구절이 없어 일률성이 서지 않는다. s23은 재직 중인 사람에 한한다는 제한만 적었다. 기준급여의 일정 비율을 주기로 나누어 주는 상여금(소정근로의 대가)이라는 점과 새 법리의 적용은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "기준임금의 연간 300%에 해당하는 기본상여금을 연간 일정 주기로 나누어 지급하되" -/
  f1 : w.schedule = some .periodic
  /-- [s23] 원문: "지급기준일 현재 재직 중에 있는 사람에 한하고" -/
  f2 : w.employedCond = some true
  /-- [s4] 원문: "2023. 1. 13. 선고" -/
  f3 : w.parallel = some true
  /-- [s23] 원문: "기본급 등 기준임금의 연간 300%에 해당하는 기본상여금을 연간 일정 주기로 나누어 지급하되" -/
  f6 : w.basePayShare = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : RegularBonus w ∧ NewDoctrine w := by
  exact ⟨⟨hf.f6, hf.f1⟩, Or.inr hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schedule := some .periodic
    employedCond := some true
    parallel := some true
    basePayShare := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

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
  /-- [s39] 원문: "경영평가성과급(월 기본급의 0~300%)" -/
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
