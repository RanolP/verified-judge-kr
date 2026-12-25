import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 2007-11-15 선고 2007두5172 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-11-15_2007두5172.md` (sha256 `fafe35cb4de452ec…`).
문장 대장: `docs/pit39/ledger/2007두5172.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C2007Du5172

namespace I2

/-!
## 쟁점 2007두5172-2 — 이전 시험(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (no_facts): 원고별 행사일과 다툼의 과세기간이 특정되어 있지 않다(1996년부터 2000년까지라고만 한다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "주식매수선택권을 행사함으로써" -/
  f1 : w.item = Item.stockOption

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.stockOption }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.TimingTransfer.Cases.C2007Du5172
