import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2008-06-12 선고 2007두4506 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-06-12_2007두4506.md` (sha256 `ffcf9d8cb55664f5…`).
문장 대장: `docs/pit20/ledger/2007두4506.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C2007Du4506

namespace I1

/-!
## 쟁점 2007두4506-1 — 보정용

법원의 결론: 과세(원천징수)의 소득 구분이 위법하다
[s12] 원문: "원심의 이와 같은 판단은 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 고용관계가 있는 사람이 받은 전속계약금이 근로의 대가가 아니라고 하려면 "근로와 무관하게"(대가관계 부정, 곧 결론) 외의 근거 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 고용계약과는 별개로" -/
  f1 : w.laborProvided = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    laborProvided := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.IncomeClass.Cases.C2007Du4506
