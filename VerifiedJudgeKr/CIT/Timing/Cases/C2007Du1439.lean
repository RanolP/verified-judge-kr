import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2009-08-20 선고 2007두1439 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-08-20_2007두1439.md` (sha256 `c4537dd279e794f0…`).
문장 대장: `docs/cit40/ledger/2007두1439.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2007Du1439

namespace I2

/-!
## 쟁점 2007두1439-2 — 보정용

법원의 결론: 처분(귀속 판단)이 적법하다
[s18] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (rule_gap): 상품을 공급받지 못해 손금이 생기지 않는다는 판단이다. '인도 없음'에서 결론을 내는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "원고가 2002 사업연도에 소외 1 주식회사에게 의류매입을 위하여 선급금을 지급하였다" -/
  f1 : w.item = .cost

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .cost }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Timing.Cases.C2007Du1439
