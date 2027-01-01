import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2011-07-28 선고 2009도8222 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_2011-07-28_2009도8222.md` (sha256 `c9a8902c7ab876ef…`).
문장 대장: `docs/traffic3/ledger/2009도8222.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2009Do8222

namespace I1

/-!
## 쟁점 2009도8222-1 — 보정용

법원의 결론: 공소를 제기할 수 있다(특례가 적용되지 않는다)
[s14] 원문: "이 사건 사고는 교통사고처리특례법 제3조 제1항, 제2항 단서 제1호의 신호위반으로 인한 업무상과실치상죄에 해당한다 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: direct_cause_signal, red_turn_green
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피해자에게 그 판시의 상해를 입힌 사실" -/
  f1 : w.charge = .injury
  /-- [s14] 원문: "교통사고처리특례법 제3조 제1항, 제2항 단서 제1호의 신호위반" -/
  f2 : w.raised = some [.clause .signal]
  /-- [s12] 원문: "피고인은 횡단보도 정지선에서 정지하지 아니한 채 횡단보도를 통과하여 교차로에 진입·우회전을 하다가" -/
  f3 : w.accusedDrove = true
  /-- [s12] 원문: "교차로에 진입·우회전을 하다가 당시 신호에 따라 위 교차로를 지나 같은 방향으로 직진하던 피해자 운전의 자전거를 왼쪽 앞 범퍼로 들이받아" -/
  f4 : w.whileDriving = true
  /-- [s12] 원문: "거기에 설치되어 있던 보행등은 녹색이었고" -/
  f5 : w.pedLight = .green
  /-- [s12] 원문: "그 횡단보도에 차량용 보조등은 설치되어 있지 아니하였으나 거기에 설치되어 있던 보행등은 녹색이었고, 위 삼거리 교차로의 차량용 신호등은 적색이었던 사실, 그럼에도 불구하고 피고인은 횡단보도 정지선에서 정지하지 아니한 채 횡단보도를 통과하여 교차로에 진입·우회전을 하다가" -/
  f6 : w.redRightTurn = some .crossedOnGreen

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "위 신호위반의 우회전행위와 위 사고 발생 사이에는 직접적인 원인관계가 존재한다고 봄이 상당하다" -/
  a2 : w.directCause .signal

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excluded3 w := by
  exact excluded3_of_clause w .signal ⟨hf.f1, Or.inr (Or.inr hf.f6), ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .signal]
    pedLight := .green
    redRightTurn := some .crossedOnGreen
    directCause := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2009Do8222
