import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 1996-10-11 선고 96도1698 (강도상해(인정된 죄명 : 준강도)·특수공무집행방해·사기·특수절도·특정범죄가중처벌등에관한법률위반(절도))

원문: precedent-kr `형사/대법원/대법원_1996-10-11_96도1698.md` (sha256 `c135ca39fcdfcbcd…`).
문장 대장: `docs/jeop326/ledger/96도1698.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C96Do1698

namespace I1

/-!
## 쟁점 96도1698-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s36] 원문: "원심이 이에 나아가지 아니하고 곧바로 추가기소가 이중기소라고 하여 공소기각판결을 선고한 것은 심리를 다하지 아니하여"

**미증명** (court_undetermined): 추가기소의 취지가 공소장변경인지 이중기소인지 석명으로 밝히지 않은 심리미진을 이유로 파기환송했다. 어느 쪽인지 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "1995. 12. 7. 제1심 제3회 공판절차에서 212호 사건에 277호 사건을 병합심리하기로 결정한" -/
  f1 : w.earlierPending = some true
  /-- [s14] 원문: "이를 특정범죄가중처벌등에관한법률위반(절도)죄로 기소하였는바(95고합277호 사건" -/
  f2 : w.sameIndictment = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s37] 원문: "원심이 유죄로 인정한 특정범죄가중처벌등에관한법률(절도)위반의 점은 포괄일죄의 관계에 있고" -/
  a1 : w.relation = some .habitual

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    earlierPending := some true
    sameIndictment := some false
    relation := some .habitual
    coherent := by simp [AfterCutoffOf, afterRef, cutoff, World.base] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C96Do1698
