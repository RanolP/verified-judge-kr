import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2020-12-24 선고 2020도8675 (교통사고처리특례법위반(치상))

원문: precedent-kr `형사/대법원/대법원_2020-12-24_2020도8675.md` (sha256 `14afd1e9da40573a…`).
문장 대장: `docs/traffic3/ledger/2020도8675.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2020Do8675

namespace I1

/-!
## 쟁점 2020도8675-1 — 검증용(사후 검증)

법원의 결론: 공소를 제기할 수 있다(특례가 적용되지 않는다)
[s15] 원문: "원심의 위와 같은 판단과 조치는 앞서 본 법리에 따른 것으로서 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고인이 운전하는 자동차가 이 사건 사고 장소인 횡단보도에 진입한 순간" -/
  f1 : w.accusedDrove = true
  /-- [s13] 원문: "피고인이 운전하는 자동차가 이 사건 사고 장소인 횡단보도에 진입한 순간" -/
  f2 : w.whileDriving = true
  /-- [s13] 원문: "피해자가 뛰어서 피고인 자동차 진행 방향 좌측에서 우측으로 횡단보도를 건너기 시작한 사실" -/
  f3 : w.pedOnCrosswalk = true
  /-- [s13] 원문: "피해자가 뛰어서 피고인 자동차 진행 방향 좌측에서 우측으로 횡단보도를 건너기 시작한 사실" -/
  f4 : w.pedMode = .walking
  /-- [s13] 원문: "이 사건 사고 장소는 횡단보행자용 신호기가 설치되지 않아" -/
  f5 : w.pedLight = .noSignal
  /-- [s14] 원문: "피고인이 ‘횡단보도에서의 보행자 보호의무’를 위반하지 않았다고 보아 공소기각 판결을 선고한 제1심판결을 파기하고" -/
  f6 : w.raised = some [.clause .crosswalk]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "피고인이 이를 게을리한 것은 도로교통법 제27조 제1항에서 정한 ‘횡단보도에서의 보행자 보호의무’를 위반한 것이라고 판단하였다" -/
  a1 : w.failedToYield

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : AnyClauseAct w := by
  exact ⟨.crosswalk, ⟨hf.f3, by simp [hf.f5], by simp [hf.f4]⟩, Or.inl ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .crosswalk]
    pedOnCrosswalk := true
    failedToYield := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2020Do8675
