import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 1987-06-09 선고 85누880 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-06-09_85누880.md` (sha256 `385c0e3fc29061f1…`).
문장 대장: `docs/cit93/ledger/85누880.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C85Nu880

namespace I1

/-!
## 쟁점 85누880-1 — hold-out(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s13] 원문: "이 사건 과세처분을 위법하다고 판단한 조처는 정당하고"

이 판결이 스스로 세운 법리로 증명함: carrying_charge
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "캐링차지로 지급하였다" -/
  f1 : w.asserted = .assetDamages ∨ w.asserted = .businessBenefit
  /-- [s13] 원문: "국내에 사업장을 가지고 있지 아니한 외국법인인 미국회사들" -/
  f2 : w.hasKRPE = some false
  /-- [s13] 원문: "미국내에 있는 원면을 수입하면서" -/
  f3 : w.soldGoodsInKR = some false
  /-- [s13] 원문: "약정된 기일까지 수입신용장을 개설하지 못함으로 인하여 원면판매자인 위 미국회사들에게 그 판시 각 금액을 캐링차지로 지급하였다" -/
  f4 : w.carryingCharge = true

theorem holding (w : World) (hf : Findings w) : ¬ Taxable w := by
  apply not_taxable_of_source
  intro h
  have hc : CarryingChargeAbroad w := ⟨hf.f4, hf.f2, hf.f3⟩
  rcases hf.f1 with h1 | h1 <;> simp only [Source, h1] at h
  · exact h.2 hc
  · exact h.2 hc

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .assetDamages
    hasKRPE := some false
    soldGoodsInKR := some false
    carryingCharge := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C85Nu880
