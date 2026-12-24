import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2011-01-27 선고 2009두20816 (취득세등 부과 처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-01-27_2009두20816.md` (sha256 `942642f59ac37071…`).
문장 대장: `docs/acq7/ledger/2009두20816.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2009Du20816

namespace I1

/-!
## 쟁점 2009두20816-1 — 보정용

법원의 결론: 성립하지 않는다
[s21] 원문: "지방세법 제106조 제2항에 따라 취득세가 부과되지 아니한다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: donation_deemed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "이 사건 각 부동산에 대한 간주취득도" -/
  f1 : w.subject = .shares
  /-- [s20] 원문: "지방세법 제106조 제2항에 따라 취득세가 부과되지 아니한 사실" -/
  f2 : w.corpPropertyDonation

theorem holding (w : World) (hf : Findings w) : ¬ Liable w := by
  simp [Liable, PropertyLiable, BuildingLiable, RedevelopmentLiable, ShareLiable, ShareEvent, CategoryLiable, TrustorLiable, Majority, Increased, SourceOk, IncorporationExcluded, CountedProperty, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .shares
    corpPropertyDonation := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2009Du20816
