import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2007-06-29 선고 2004다48836 (임금)

원문: precedent-kr `민사/대법원/대법원_2007-06-29_2004다48836.md` (sha256 `3403e879e100cd6c…`).
문장 대장: `docs/minwage6/ledger/2004다48836.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2004Da48836

namespace I1

/-!
## 쟁점 2004다48836-1 — 보정용

법원의 결론: 그 밖의 결론(규칙에 목표가 없다)
[s20] 원문: "원고들에 대해서는 위 규정에 의해 정해진 최저임금액을 그대로 적용할 수는 없는 것이고"

**미증명** (rule_gap): 도급제 등으로 근로시간 파악이 어려운 경우의 최저임금액 특례(제5조 제3항, 시행령 제4조)를 담은 규칙이 없다. 규칙의 RateIs는 고시된 시간급만 쓴다. 이 판결은 고시 금액을 그대로 쓸 수 없고 법원이 제반 사정을 참작해 월 최저임금액을 정해야 한다고 했으며, 얼마인지는 심리하라고 환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "피고가 운영하는 철도역 구내매점에서" -/
  f1 : w.taxi = some false
  /-- [s16] 원문: "기본급 없이 상품판매액수에 소정의 성과급율을 곱하여 산출한 성과급을 지급받는" -/
  f2 : w.item = some ⟨.output, none, none⟩
  /-- [s26] 원문: "최저임금법(2005. 5. 31. 법률 7563호로 개정되기 전의 것)" -/
  f3 : w.statedEra = some .old

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some false
    item := some ⟨.output, none, none⟩
    statedEra := some .old }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2004다48836-2 — 보정용

법원의 결론: 그 밖의 결론(규칙에 목표가 없다)
[s48] 원문: "최저임금 미달 여부는 매월 지급된 임금을 기준으로 판단하여야 한다고 한 것은 옳고"

**미증명** (rule_gap): 미달 여부를 임금산정 기준기간(월급제이면 1개월, 상한 1개월)의 평균으로 견준다는 법리가 규칙에 따로 없다. 규칙의 Counted는 단위기간의 금액을 그 기간의 시간으로 나누어 이 법리와 어긋나지 않지만, 어느 기간을 써야 하는지를 결론으로 내지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "피고가 운영하는 철도역 구내매점에서" -/
  f1 : w.taxi = some false
  /-- [s26] 원문: "최저임금법(2005. 5. 31. 법률 7563호로 개정되기 전의 것)" -/
  f2 : w.statedEra = some .old

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some false
    statedEra := some .old }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.MinimumWage.Cases.C2004Da48836
