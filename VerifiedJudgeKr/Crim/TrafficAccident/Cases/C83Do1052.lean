import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 1983-09-13 선고 83도1052 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_1983-09-13_83도1052.md` (sha256 `04941f08dc3f553e…`).
문장 대장: `docs/traffic3/ledger/83도1052.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C83Do1052

namespace I1

/-!
## 쟁점 83도1052-1 — hold-out(사후 검증)

법원의 결론: 공소를 제기할 수 있다(특례가 적용되지 않는다)
[s11] 원문: "교통사고처리특례법 제3조 제2항의 규정에 위반한 위법 판결이라고 할 수 없으므로"

이 판결이 스스로 세운 법리로 증명함: waiver_proxy
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "그 오빠인 이용훈이 제1심 법정에서 피고인의 처벌을 불원하는 의사표시를 하였다는 사실만으로는" -/
  f1 : ∃ d : Declarant, d ≠ .victim ∧ w.waivers = [{ who := d, stage := .beforeFirstJudgment }]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "기록상 피해자 이진희의 대리행위라고 인정할 수 없는 이 건에 있어서" -/
  a1 : ∀ v, v ∈ w.waivers → ¬ (v.who = .proxy ∧ w.authorized v)

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Consented w := by
  intro ⟨v, hv, hs, he, hw⟩
  obtain ⟨d, hd, hl⟩ := hf.f1
  cases hw with
  | inl h =>
    rw [hl] at hv
    simp at hv
    subst hv
    exact hd h
  | inr h => exact ha.a1 v hv h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    waivers := [{ who := .other, stage := .beforeFirstJudgment }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨⟨.other, by decide, rfl⟩⟩, ⟨?_⟩⟩
  intro v _ h
  exact h.2

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C83Do1052
