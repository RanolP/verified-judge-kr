import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 1989-08-08 선고 88누3680 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-08-08_88누3680.md` (sha256 `2a9a1ee3719d8a1c…`).
문장 대장: `docs/cit40/ledger/88누3680.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C88Nu3680

namespace I1

/-!
## 쟁점 88누3680-1 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다

**미증명** (no_facts): 계약금을 받은 날과 문제된 사업연도의 기간이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "수수료의 지급시기는 계약보증금을 수령할 때에 50%" -/
  f1 : w.item = Item.cost

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.cost }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 88누3680-2 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다

**미증명** (no_facts): 신문공고일과 문제된 사업연도의 기간이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "신문공고료는 원고와 그 신문사와의 약정에 따라 신문공고시에 지급의무가 확정" -/
  f1 : w.item = Item.cost

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.cost }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Timing.Cases.C88Nu3680
