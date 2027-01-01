import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 1997-06-13 선고 96도3069 (도로교통법위반)

원문: precedent-kr `형사/대법원/대법원_1997-06-13_96도3069.md` (sha256 `f79369d6662338cf…`).
문장 대장: `docs/dui44/ledger/96도3069.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C96Do3069

namespace I1

/-!
## 쟁점 96도3069-1 — hold-out(사후 검증)

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s17] 원문: "법리를 오해하여 판결의 결과에 영향을 미친 위법이 있다 할 것이다"

**미증명** (no_facts): 요구된 측정이 호흡측정기에 의한 것이라는 인정사실 구절이 없다('음주측정을 요구받았을', '음주측정 요구에 불응'이라고만 적혀 있다). 그래서 request를 옮기지 못해 NotComplied w가 나오지 않는다. 운전자, 벌칙 조문의 주체, 측정 사유(1995. 7. 1. 이후의 상당한 이유)는 부분 증명했다. 법원이 말한 '사후의 음주측정에 의하여 음주운전 여부를 확인할 수 없음이 명백하지 않는 한'이라는 요건은 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "1996. 3. 27. 00:30경 경찰공무원으로부터 음주측정을 요구받았을 당시" -/
  f1 : w.actDate = some 19960327
  /-- [s14] 원문: "무면허로 자동차를 운전하고 가다가 22:20경 같은 동 주택가 이면도로 교차로에서" -/
  f2 : w.vehicle = some .automobile
  /-- [s14] 원문: "무면허로 자동차를 운전하고 가다가 22:20경 같은 동 주택가 이면도로 교차로에서" -/
  f3 : w.operation = some .drove
  /-- [s14] 원문: "무면허로 자동차를 운전하고 가다가 22:20경 같은 동 주택가 이면도로 교차로에서" -/
  f4 : w.place = some .road
  /-- [s14] 원문: "그 때 피고인은 경찰공무원의 음주측정 요구에 불응하였던 사실" -/
  f5 : w.response = some .refused
  /-- [m3] 원문: "제107조의2 제2호" -/
  f6 : w.penalty = some .art107_2

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "위 음주측정의 요구 당시에 피고인이 술에 취한 상태에서 운전하였다고 인정할 만한 상당한 이유가 있었다 할 것이고" -/
  a1 : Suspicion w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Driver w ∧ RefusalSubject w ∧ RequestGround w := by
  refine ⟨⟨Or.inl hf.f2, Or.inl hf.f3, Or.inr (Or.inl hf.f4)⟩, Or.inr ⟨?_, ha.a1⟩, Or.inr ⟨?_, ha.a1⟩⟩ <;>
    simp [SuspicionEra, SuspicionGround, byVersion, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 19960327
    penalty := some .art107_2
    vehicle := some .automobile
    operation := some .drove
    place := some .road
    response := some .refused
    suspicion := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, Suspicion, SensorOnly, OpenPlace, ClosedPremises, UnableToBlow, LungShort]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C96Do3069
