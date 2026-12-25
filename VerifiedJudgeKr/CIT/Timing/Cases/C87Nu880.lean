import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 1989-03-28 선고 87누880 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-03-28_87누880.md` (sha256 `2ea08ef584a975ed…`).
문장 대장: `docs/cit40/ledger/87누880.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C87Nu880

namespace I4

/-!
## 쟁점 87누880-4 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다

**미증명** (no_facts): 계약보증금을 받아 지급의무가 생긴 날과 문제된 사업연도의 기간이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s37] 원문: "수수료 50퍼센트의 지급의무를 확정적으로 부담" -/
  f1 : w.item = Item.cost

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.cost }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.CIT.Timing.Cases.C87Nu880
