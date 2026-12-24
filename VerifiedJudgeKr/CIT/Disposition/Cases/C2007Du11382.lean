import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 2010-04-29 선고 2007두11382 (법인세부과처분취소등)

원문: precedent-kr `세무/대법원/대법원_2010-04-29_2007두11382.md` (sha256 `e1d833e3420f7d8d…`).
문장 대장: `docs/cit67/ledger/2007두11382.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C2007Du11382

namespace I1

/-!
## 쟁점 2007두11382-1 — 보정용

법원의 결론: 처분(과세)을 적법하다고 보았다
[s12] 원문: "시행령 제106조 제1항 제1호 단서가 모법의 위임범위를 벗어난 무효의 규정이 아니라는 전제하에 판단한 것은 정당하고"

**미증명** (rule_gap): 귀속불분명 단서가 법 제67조의 위임범위 안인지의 문제다. 규칙은 조문의 효력을 판단하지 않는다.
-/

end I1

namespace I2

/-!
## 쟁점 2007두11382-2 — 보정용

법원의 결론: 처분(과세)을 적법하다고 보았다
[s15] 원문: "이러한 원심의 인정과 판단도 관련 법리와 기록에 비추어 정당하고"

**미증명** (no_facts): 빠진 사실: 소외 3의 주식 지분율(특수관계자 합산)과 임원 지위·등기 여부. 규칙은 등기 대표자 또는 지분 30% 이상 임원의 사실상 지배만 대표자로 본다(2010두11108). 판결은 '실질적으로 소외 3이 운영한 자'라고만 하고 사실상 대표자 법리를 일반 문장으로 적지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "실질적으로는 소외 3이 원고를 운영한 자" -/
  f1 : w.performed = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    performed := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Disposition.Cases.C2007Du11382
