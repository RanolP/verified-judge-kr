import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 1991-02-12 선고 90도2420 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_1991-02-12_90도2420.md` (sha256 `8a69205d2881b1bf…`).
문장 대장: `docs/traffic3/ledger/90도2420.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C90Do2420

namespace I1

/-!
## 쟁점 90도2420-1 — hold-out(사후 검증)

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s10] 원문: "원심의 이와 같은 판단은 정당한 것으로 수긍이 되고"

이 판결이 스스로 세운 법리로 증명함: direct_cause
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고인이 화물자동차를 운전하여 매시 약 40킬로미터의 속도로 진행하던 중" -/
  f1 : w.accusedDrove = true
  /-- [s8] 원문: "피고인이 화물자동차를 운전하여 매시 약 40킬로미터의 속도로 진행하던 중" -/
  f2 : w.whileDriving = true
  /-- [s8] 원문: "매시 약 40킬로미터의 속도로 진행하던 중" -/
  f3 : w.speed = some 40
  /-- [s8] 원문: "화물자동차의 왼쪽 일부가 중앙선을 침범한 상태로 진행하다가" -/
  f4 : Line.center ∈ w.crossedLines
  /-- [s8] 원문: "화물자동차의 진행차선내에서" -/
  f5 : w.laneMarked = true
  /-- [s9] 원문: "교통사고처리특례법 제3조 제2항 단서 제2호 소정의 중앙선침범사고에 해당하지 아니하는 것이라고 판단하였다" -/
  f6 : w.raised = some [.clause .centerline]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "피고인이 중앙선을 침범한 행위로 인하여 이 사건 교통사고가 발생하였다고 볼 수 없으므로" -/
  a1 : ¬ w.directCause .centerline

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : RaisedGroundsFail w := by
  refine ⟨_, hf.f6, by simp, ?_⟩
  intro g hg hm
  simp at hg
  subst hg
  exact not_clauseMet_of_not_cause w _ ha.a1 hm

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    speed := some 40
    crossedLines := [.center]
    raised := some [.clause .centerline] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C90Do2420
