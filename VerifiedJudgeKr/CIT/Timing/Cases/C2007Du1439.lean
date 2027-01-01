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

이 판결이 스스로 세운 법리로 증명함: advanceNotCost
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "의류매입을 위하여 선급금을 지급하였다고 하더라도" -/
  f1 : w.saleCost = some .goodsAdvance
  /-- [s18] 원문: "선급금 244,000,000원에 상당하는 의류를 공급받지 못한 이상" -/
  f2 : w.notSupplied = true

theorem holding (w : World) (hf : Findings w) : Outside w := by
  exact Or.inr (.notSupplied hf.f1 hf.f2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    saleCost := some .goodsAdvance
    notSupplied := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Timing.Cases.C2007Du1439
