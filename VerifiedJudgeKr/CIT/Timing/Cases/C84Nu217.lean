import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 1985-06-11 선고 84누217 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-06-11_84누217.md` (sha256 `e0031ed093d52a86…`).
문장 대장: `docs/cit40/ledger/84누217.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C84Nu217

namespace I2

/-!
## 쟁점 84누217-2 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (no_facts): 1980 사업연도 기간은 원심 83구468 a8(1980. 1. 1.~12. 31.)에 있다. 정상적인 방법(매월)으로 이자를 받아야 할 날짜는 대법원·원심 어디에도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "조합원에게 이자를 원금변제시에 함께 변제" -/
  f1 : w.item = Item.interest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.interest }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Timing.Cases.C84Nu217
