import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2025-07-16 선고 2024도16742 (교통사고처리특례법위반(치상))

원문: precedent-kr `형사/대법원/대법원_2025-07-16_2024도16742.md` (sha256 `8baa5bd0127c3764…`).
문장 대장: `docs/traffic3/ledger/2024도16742.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2024Do16742

namespace I1

/-!
## 쟁점 2024도16742-1 — 검증용(사후 검증)

법원의 결론: 공소를 제기할 수 있다(특례가 적용되지 않는다)
[s14] 원문: "이와 달리 판단하여 이 사건 공소를 기각한 원심판결에는 도로교통법의 신호 또는 지시에 따를 의무의 내용, 교통사고처리 특례법 위반(치상)죄의 인과관계 등에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다"

이 판결이 스스로 세운 법리로 증명함: direct_cause_signal, red_turn_green
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피해자에게 상해를 입힌 사실" -/
  f1 : w.charge = .injury
  /-- [s13] 원문: "제2항 단서 제1호의 신호위반" -/
  f2 : w.raised = some [.clause .signal]
  /-- [s12] 원문: "이 사건 사고 발생 당시 교차로의 차량신호등은 적색이고 횡단보도의 보행등은 녹색이었던 사실, 그런데도 피고인은 횡단보도 정지선에서 정지하지 아니한 채 횡단보도를 통과한 후 교차로에 진입하여 우회전하다가" -/
  f6 : w.redRightTurn = some .crossedOnGreen

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "신호위반의 우회전 행위가 사고 발생의 직접적인 원인이 되었다고 봄이 타당하므로" -/
  a2 : w.directCause .signal

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excluded3 w := by
  exact excluded3_of_clause w .signal ⟨hf.f1, Or.inr (Or.inr hf.f6), ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .signal]
    redRightTurn := some .crossedOnGreen
    directCause := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2024Do16742
