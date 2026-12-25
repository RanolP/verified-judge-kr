import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 2011-06-24 선고 2008두20871 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-06-24_2008두20871.md` (sha256 `fe0fbb080b0e790d…`).
문장 대장: `docs/pit39/ledger/2008두20871.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C2008Du20871

namespace I1

/-!
## 쟁점 2008두20871-1 — 이전 시험(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (rule_gap): 가집행선고부 판결로 배당받은 이자를 받은 때 수입한 것으로 보는 규칙이 없다. 시행령 제45조 제9의2호 단서는 약정 지급일이 없거나 그 전에 받은 경우인데, 판결문에 약정 지급일이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "강제집행절차에서 이 사건 대여원리금 중 461,345,781원" -/
  f1 : w.item = Item.loanInterest
  /-- [s12] 원문: "2004. 11. 19. 소외 2의 부동산에 대한 강제집행절차" -/
  f2 : w.received = some 20041119
  /-- [s12] 원문: "쟁점배당금을 받은 날이 속하는 2004년도" -/
  f3 : w.year = some 2004

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.loanInterest
    received := some 20041119
    year := some 2004 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TimingTransfer.Cases.C2008Du20871
