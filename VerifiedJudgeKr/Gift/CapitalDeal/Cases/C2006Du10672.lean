import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2006-12-07 선고 2006두10672 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-12-07_2006두10672.md` (sha256 `c2dabc400fbdbb40…`).
문장 대장: `docs/gift38/ledger/2006두10672.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2006Du10672

namespace I1

/-!
## 쟁점 2006두10672-1 — 보정용

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s45] 원문: "담합하여 제기한 것으로 보기에 충분"

**미증명** (rule_gap): 확정판결이 담합 제소로 받은 것인지가 다툼의 핵심이고, ‘담합’을 판단 전제로 받으면 결론을 정의로 반복한다. 담합을 원자 사실에서 끌어내는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "원고 승소판결이 선고되어 확정" -/
  f1 : w.nonexistenceJudgment = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    nonexistenceJudgment := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2006Du10672
