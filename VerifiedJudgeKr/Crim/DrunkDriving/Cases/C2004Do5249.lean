import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2004-10-14 선고 2004도5249 (도로교통법위반(음주측정거부))

원문: precedent-kr `형사/대법원/대법원_2004-10-14_2004도5249.md` (sha256 `c25a97dabe55bb63…`).
문장 대장: `docs/dui44/ledger/2004도5249.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2004Do5249

namespace I1

/-!
## 쟁점 2004도5249-1 — 보정용

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s9] 원문: "원심이 피고인에 대한 판시 범죄사실을 유죄로 인정하였음은 정당하다고 수긍되고"

**미증명** (no_facts): Refusal w에는 Driver w(차종·조작·장소)와 RequestGround w가 필요한데, 판결문에 피고인이 어떤 차를 어디서 운전했는지 인정한 구절이 없다. 행위일·구법 표기가 없고 벌칙이 제107조의2여서 1995. 7. 1. 이후의 측정 사유(SuspicionGround)도 끌어낼 수 없고, 교통안전상 필요(safetyNeed)를 말하는 구절도 없다. 벌칙 조문의 주체(RefusalSubject)와 측정 불응(NotComplied)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none
  /-- [m4] 원문: "제107조의2 제2호" -/
  f3 : w.penalty = some .art107_2
  /-- [s9] 원문: "수회에 걸친 경찰의 요청에도 불구하고 음주측정기의 작동에 필요한 정도의 숨을 불어 넣지 아니하였고" -/
  f4 : w.request = some .breathalyzer ∧ w.response = some .insufficient
  /-- [s9] 원문: "수회에 걸친 경찰의 요청에도 불구하고 음주측정기의 작동에 필요한 정도의 숨을 불어 넣지 아니하였고" -/
  f5 : w.repeated = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "피고인이 술에 취한 상태에 있었다고 인정할 만한 상당한 이유가 있었음에도" -/
  a1 : Suspicion w
  /-- [s9] 원문: "당시 피고인이 심장질환으로 음주측정기가 작동하지 못할 정도로 약한 숨만 불어 넣을 수밖에 없었다거나 음주측정기에 이상이 있었다고 볼 아무런 자료도 없는 사실" -/
  a2 : ¬ UnableToBlow w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : RefusalSubject w ∧ NotComplied w := by
  refine ⟨Or.inr ⟨?_, ha.a1⟩, Or.inl ⟨hf.f4.1, Or.inr ⟨hf.f4.2, hf.f5, ha.a2⟩⟩⟩
  simp [SuspicionEra, byVersion, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    penalty := some .art107_2
    request := some .breathalyzer
    response := some .insufficient
    suspicion := True
    repeated := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base, Suspicion, SensorOnly, OpenPlace, ClosedPremises, UnableToBlow, LungShort]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2004Do5249
