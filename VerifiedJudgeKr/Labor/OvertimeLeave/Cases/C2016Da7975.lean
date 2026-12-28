import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2021-12-16 선고 2016다7975 (임금)

원문: precedent-kr `민사/대법원/대법원_2021-12-16_2016다7975.md` (sha256 `36c26db794eefff4…`).
문장 대장: `docs/overt56/ledger/2016다7975.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2016Da7975

namespace I1

/-!
## 쟁점 2016다7975-1 — 검증용(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당한다
[s28] 원문: "명절상여를 소정근로 여부와 상관없이 특정 시점에 재직 중인 근로자에게만 지급하는 임금이라고 볼 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "설날과 추석에 각각 50%의 명절상여를" -/
  f1 : w.schedule = some .periodic
  /-- [s9] 원문: "원고들을 비롯한 소속 근로자에게 상여금을 지급해 왔다" -/
  f2 : w.recipients = some .all
  /-- [s12] 원문: "상여금의 연간 지급률은 800%로 하되, 2월, 4월, 6월, 8월, 10월, 12월 말에 100%씩 합계 600%의 기간상여를, 설날과 추석에 각각 50%의 명절상여를" -/
  f3 : w.basePayShare = some true
  /-- [s29] 원문: "명절상여를 포함해서 이 사건 상여금을 지급일 이전 퇴직자에게도 근무일수에 비례하여 일할 지급한다는 것을 명시하고 있다" -/
  f4 : w.proRata = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.performance = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.variesWithActual = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.condDays = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.extraQualification = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.statutoryAllowance = none

theorem holding (w : World) (hf : Findings w) : Ordinary w := by
  refine ⟨⟨Or.inl ⟨hf.f3, hf.f1⟩, ?_⟩, hf.f1, Or.inl hf.f2, Or.inr ⟨Or.inr ⟨hf.f3, hf.f4, by simp [hf.f7]⟩, ?_⟩⟩
  · simp [NotForWork, OverSchedDays, PurePerformance, hf.f5, hf.f7, hf.f8, hf.f9]
  · simp [BreaksFixity, PurePerformance, hf.f4, hf.f5, hf.f6]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schedule := some .periodic
    recipients := some .all
    basePayShare := some true
    proRata := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C2016Da7975
