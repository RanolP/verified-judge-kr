import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 1988-03-22 선고 87도2171 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_1988-03-22_87도2171.md` (sha256 `a627ed86b502d296…`).
문장 대장: `docs/traffic3/ledger/87도2171.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C87Do2171

namespace I1

/-!
## 쟁점 87도2171-1 — hold-out(사후 검증)

법원의 결론: 공소를 제기할 수 있다(특례가 적용되지 않는다)
[s18] 원문: "위 법조항의 법리를 오해한 나머지 판결결과에 영향을 미친 것이라 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: centerline_unavoidable
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고인이 사고택시를 시속 60킬로미터의 속력으로 운행하던 중" -/
  f1 : w.accusedDrove = true
  /-- [s8] 원문: "피고인이 사고택시를 시속 60킬로미터의 속력으로 운행하던 중" -/
  f2 : w.whileDriving = true
  /-- [s8] 원문: "시속 60킬로미터의 속력으로 운행하던 중" -/
  f3 : w.speed = some 60
  /-- [s8] 원문: "진행차선인 2차선상에 고여 있는 빗물을 피해가기 위하여 1차선으로 차선을 변경하다가" -/
  f4 : w.laneMarked = true
  /-- [s8] 원문: "차가 빗길에 미끄러지면서 중앙선을 침범하게 되었고" -/
  f5 : Line.center ∈ w.crossedLines
  /-- [s9] 원문: "교통사고처리특례법 제3조 제2항 단서 제2호 전단의 경우에는 해당하지 아니한다는 취지로 판단하고 있다" -/
  f6 : w.raised = some [.clause .centerline]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "그 중앙선 침범이 부득이한 사유에 기한 것이라고는 할 수 없다" -/
  a1 : ¬ w.unavoidable

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : AnyClauseAct w := by
  exact ⟨.centerline, hf.f5, Or.inr hf.f4, Or.inr ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    speed := some 60
    crossedLines := [.center]
    raised := some [.clause .centerline] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C87Do2171
