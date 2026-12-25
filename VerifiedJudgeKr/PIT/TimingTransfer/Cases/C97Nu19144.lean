import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 1998-06-09 선고 97누19144 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-06-09_97누19144.md` (sha256 `71edb1833711f461…`).
문장 대장: `docs/pit39/ledger/97누19144.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C97Nu19144

namespace I1

/-!
## 쟁점 97누19144-1 — 이전 시험(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (no_facts): 각 수수료의 선적일이 판결문에 날짜로 없고, 선적일을 완료일로 보는 판단은 결론 그 자체다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "물품매도확약서의 발행 용역을 제공" -/
  f1 : w.item = Item.service

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.service }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TimingTransfer.Cases.C97Nu19144
