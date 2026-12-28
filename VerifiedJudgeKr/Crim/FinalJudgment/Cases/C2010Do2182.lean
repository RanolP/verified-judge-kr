import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2010-05-27 선고 2010도2182 (특정경제범죄가중처벌등에관한법률위반(사기))

원문: precedent-kr `형사/대법원/대법원_2010-05-27_2010도2182.md` (sha256 `690a02fdb6cbd8c6…`).
문장 대장: `docs/jeop326/ledger/2010도2182.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2010Do2182

namespace I1

/-!
## 쟁점 2010도2182-1 — 검증용(사후 검증)

법원의 결론: 다툰 면소 사유가 없다(확정판결의 효력이 미치지 않는다 등)
[s15] 원문: "단순사기죄에 대한 위 확정판결의 기판력은 이 사건 특정경제범죄 가중처벌 등에 관한 법률 위반(사기)죄에 미치지 아니한다고 할 것이다"

**미증명** (no_facts): 이 법원이 두 범죄사실의 관계를 말한 구절이 없다. 원심은 상습범이 영업범의 성격을 함께 가진 경우라며 효력이 미친다고 했고 이 법원이 그 판단을 파기했으므로, 원심의 관계 판단을 전제로 받지 않았다. 규칙은 영업범의 포괄일죄이면 상습범 처단 요건을 두지 않아 상습범인지 영업범인지가 결론을 가른다. 상습범의 포괄일죄라면 미치지 않는다는 것만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "경합범으로 유죄의 확정판결을 받았음을 알 수 있는바" -/
  f1 : w.prior = some .judgment
  /-- [s15] 원문: "경합범으로 유죄의 확정판결을 받았음을 알 수 있는바" -/
  f2 : w.priorFinal = some true
  /-- [s15] 원문: "피고인은 선행사건에서 유사수신행위의 규제에 관한 법률 위반죄와 단순사기죄의 경합범으로 유죄의 확정판결을 받았음을 알 수 있는바" -/
  f3 : w.convictedAsHabitual = some false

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
    coherent := by simp [AfterCutoffOf, afterRef, cutoff, World.base] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2010Do2182
