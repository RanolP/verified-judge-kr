import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 1986-12-23 선고 85도1142 (폭력행위등처벌에관한법률위반·업무방해)

원문: precedent-kr `형사/대법원/대법원_1986-12-23_85도1142.md` (sha256 `cc5d3eeb0c18a32f…`).
문장 대장: `docs/jeop326/ledger/85도1142.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C85Do1142

namespace I1

/-!
## 쟁점 85도1142-1 — 검증용(사후 검증)

법원의 결론: 다툰 면소 사유(제326조 제1호·제2호·제4호)가 있다(면소)
[s22] 원문: "위 확정된 각 즉결심판의 기판력은 이 사건 각 범죄사실에 관하여도 미친다고 할 것이고"

**미증명** (rule_conflict): 법원의 포괄일죄 판단(s16·s21: 폭력의 습벽에서 이루어진 포괄1죄)을 받더라도, 확정된 재판이 경범죄처벌법위반 즉결심판이라 상습범으로 처단된 것이 아니므로 2001도3206 전원합의체(2004. 9. 16.)의 법리를 담은 규칙은 효력이 미치지 않는다고 하여 이 판결과 반대로 간다. 또 포괄1죄인지는 상고이유로 다툰 점이라 전제로 받으면 순환이므로 관계는 받지 않았다. 증명한 것은 확정된 즉결심판이 있다는 점과 그것이 상습범 처단이 아니라는 점까지다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "각 경범죄처벌법위반 사건으로 즉결심판을 받고" -/
  f1 : w.prior = some .quickTrial
  /-- [s13] 원문: "즉결심판을 받고 확정된 범죄사실" -/
  f2 : w.priorFinal = some true
  /-- [s13] 원문: "같은해 8.23. 84조5521호 각 경범죄처벌법위반 사건으로 즉결심판을 받고" -/
  f3 : w.ref = some (.quickRuling 19840823)
  /-- [s13] 원문: "각 경범죄처벌법위반 사건으로 즉결심판을 받고" -/
  f4 : w.convictedAsHabitual = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : HasFinalForce w ∧ ¬ HabitualOk w := by
  exact ⟨by simp [HasFinalForce, hf.f1, hf.f2], by simp [HabitualOk, hf.f4]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prior := some .quickTrial
    priorFinal := some true
    ref := some (.quickRuling 19840823)
    convictedAsHabitual := some false
    coherent := by simp [AfterCutoffOf, afterRef, cutoff, World.base] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C85Do1142
