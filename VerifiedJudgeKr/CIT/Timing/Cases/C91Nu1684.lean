import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 1992-01-21 선고 91누1684 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-01-21_91누1684.md` (sha256 `dc57e33547912bc4…`).
문장 대장: `docs/cit40/ledger/91누1684.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C91Nu1684

namespace I2

/-!
## 쟁점 91누1684-2 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (no_facts): 다툼이 된 사업연도의 기간과 어느 채권이 어느 연도에 산입되었는지가 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "선박 4척을 해체하는 용역을 제공" -/
  f1 : w.item = Item.service

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.service }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 91누1684-3 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (rule_gap): 대손처리를 하지 않은 채권은 손금에 산입할 수 없다는 방향의 규칙이 없다(Ref는 처리한 날이 있어야 한다). 사업연도 기간도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "채권 자체는 그대로 존재하고" -/
  f1 : w.item = Item.lossClaim

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.lossClaim }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT.Timing.Cases.C91Nu1684
