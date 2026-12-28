import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2005-10-28 선고 2005도3963 (사기(일부인정된죄명:사기미수)·사문서위조·위조사문서행사)

원문: precedent-kr `형사/대법원/대법원_2005-10-28_2005도3963.md` (sha256 `7cd5df3e70fcd7ba…`).
문장 대장: `docs/jeop326/ledger/2005도3963.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2005Do3963

namespace I1

/-!
## 쟁점 2005도3963-1 — 검증용(사후 검증)

법원의 결론: 다툰 면소 사유가 없다(확정판결의 효력이 미치지 않는다 등)
[s22] 원문: "위 각 확정된 전과에 대한 판결의 기판력이 이 사건 각 범행에 미친다고 볼 수 없다"

**미증명** (other): 순환: 법원은 습벽의 발현이라고 보기 어렵고(제1이유), 그렇더라도 상습범으로 처단된 것이 아니라(제2이유) 효력이 미치지 않는다고 했다. 제1이유는 상고이유가 다툰 두 범죄사실의 관계에 대한 평가라 받지 않았다. 제2이유(상습범의 포괄일죄라도 미치지 않는다)만 증명했다. 관계를 모르면 동일사실·영업범 등일 가능성이 남아 결론 전체는 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "위 각 확정된 전과에 대한 판결" -/
  f1 : w.prior = some .judgment
  /-- [s22] 원문: "피고인에게 원심 판시의 각 확정된 전과가 있기는 하나" -/
  f2 : w.priorFinal = some true
  /-- [s22] 원문: "위 각 확정된 전과에 의하여 피고인이 상습사기죄로 처단된 것이 아닌 이상" -/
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

end VJK.Crim.FinalJudgment.Cases.C2005Do3963
