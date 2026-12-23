import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 1986-03-11 선고 86도50 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_1986-03-11_86도50.md` (sha256 `8a5f0db2ed89b4c6…`).
문장 대장: `docs/traffic3/ledger/86도50.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C86Do50

namespace I1

/-!
## 쟁점 86도50-1 — hold-out(사후 검증)

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s10] 원문: "구 교통사고처리특례법 제3조 제2항 단서 2호에서 말하는 차선이 설치된 도로의 중앙선을 침범한 경우에는 해당하지 아니한다고 할 것이다"

**미증명** (no_facts): 법원은 원심이 확정한 사실관계를 든 뒤 곧바로 '중앙선을 침범한 경우에는 해당하지 아니한다'고 결론만 적었다. 규칙으로 단서 불해당을 끌어내려면 부득이한 사유가 있다는 판단(unavoidable)이나 중앙선 침범이 사고의 직접 원인이 아니라는 판단(¬ directCause)이 있어야 하는데, 그 판단을 말하는 구절도 그 법리를 밝힌 문장도 판결문에 없다. 결론 문장을 판단 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "구 교통사고처리특례법 제3조 제2항 단서 2호에서 말하는 차선이 설치된 도로의 중앙선을 침범한 경우에는 해당하지 아니한다" -/
  f1 : w.raised = some [.clause .centerline]
  /-- [s9] 원문: "차체가 왼쪽으로 한바퀴 돌면서 중앙선을 넘어 반대차선 끝에 있던 지하철공사로 파놓은 웅덩이에 차량 뒷부분이 굴러 넘어지게 하여" -/
  f2 : Line.center ∈ w.crossedLines
  /-- [s9] 원문: "차체가 왼쪽으로 한바퀴 돌면서 중앙선을 넘어 반대차선 끝에 있던 지하철공사로 파놓은 웅덩이에 차량 뒷부분이 굴러 넘어지게 하여" -/
  f3 : w.keptAcross = false
  /-- [s9] 원문: "택시를 편도 2차선도로의 1차선을 따라 시속 40킬로미터로 운행하던중" -/
  f4 : w.laneMarked = true
  /-- [s9] 원문: "택시를 편도 2차선도로의 1차선을 따라 시속 40킬로미터로 운행하던중" -/
  f5 : w.whileDriving = true
  /-- [s8] 원문: "피고인이 원판시 일시, 장소에서 그 운전의 신진교통소속" -/
  f6 : w.accusedDrove = true
  /-- [s9] 원문: "피고인의 택시에 타고 있던 피해자 김행자에게 부상을 입힌 것이라면" -/
  f7 : w.charge = .injury

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .centerline]
    crossedLines := [.center] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C86Do50
