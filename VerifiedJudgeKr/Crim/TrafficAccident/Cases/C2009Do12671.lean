import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2011-04-28 선고 2009도12671 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_2011-04-28_2009도12671.md` (sha256 `d6a5917171413caf…`).
문장 대장: `docs/traffic3/ledger/2009도12671.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2009Do12671

namespace I1

/-!
## 쟁점 2009도12671-1 — 보정용

법원의 결론: 공소를 제기할 수 있다(특례가 적용되지 않는다)
[s11] 원문: "원심판결에는 특례법 제3조 제2항 단서 제6호에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: direct_cause_crosswalk, other_victim
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고인이 그 주의의무를 위반하여 운전한 업무상 과실로써 야기된 것이고, 피해자의 상해는" -/
  f1 : w.charge = .injury
  /-- [s9] 원문: "피고인이 운전하는 자동차가 이 사건 횡단보도를 통행하는 공소외인을 충격하고" -/
  f2 : w.accusedDrove = true
  /-- [s9] 원문: "피고인이 운전하는 자동차가 이 사건 횡단보도를 통행하는 공소외인을 충격하고" -/
  f3 : w.whileDriving = true
  /-- [s9] 원문: "이 사건 횡단보도를 통행하는 공소외인을 충격하고" -/
  f4 : w.pedOnCrosswalk = true
  /-- [s10] 원문: "특례법 제3조 제2항 단서 제6호에서 정한 횡단보도 보행자 보호의무의 위반행위" -/
  f5 : w.raised = some [.clause .crosswalk]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "도로교통법 제27조 제1항의 규정에 따른 횡단보도 보행자인 공소외인" -/
  a1 : PedProtected w
  /-- [s10] 원문: "횡단보도 보행자인 공소외인에 대하여 피고인이 그 주의의무를 위반하여 운전한 업무상 과실" -/
  a2 : w.failedToYield
  /-- [s10] 원문: "피해자의 상해는 이를 직접적인 원인으로 하여 발생한 것으로 보아야 하는 이상" -/
  a3 : w.directCause .crosswalk

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excluded3 w := by
  exact excluded3_of_clause w .crosswalk ⟨hf.f1, ⟨ha.a1, Or.inl ha.a2⟩, ha.a3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .crosswalk]
    pedOnCrosswalk := true
    failedToYield := True
    directCause := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base, PedProtected]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2009Do12671
