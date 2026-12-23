import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 1985-05-14 선고 85도384 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_1985-05-14_85도384.md` (sha256 `f91fbfa79aafad62…`).
문장 대장: `docs/traffic3/ledger/85도384.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C85Do384

namespace I1

/-!
## 쟁점 85도384-1 — hold-out(사후 검증)

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s12] 원문: "교통사고처리특례법 제3조 제2항 단서 제2호를 적용할 수는 없다"

이 판결이 스스로 세운 법리로 증명함: direct_cause
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "교통사고처리특례법 제3조 제2항 단서 제2호를 적용할 수는 없다" -/
  f1 : w.raised = some [.clause .centerline]
  /-- [s11] 원문: "피해자 강봉원으로 하여금 전치 8주를 요하는 제12흉추압박골절상을 입게 하였다는 것이므로" -/
  f2 : w.charge = .injury
  /-- [s10] 원문: "피고인은 2.5톤 타이탄화물자동차 운전수로서 위 차를 운전하여" -/
  f3 : w.accusedDrove = true
  /-- [s10] 원문: "위 차를 운전하여 영주시에서 경북 풍기읍 방면으로 시속 약 70킬로미터로 진행하던중 이 사건 사고지점에 이르러" -/
  f4 : w.whileDriving = true
  /-- [s11] 원문: "위 자동차를 미끄러지게 하여 중앙선을 넘어 도로좌측 언덕 아래에 굴러떨어져 전복되게 함으로써" -/
  f5 : Line.center ∈ w.crossedLines

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "피고인의 중앙선 침범행위가 이 사건 사고발생의 직접적 원인이 되었다고는 할 수 없으니" -/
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
    crossedLines := [.center] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C85Do384
