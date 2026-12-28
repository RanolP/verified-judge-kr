import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2004-09-16 선고 2001도3206 (사기)

원문: precedent-kr `형사/대법원/대법원_2004-09-16_2001도3206.md` (sha256 `e6208f5f3274a3ae…`).
문장 대장: `docs/jeop326/ledger/2001도3206.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2001Do3206

namespace I1

/-!
## 쟁점 2001도3206-1 — 보정용

법원의 결론: 다툰 면소 사유가 없다(확정판결의 효력이 미치지 않는다 등)
[s14] 원문: "원심판결 중 제1심판결의 면소부분에 대한 검사의 항소를 기각한 부분은 파기되어야 할 것인바"

**미증명** (no_facts): 다수의견은 확정된 사기와 이 사건 사기가 상습사기의 포괄일죄라는 관계를 가정했을 뿐이고(s10 "가사"), 관계를 말한 것은 파기된 원심(s6)이다. 관계를 모르면 규칙은 결론을 내지 않는다. 상습범의 포괄일죄라고 가정한 경우의 결론과 상습범 처단 요건이 없다는 점만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "전에 사기죄로 유죄판결" -/
  f1 : w.prior = some .judgment
  /-- [s6] 원문: "유죄판결(인천지방법원 부천지원 1998. 3. 6. 선고 97고단1587 판결)이 확정된 사건" -/
  f2 : w.priorFinal = some true
  /-- [s6] 원문: "전에 사기죄로 유죄판결" -/
  f3 : w.convictedAsHabitual = some false
  /-- [s6] 원문: "인천지방법원 부천지원 1998. 3. 6. 선고 97고단1587 판결" -/
  f4 : w.ref = some (.factRuling 19980306)
  /-- [s6] 원문: "사실심 선고 전에 저질러진 부분, 즉 피고인이 1996. 12. 30.부터 1998. 1. 17.까지 사이에" -/
  f5 : w.act = some (.dates 19961230 19980117)

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ HabitualOk w ∧ (w.relation = some .habitual → ¬ FinalBar w) := by
  have hh : ¬ HabitualOk w := by simp [HabitualOk, hf.f3]
  refine ⟨hh, fun h b => hh ?_⟩
  have hc := b.2
  simp only [Covered, hf.f1, h] at hc
  exact hc.1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prior := some .judgment
    priorFinal := some true
    convictedAsHabitual := some false
    ref := some (.factRuling 19980306)
    act := some (.dates 19961230 19980117)
    coherent := by simp [AfterCutoffOf, afterRef, cutoff, World.base] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2001Do3206
