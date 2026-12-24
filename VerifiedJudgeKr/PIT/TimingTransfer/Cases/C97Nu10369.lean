import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 1998-07-24 선고 97누10369 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-07-24_97누10369.md` (sha256 `2b5c2dcebacbf967…`).
문장 대장: `docs/pit39/ledger/97누10369.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C97Nu10369

namespace I1

/-!
## 쟁점 97누10369-1 — 이전 시험(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다

**미증명** (rule_gap): 다툼은 일부 회수금을 원금에 먼저 충당하는지(금액 계산)인데 그 규칙이 없다. 나머지 채권의 회수불능 판단은 uncollectible 그 자체라 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "금 950,000,000원을 대여" -/
  f1 : w.item = Item.loanInterest
  /-- [s9] 원문: "1993. 12. 16. 그 담보 부동산에 대한 경매절차에서 배당받아야 할" -/
  f2 : w.received = some 19931216

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.loanInterest
    received := some 19931216 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TimingTransfer.Cases.C97Nu10369
