import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 1993-02-26 선고 92누12247 (재직기간합산승인처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1993-02-26_92누12247.md` (sha256 `c6f675f700b3ce47…`).
문장 대장: `docs/opens65/ledger/92누12247.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C92Nu12247

namespace I1

/-!
## 쟁점 92누12247-1 — 보정용

법원의 결론: 합산반납금(이자)을 낼 의무가 없다
[s11] 원문: "공무원연금법 제23조 제2항과 제24조가 적용된다고 본 원심판결은 헌법재판소의 위헌결정의 효력에 관한 법리를 오해한 위법이 있다"

**미증명** (other): 순환: 위헌결정 뒤에 제소한 일반사건이라 규칙은 소급효가 제한되지 않는다는 판단(¬ stabilityPrevails)을 요구한다. 그러나 이 판결은 일반사건에도 미친다고만 했고, 미치는지가 바로 다툰 점이어서 그 평가를 전제로 받을 수 없다. 제한이 없다는 조건 아래의 결론만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "1980.11.16. 국가보위입법회의법 부칙 제4항 후단에 의하여 면직처분되고 퇴직급여를 수령하였으나 1989.6.1. 재임용되었으며, 헌법재판소는 1989.12.28. 위 법률의 규정이 헌법에 위반된다고 결정하였고" -/
  f1 : w.dismissedUnderVoidLaw = some true
  /-- [s9] 원문: "그 이후에 제소된 이 사건" -/
  f2 : w.suitStage = some .later
  /-- [s8] 원문: "재직기간합산신청을 하자, 피고는 이를 인정하면서" -/
  f3 : w.merged = some true
  /-- [s7] 원문: "퇴직급여를 수령하였으나" -/
  f4 : w.priorBenefit = some .paid

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dismissedUnderVoidLaw := some true
    suitStage := some .later
    merged := some true
    priorBenefit := some .paid }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C92Nu12247
