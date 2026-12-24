import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2017-05-17 선고 2014두14976 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-05-17_2014두14976.md` (sha256 `a252947ac0a79368…`).
문장 대장: `docs/gift38/ledger/2014두14976.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2014Du14976

namespace I1

/-!
## 쟁점 2014두14976-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s28] 원문: "원심의 위 판단은 정당"

이 판결이 스스로 세운 법리로 증명함: discount_over_limit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "제1차 유상증자가" -/
  f1 : w.basis = some .capIncrease
  /-- [s27] 원문: "실권주가 발생하자" -/
  f2 : w.forfeitedToThird = true
  /-- [s27] 원문: "30%의 할인율을 적용한 발행가액" -/
  f3 : w.discountPct = some 30
  /-- [s27] 원문: "할인율을 10%로 제한" -/
  f4 : w.discountLimitPct = some 10

theorem holding (w : World) (hf : Findings w) : NotExemptOffering w := by
  exact ⟨hf.f1, hf.f2, 30, 10, hf.f3, hf.f4, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .capIncrease
    forfeitedToThird := true
    discountPct := some 30
    discountLimitPct := some 10 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014두14976-2 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s38] 원문: "원심의 위 판단은 앞에서 본 법리에 비추어 정당"

**미증명** (rule_gap): 납입일 기준 계산이 미실현이익 과세인지의 법률 쟁점이다. 규칙에는 미실현이익 금지 요건이 없고, 납입일 기준 사실을 되풀이하는 목표는 두지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s37] 원문: "주식대금 납입일을 기준으로 이 사건 제2차 유상증자로 인한 증여이익을 계산하여 증여세를 부과" -/
  f1 : w.valBase = some .paymentDate

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    valBase := some .paymentDate }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.CapitalDeal.Cases.C2014Du14976
