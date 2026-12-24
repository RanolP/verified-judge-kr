import VerifiedJudgeKr.CIT.BadDebt.Rules

/-!
# 대법원 2010-09-09 선고 2008두2156 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-09-09_2008두2156.md` (sha256 `ab1786e585ccbced…`).
문장 대장: `docs/cit34/ledger/2008두2156.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.BadDebt.Cases.C2008Du2156

namespace I2

/-!
## 쟁점 2008두2156-2 — 보정용

법원의 결론: 과세처분이 위법하다
[s14] 원문: "소득처분에 관한 법리를 오해함으로써 필요한 심리를 다하지 못한 위법"

**미증명** (rule_gap): 다툼은 대손충당금 설정이 채권 포기(채무면제)인지였다. 채권 포기·채무면제이익의 규칙이 없다. 이전의 목표(대손처리를 하지 않았다는 사실을 그대로 되풀이)는 다툼 없이 성립하는 공허한 것이었다. 다른 사정에 의한 포기의 부존재는 판결이 인정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 가지급금 채권을 대손처리한 것이 아니라" -/
  f1 : w.writtenOff = false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    writtenOff := false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.BadDebt.Cases.C2008Du2156
