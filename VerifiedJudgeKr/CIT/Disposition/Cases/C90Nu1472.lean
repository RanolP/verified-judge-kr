import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1990-10-16 선고 90누1472 (행정처분무효확인)

원문: precedent-kr `세무/대법원/대법원_1990-10-16_90누1472.md` (sha256 `02ab605942f13b88…`).
문장 대장: `docs/cit67/ledger/90누1472.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C90Nu1472

namespace I1

/-!
## 쟁점 90누1472-1 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 적법하다고 보았다
[s8] 원문: "원고에게 상여금으로 지급된 것으로 소득처분한 것은 적법하다고 판단하고 있는바"

**미증명** (rule_gap): 원심은 원고를 "사실상 대표자"로 보았다. 구 시행령의 "대표자가 2인 이상이면 사실상의 대표자"(공동대표 기간)와 해임 뒤의 사실상 대표자 취급이 규칙에 없다. 매출누락 시점이 공동대표 기간(1985. 7. 10.~1986. 3. 21.)인지도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "공동대표이사로 취임한 후" -/
  f1 : w.performed = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    performed := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C90Nu1472
