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

이 판결이 스스로 세운 법리로 증명함: nomination_reason
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s47] 원문: "○○대학교의 총장으로 소외인 후보자를 임용제청한 행위에는 원고를 임용제청에서 제외하는 행위가 포함되어 있다" -/
  f1 : w.act = .nominationExclusion
  /-- [s50] 원문: "피고가 원고에게 부적격사유가 있다고 밝히면서 원고를 임용제청에서 제외한 것은 아니므로" -/
  f2 : w.unfitStated = false
  /-- [s45] 원문: "○○대학교의 총장으로 임용제청하였고" -/
  f3 : w.subject = .civilService
  /-- [s45] 원문: "2015. 10. 17." -/
  f4 : w.dispDate = 20151017

theorem holding (w : World) (hf : Findings w) : ¬ ReasonUnlawfulX w := by
  exact fun u => u.2 ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .nominationExclusion
    unfitStated := false
    subject := .civilService
    dispDate := 20151017 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2016Du57564
