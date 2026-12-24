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

이 판결이 스스로 세운 법리로 증명함: sham_judgment
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "원고 승소판결이 선고되어 확정" -/
  f1 : w.nonexistenceJudgment = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s45] 원문: "소외 2가 원고들 또는 소외 회사와 담합하여 제기한 것" -/
  a1 : w.collusiveSuit

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ JudgmentDefeatsTax w := by
  intro h
  exact h.2 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    nonexistenceJudgment := true
    collusiveSuit := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2006Du10672
