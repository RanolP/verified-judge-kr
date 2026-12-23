import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 1985-06-11 선고 84도2923 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_1985-06-11_84도2923.md` (sha256 `25b1fd8f28a69a78…`).
문장 대장: `docs/traffic3/ledger/84도2923.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C84Do2923

namespace I1

/-!
## 쟁점 84도2923-1 — hold-out(사후 검증)

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s13] 원문: "위 특례법의 예외규정에 해당한다고도 할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고인이 중앙선을 침범하여 운전한 행위로 인하여 일어난 것이라고는 할 수 없은즉 , 위 특례법의 예외규정에 해당한다고도 할 수 없다" -/
  f1 : w.raised = some [.clause .centerline]
  /-- [s8] 원문: "본건 사고는 피고인이 1983.11.9.15:00경" -/
  f2 : w.accidentDate = some 19831109
  /-- [s9] 원문: "버스를 운전하여 해남군 삼산면 대흥사 주차장을 출발 해남읍을 향하여 시속 50키로미터의 속력으로 진행하다가" -/
  f3 : w.accusedDrove = true
  /-- [s9] 원문: "버스를 운전하여 해남군 삼산면 대흥사 주차장을 출발 해남읍을 향하여 시속 50키로미터의 속력으로 진행하다가" -/
  f4 : w.whileDriving = true
  /-- [s9] 원문: "시속 50키로미터의 속력으로" -/
  f5 : w.speed = some 50
  /-- [s9] 원문: "중앙선이 설치되어 있는 노폭 5.8미터의 2차선 도로" -/
  f6 : w.laneMarked = true
  /-- [s9] 원문: "동인을 피하기 위하여 중앙선을 침범하면서 진행하였으나" -/
  f7 : Line.center ∈ w.crossedLines
  /-- [s9] 원문: "위 피해자에게 전치 10주의 우경골 개방성 골절상을 입게 한 사실" -/
  f8 : w.charge = .injury

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "피고인이 중앙선을 침범하여 운전한 행위로 인하여 일어난 것이라고는 할 수 없은즉" -/
  a1 : ¬ w.directCause .centerline

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : RaisedGroundsFail w := by
  refine ⟨_, hf.f1, by simp, ?_⟩
  intro g hg hm
  simp at hg
  subst hg
  exact ha.a1 hm.2.2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .centerline]
    accidentDate := some 19831109
    speed := some 50
    crossedLines := [.center] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C84Do2923
