import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2018-06-15 선고 2016두57564 (임용제청거부처분취소등)

원문: precedent-kr `일반행정/대법원/대법원_2018-06-15_2016두57564.md` (sha256 `ad525844d236fa8a…`).
문장 대장: `docs/admproc21/ledger/2016두57564.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2016Du57564

namespace I1

/-!
## 쟁점 2016두57564-1 — hold-out(사후 검증)

법원의 결론: 이유 제시(제23조) 절차를 어기지 않았다
[s49] 원문: "행정절차법상 이유제시의무를 위반하였다고 볼 수는 없다"

**미증명** (rule_gap): 순환: 이유 제시가 충분한지가 다툼이고, w.knowable은 그 결론이라 받지 않는다. 대법원의 근거는 '총장으로 임용제청하는 행위 자체에 더 적합하다는 정성적 평가 결과가 포함되어 있어 그것으로 이유 제시 의무를 다한 것'이라는 법리인데, 규칙의 ReasonOk에는 이 갈래가 없다. 처분서에 무엇을 적었는지도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s45] 원문: "소외인을 ○○대학교의 총장으로 임용제청하였고" -/
  f1 : w.act = .other
  /-- [s45] 원문: "○○대학교의 총장으로 임용제청하였고" -/
  f2 : w.subject = .civilService
  /-- [s45] 원문: "2015. 10. 17." -/
  f3 : w.dispDate = 20151017

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .other
    subject := .civilService
    dispDate := 20151017 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2016Du57564
