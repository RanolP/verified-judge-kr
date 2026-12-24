import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2025-09-25 선고 2025두33790 (취득세등부과처분취소[유언대용신탁의 수익권으로 부동산 처분대금에 관한 분배권을 취득한 것이 지방세법상 부동산 취득에 해당하는지 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2025-09-25_2025두33790.md` (sha256 `bc6a1dfba3a14117…`).
문장 대장: `docs/acq7/ledger/2025두33790.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2025Du33790

namespace I1

/-!
## 쟁점 2025두33790-1 — 검증용(사후 검증)

법원의 결론: 성립하지 않는다
[s21] 원문: "법리를 오해하여 판결에 영향을 미친 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: beneficiary
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "이 사건 아파트의 처분대금에 관한 수익권" -/
  f1 : w.subject = .property
  /-- [s20] 원문: "이 사건 신탁계약에 따라 사후1수익권자로서" -/
  f2 : w.cause = .beneficiary
  /-- [s20] 원문: "이들은 이 사건 아파트에 관하여 소유권은 물론 소유권이전등기청구권도 취득하지 않았고" -/
  f3 : ¬ w.registeredOwn
  /-- [s20] 원문: "이 사건 아파트의 처분대금에 관한 수익권을 취득" -/
  f4 : ¬ w.canClaimConveyance

theorem holding (w : World) (hf : Findings w) : ¬ Liable w := by
  simp [Liable, PropertyLiable, BuildingLiable, RedevelopmentLiable, ShareLiable, ShareEvent, CategoryLiable, TrustorLiable, Majority, Increased, SourceOk, IncorporationExcluded, CountedProperty, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, hf.f1, hf.f2, hf.f3, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .beneficiary }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2025Du33790
