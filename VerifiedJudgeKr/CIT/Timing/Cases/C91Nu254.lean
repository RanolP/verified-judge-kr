import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 1992-01-21 선고 91누254 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-01-21_91누254.md` (sha256 `8ca0bd24ff714536…`).
문장 대장: `docs/cit40/ledger/91누254.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C91Nu254

namespace I1

/-!
## 쟁점 91누254-1 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (no_facts): 분양 대금의 청산일·등기일과 사업연도의 기간이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "시설관리료는 20년간의 시설관리용역에 대한 대가가 아니라" -/
  f1 : w.item = Item.asset

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.asset }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C91Nu254
