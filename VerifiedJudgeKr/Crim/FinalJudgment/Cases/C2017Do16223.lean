import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2017-12-13 선고 2017도16223 (특정경제범죄가중처벌등에관한법률위반(사기)·방문판매등에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_2017-12-13_2017도16223.md` (sha256 `d6e0b04f66b6f405…`).
문장 대장: `docs/jeop326/ledger/2017도16223.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2017Do16223

namespace I1

/-!
## 쟁점 2017도16223-1 — 검증용(사후 검증)

법원의 결론: 다툰 면소 사유가 없다(확정판결의 효력이 미치지 않는다 등)
[s13] 원문: "원심의 위와 같은 판단은 정당하다"

**미증명** (no_facts): 두 범죄사실의 관계(상습범의 포괄일죄인지 별개의 범죄인지)를 이 사건에 관해 말한 구절이 없다. 상습범의 포괄일죄라도 종전 사건이 상습범으로 처단된 것이 아니어서 미치지 않는다는 것만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "종전 확정판결의 기판력은" -/
  f1 : w.prior = some .judgment
  /-- [s12] 원문: "피고인에 대하여 판결이 확정된 종전 사건" -/
  f2 : w.priorFinal = some true
  /-- [s12] 원문: "판결이 확정된 종전 사건의 범죄는 상습사기죄가 아니라 기본 구성요건 범죄로서의 특정경제범죄 가중처벌 등에 관한 법률 위반(사기)죄, 사기죄에 불과하여" -/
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

end VJK.Crim.FinalJudgment.Cases.C2017Do16223
