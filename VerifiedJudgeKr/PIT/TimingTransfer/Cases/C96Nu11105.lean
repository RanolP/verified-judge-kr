import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 1996-12-10 선고 96누11105 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-12-10_96누11105.md` (sha256 `2f29e80d24b0ddd1…`).
문장 대장: `docs/pit39/ledger/96누11105.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C96Nu11105

namespace I1

/-!
## 쟁점 96누11105-1 — 이전 시험(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (other): 다툼은 회수불능 여부이고 "회수불능을 인정할 자료가 없다"를 전제로 받으면 결론을 받는 것이다. 귀속연도와 약정 지급일도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "소외 2에게 대여한 것" -/
  f1 : w.item = Item.loanInterest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.loanInterest }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TimingTransfer.Cases.C96Nu11105
