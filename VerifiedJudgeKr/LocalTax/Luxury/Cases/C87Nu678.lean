import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1988-02-09 선고 87누678 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-02-09_87누678.md` (sha256 `dc89b5c2e3e948c7…`).
문장 대장: `docs/lux13/ledger/87누678.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C87Nu678

namespace I1

/-!
## 쟁점 87누678-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s15] 원문: "소정의 고급주택을 취득한 경우에 해당하는지의 여부를 가려낼 수도 없다 할 것이다"

**미증명** (court_undetermined): 대법원은 취득하지 못한 지분면적을 대지면적에 넣을 특별한 사정(독립된 경제적 가치가 없어 건물의 대지로만 쓰일 수밖에 없거나 원고가 사용권을 가지는지)이 있는지를 원심이 심리하지 않았다는 이유로 파기환송했고, 고급주택 취득에 해당하는지는 가려낼 수 없다고 했다. 취득일과 건물의 과세시가표준액도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "소정의 고급주택을 취득한 경우에 해당하는지의 여부" -/
  f1 : w.ground = .house
  /-- [s14] 원문: "연건평 226.55평방미터의 주거용 건물이 건축되어 있고" -/
  f2 : w.dwelling = true
  /-- [s14] 원문: "연건평 226.55평방미터의 주거용 건물이 건축되어 있고" -/
  f3 : w.floorArea = some (.m2 2265500)
  /-- [s14] 원문: "원고가 취득한 대지의 지분을 면적으로 환산하면 654평방미터" -/
  f4 : Area.m2 6540000 ∈ w.landParts
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.decreeBefore = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .house
    dwelling := true
    floorArea := some (.m2 2265500)
    landParts := [.m2 6540000] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C87Nu678
