import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2012-03-15 선고 2011도17117 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_2012-03-15_2011도17117.md` (sha256 `0c4af525b9ed88bb…`).
문장 대장: `docs/traffic3/ledger/2011도17117.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2011Do17117

namespace I1

/-!
## 쟁점 2011도17117-1 — 보정용

법원의 결론: 공소를 제기할 수 있다(특례가 적용되지 않는다)
[s13] 원문: "이러한 원심판결에는 신호위반과 교통사고 사이의 인과관계에 관한 법리를 오해함으로써 판결에 영향을 미친 위법이 있다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: direct_cause_signal, red_light
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "공소외인 등으로 하여금 상해를 입게 하였다" -/
  f1 : w.charge = .injury
  /-- [s8] 원문: "신호를 위반하여 진행한 과실로" -/
  f2 : w.raised = some [.clause .signal]
  /-- [s8] 원문: "피고인은 2011. 5. 21. 02:27경 업무로 택시를 운전하여" -/
  f3 : w.accidentDate = some 20110521
  /-- [s11] 원문: "차량 신호등이 적색 등화임에도 횡단보도 앞의 정지선 직전에 정지하지 아니한 채 계속하여 택시를 운전하여 횡단보도로 진입한 사실" -/
  f4 : w.ranRed = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "피고인의 신호위반행위는 이 사건 교통사고 발생의 직접적인 원인이 되었다고 보아야 할 것이다" -/
  a1 : w.directCause .signal
  /-- [s11] 원문: "피고인 진행방향의 차량 신호등이 적색 등화에서 녹색 등화로 바뀐 사실" -/
  a2 : w.signalForPath

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excluded3 w := by
  exact excluded3_of_clause w .signal ⟨hf.f1, Or.inr (Or.inl ⟨hf.f4, ha.a2⟩), ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .signal]
    accidentDate := some 20110521
    ranRed := true
    directCause := fun _ => True
    signalForPath := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2011Do17117
