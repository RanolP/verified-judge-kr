import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 1998-07-28 선고 98도832 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_1998-07-28_98도832.md` (sha256 `b715c436cce46089…`).
문장 대장: `docs/traffic3/ledger/98도832.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C98Do832

namespace I1

/-!
## 쟁점 98도832-1 — hold-out(사후 검증)

법원의 결론: 공소를 제기할 수 있다(특례가 적용되지 않는다)
[s8] 원문: "교통사고처리특례법이 규정하는 중앙선 침범에 관한 법리를 오해한 위법이 있다고 할 수 없으므로, 논지는 모두 이유가 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "공소외 6, 공소외 7과 그 차량에 타고 있던 피해자 공소외 8 외 3인이 각 상해를 입은 사실" -/
  f1 : w.charge = .injury
  /-- [s8] 원문: "피고인이 편도 2차선 도로의 2차로를 진행하다가 운전기기 조작을 제대로 하지 못하여 1차선으로 급차선변경을 함으로써" -/
  f2 : w.accusedDrove = true
  /-- [s8] 원문: "피고인이 편도 2차선 도로의 2차로를 진행하다가 운전기기 조작을 제대로 하지 못하여 1차선으로 급차선변경을 함으로써" -/
  f3 : w.whileDriving = true
  /-- [s8] 원문: "피고인 차량도 곧바로 중앙선을 침범하여 들어가서 마주오던 피해자 공소외 6, 공소외 7 운전의 차량을 순차로 들이받아서" -/
  f4 : Line.center ∈ w.crossedLines
  /-- [s8] 원문: "편도 2차선 도로의 2차로" -/
  f5 : w.laneMarked = true
  /-- [s8] 원문: "교통사고처리특례법이 규정하는 중앙선 침범에 관한 법리" -/
  f6 : w.raised = some [.clause .centerline]
  /-- [s10] 원문: "피고인 차량은 자동차종합보험에 가입되어 있는 사실이 인정되므로" -/
  f7 : ({ kind := .comprehensive } : Policy) ∈ w.policies

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "부득이하게 중앙선을 넘어간 것이라는 피고인의 주장을 배척하였는바, 관련 증거들을 기록과 대조하여 검토하여 보면, 그와 같은 원심의 사실인정과 판단은 정당하고" -/
  a1 : ¬ w.unavoidable

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : AnyClauseAct w := by
  exact ⟨.centerline, hf.f4, Or.inr hf.f5, Or.inr ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .centerline]
    crossedLines := [.center]
    policies := [{ kind := .comprehensive }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 98도832-2 — hold-out(사후 검증)

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s10] 원문: "이 부분에 관한 공소는 그 절차가 법률에 위반하여 무효인 경우에 해당하므로 그 부분 공소를 기각하였어야 함에도 불구하고"

이 판결이 스스로 세운 법리로 증명함: direct_cause
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피해자 공소외 1, 공소외 4, 공소외 5에 관한 상해의 교통사고는" -/
  f1 : w.charge = .injury
  /-- [s8] 원문: "피고인이 편도 2차선 도로의 2차로를 진행하다가 운전기기 조작을 제대로 하지 못하여 1차선으로 급차선변경을 함으로써" -/
  f2 : w.accusedDrove = true
  /-- [s8] 원문: "피고인이 편도 2차선 도로의 2차로를 진행하다가 운전기기 조작을 제대로 하지 못하여 1차선으로 급차선변경을 함으로써" -/
  f3 : w.whileDriving = true
  /-- [s10] 원문: "이 부분 교통사고는 교통사고처리특례법 제3조 제2항 제2호 단서 전단이 규정하는 중앙선침범사고라고 할 수 없는데" -/
  f4 : w.raised = some [.clause .centerline]
  /-- [s10] 원문: "피고인 차량은 자동차종합보험에 가입되어 있는 사실이 인정되므로" -/
  f5 : ({ kind := .comprehensive } : Policy) ∈ w.policies

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "위 사고의 발생에 있어서는 피고인의 중앙선 침범행위가 직접적인 원인이 되지 않았음이 명백하다" -/
  a1 : ¬ w.directCause .centerline
  /-- [s10] 원문: "피고인 차량은 자동차종합보험에 가입되어 있는 사실이 인정되므로 이 부분에 관한 공소는 그 절차가 법률에 위반하여 무효인 경우에 해당하므로" -/
  a2 : w.art4Policy ({ kind := .comprehensive } : Policy)

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Barred w := by
  refine Or.inr ⟨⟨⟨hf.f2, Or.inl hf.f3, Or.inl hf.f1⟩, insured_intro w _ hf.f5 rfl ha.a2⟩, ?_⟩
  simp only [RaisedFail4, hf.f4]
  intro g hg hm
  simp at hg
  subst hg
  exact ha.a1 hm.2.2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .centerline]
    policies := [{ kind := .comprehensive }]
    art4Policy := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.TrafficAccident.Cases.C98Do832
