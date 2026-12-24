import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2011-01-27 선고 2008두12320 (법인세등 부과 처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-01-27_2008두12320.md` (sha256 `280ce3e49a79e9ab…`).
문장 대장: `docs/cit40/ledger/2008두12320.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2008Du12320

namespace I2

/-!
## 쟁점 2008두12320-2 — 보정용

법원의 결론: 처분(귀속 판단)이 적법하다
[s27] 원문: "원심의 판단은 정당한 것으로 수긍할 수 있다"

**미증명** (rule_gap): 수익에 대응하는 비용은 수익이 귀속하는 사업연도의 손금이라는 수익비용대응 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "상품의 인도가 이루어지지 아니하여 매출이 실현되지 않은 상태에서" -/
  f1 : w.item = .cost
  /-- [s26] 원문: "손금불산입하여 한 피고의 이 사건 각 법인세 부과처분" -/
  f2 : w.disp = false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .cost
    disp := false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Timing.Cases.C2008Du12320
