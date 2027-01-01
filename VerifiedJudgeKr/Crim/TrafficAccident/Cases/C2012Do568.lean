import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2013-09-26 선고 2012도568 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_2013-09-26_2012도568.md` (sha256 `d64c73e1ea115901…`).
문장 대장: `docs/traffic3/ledger/2012도568.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2012Do568

namespace I1

/-!
## 쟁점 2012도568-1 — 보정용

법원의 결론: 공소를 제기할 수 있다(특례가 적용되지 않는다)
[s9] 원문: "원심의 위와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: waiver_capacity, waiver_guardian
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피해자가 의식을 회복하지 못하고 있는 이상" -/
  f1 : w.victimUnconscious = true
  /-- [s8] 원문: "피해자의 아버지가 피고인에 대한 처벌을 희망하지 아니한다는 의사를 표시하였더라도" -/
  f2 : ∃ v, v ∈ w.waivers ∧ v.who = .guardianOfAdult
  /-- [s8] 원문: "피해자가 성년인 이상" -/
  f3 : w.victimAdult = true

theorem holding (w : World) (hf : Findings w) : ¬ Consented w := by
  intro ⟨v, _, _, _, hw⟩
  rcases hw with ⟨_, h⟩ | ⟨_, _, h⟩ <;> exact h ⟨hf.f1, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    waivers := [{ who := .guardianOfAdult, stage := .beforeFirstJudgment }]
    victimUnconscious := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2012Do568
