import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2026-05-08 선고 2025도14445 (교통사고처리특례법위반(치상))

원문: precedent-kr `형사/대법원/대법원_2026-05-08_2025도14445.md` (sha256 `56bbe54a4a9d6464…`).
문장 대장: `docs/traffic3/ledger/2025도14445.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2025Do14445

namespace I1

/-!
## 쟁점 2025도14445-1 — 검증용(사후 검증)

법원의 결론: 공소를 제기할 수 있다(특례가 적용되지 않는다)
[s30] 원문: "이러한 원심의 판단에는 중앙선 침범과 교통사고 사이의 인과관계에 관한 법리를 오해함으로써 판결에 영향을 미친 위법이 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "상해를 입게 하였다" -/
  f1 : w.charge = .injury
  /-- [s15] 원문: "제3조 제2항 단서 제2호 전단의 중앙선 침범 사고 및 제6호의 보행자 보호의무 위반 사고에 해당하는지" -/
  f2 : w.raised = some [.clause .centerline, .clause .crosswalk]
  /-- [s10] 원문: "피고인은 2023. 6. 27. 09:30경 피고인 차량을 운전하여" -/
  f3 : w.accidentDate = some 20230627
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.lawBefore = none
  /-- [s26] 원문: "이 사건 교통사고는 피고인이 좌회전이 금지된 황색 실선의 중앙선을 침범하여 좌회전을 시도하는 단일한 행위 중에 발생한 것으로" -/
  f5 : Line.center ∈ w.crossedLines

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "부득이한 사유가 있었다고 볼 만한 사정도 없다" -/
  a1 : ¬ w.unavoidable
  /-- [s26] 원문: "피고인의 중앙선 침범 행위가 이 사건 교통사고 발생의 직접적인 원인이 되었다고 볼 수 있다" -/
  a2 : w.directCause .centerline

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excluded3 w := by
  refine excluded3_of_clause w .centerline ⟨hf.f1, ⟨hf.f5, Or.inl ?_, Or.inr ha.a1⟩, ha.a2⟩
  simp [Since, lawHas, AccidentOnOrAfter, hf.f3, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .centerline, .clause .crosswalk]
    accidentDate := some 20230627
    crossedLines := [.center]
    directCause := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2025Do14445
