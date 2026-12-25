import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 2008-04-24 선고 2006두187 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-04-24_2006두187.md` (sha256 `9e4ad3854b9afcbf…`).
문장 대장: `docs/pit39/ledger/2006두187.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C2006Du187

namespace I2

/-!
## 쟁점 2006두187-2 — 이전 시험(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (no_facts): 근로를 제공한 날(해당 사업연도)과 과세기간이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "소득금액 귀속자" -/
  f1 : w.item = Item.deemedBonus

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.deemedBonus }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.TimingTransfer.Cases.C2006Du187
