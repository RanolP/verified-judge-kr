import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2004-10-15 선고 2004도4789 (도로교통법위반(음주측정거부))

원문: precedent-kr `형사/대법원/대법원_2004-10-15_2004도4789.md` (sha256 `7f29ec5b2e291f33…`).
문장 대장: `docs/dui44/ledger/2004도4789.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2004Do4789

namespace I1

/-!
## 쟁점 2004도4789-1 — 보정용

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s9] 원문: "이 사건 음주측정불응의 범행을 유죄로 인정한 제1심판결을 그대로 유지하였는바, 관계 증거들을 위 법리 및 기록에 비추어 살펴보면, 원심의 위와 같은 인정 및 판단은 정당하다고 수긍이 되고"

**미증명** (no_facts): Refusal w에는 Driver w(차종·조작·장소)와 RequestGround w, NotComplied w가 필요한데, 판결문에 피고인이 어떤 차를 어디서 운전했는지 인정한 구절이 없고, 요구된 측정이 호흡측정기에 의한 것이라는 구절도 없다('음주측정요구'라고만 적혀 있다). 행위일·구법 표기가 없고 벌칙이 제107조의2여서 1995. 7. 1. 이후의 측정 사유(SuspicionGround)도 끌어낼 수 없다. 벌칙 조문의 주체(RefusalSubject)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none
  /-- [m1] 원문: "제107조의2 제2호" -/
  f3 : w.penalty = some .art107_2
  /-- [s9] 원문: "피고인이 경찰공무원인 공소외 1의 음주측정요구에 응하지 아니한 사실을 인정하고" -/
  f4 : w.response = some .refused

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "피고인은 혈중알코올농도 0.05% 이상의 술에 취한 상태에 있었다고 인정할 만한 상당한 이유가 있다고 판단하여" -/
  a1 : Suspicion w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : RefusalSubject w := by
  refine Or.inr ⟨?_, ha.a1⟩
  simp [SuspicionEra, byVersion, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    penalty := some .art107_2
    response := some .refused
    suspicion := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, Suspicion, SensorOnly, OpenPlace, ClosedPremises, UnableToBlow, LungShort]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2004Do4789
