import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 2007-10-26 선고 2006두16137 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-10-26_2006두16137.md` (sha256 `390f524d4ddc6d12…`).
문장 대장: `docs/pit39/ledger/2006두16137.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C2006Du16137

namespace I2

/-!
## 쟁점 2006두16137-2 — 이전 시험(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다

**미증명** (no_facts): 어음의 만기일과 처분의 과세기간이 판결문에 날짜로 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "원고로부터 현금으로 할인받는" -/
  f1 : w.item = Item.discount

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.discount }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.TimingTransfer.Cases.C2006Du16137
