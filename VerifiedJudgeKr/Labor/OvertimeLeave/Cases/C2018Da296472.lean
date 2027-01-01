import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2025-01-23 선고 2018다296472 (임금)

원문: precedent-kr `민사/대법원/대법원_2025-01-23_2018다296472.md` (sha256 `48ed56dd5f8d361e…`).
문장 대장: `docs/overt56/ledger/2018다296472.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2018Da296472

namespace I1

/-!
## 쟁점 2018다296472-1 — 검증용(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당한다
[s18] 원문: "이 사건 정근수당은 재직조건에도 불구하고 소정근로의 대가로서 정기적, 일률적으로 지급하는 통상임금에 해당한다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "매년 1월과 7월의 보수지급일에" -/
  f1 : w.schedule = some .periodic
  /-- [s19] 원문: "원심이 변경되기 전의 판례에 따라 고정성을 통상임금의 개념적 징표로 보아 이를 전제로 판단한 부분은 적절하지 아니하나" -/
  f2 : w.parallel = some true
  /-- [s17] 원문: "상근임원 및 직원에게 근무 연수에 따라 월본봉액의 일정 비율에 해당하는 금액을 정근수당으로 지급하도록 정하면서" -/
  f3 : w.recipients = some .all
  /-- [s17] 원문: "정근수당 지급대상은 수당 지급월 1일 현재 임직원 신분을 보유하고" -/
  f4 : w.employedCond = some true
  /-- [s17] 원문: "월본봉액의 일정 비율에 해당하는 금액을 정근수당으로 지급하도록" -/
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
    basePayShare := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018다296472-2 — 검증용(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당한다
[s28] 원문: "위와 같은 내용의 근무일수 조건이 있다고 하더라도 소정근로의 대가로서 정기적, 일률적으로 지급하기로 정한 통상임금에 해당한다"

**미증명** (no_facts): 소정근로일수의 수치가 판결문에 없다. 근무일수 15일이 소정근로일수를 넘지 않는다는 것은 대법원의 판단으로만 있고, 그 구절을 전제로 두면 배제 사유가 없다는 규칙의 결론을 돌려 말하는 것이 되어 받지 않았다. 지급 대상이 근로자 전부라는 구절이 없어 일률성도 서지 않는다. 기준급여의 일정 비율을 주기로 나누어 주는 상여금(소정근로의 대가)이라는 점과 새 법리의 적용은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "매년 4월과 10월에 각 60%씩 지급하는 것으로 규정하였다" -/
  f1 : w.schedule = some .periodic
  /-- [s19] 원문: "원심이 변경되기 전의 판례에 따라 고정성을 통상임금의 개념적 징표로 보아 이를 전제로 판단한 부분은 적절하지 아니하나" -/
  f2 : w.parallel = some true
  /-- [s25] 원문: "15일 미만 근무한 경우 지급하지 아니한다" -/
  f3 : w.condDays = some 15
  /-- [s23] 원문: "기본급의 120%를 지급하되, 매년 4월과 10월에 각 60%씩 지급하는 것으로 규정하였다" -/
  f6 : w.basePayShare = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : RegularBonus w ∧ NewDoctrine w := by
  exact ⟨⟨hf.f6, hf.f1⟩, Or.inr hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schedule := some .periodic
    parallel := some true
    condDays := some 15
    basePayShare := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2018다296472-3 — 검증용(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s39] 원문: "이는 근로기준법에서 말하는 임금에 해당하지 않고 그 결과 통상임금에도 해당하지 않는다고 봄이 타당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s35] 원문: "선택적 복지제도를 시행하여 왔고 이에 따라 피고 소속 근로자들은 직종과 근무연수 및 가족관계에 따라 연도별로 복지포인트를 배정받았다" -/
  f1 : w.schedule = some .welfarePoints

theorem holding (w : World) (hf : Findings w) : NotOrdinary w := by
  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr hf.f1))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schedule := some .welfarePoints }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Labor.OvertimeLeave.Cases.C2018Da296472
