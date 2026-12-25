import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1999-11-12 선고 98두17067 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-11-12_98두17067.md` (sha256 `901d158ee0655603…`).
문장 대장: `docs/acq7/ledger/98두17067.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C98Du17067

namespace I1

/-!
## 쟁점 98두17067-1 — hold-out(사후 검증)

법원의 결론: 성립하지 않는다
[s10] 원문: "이 사건 부동산에 관한 원고의 취득세 납세의무가 성립되었다고 할 수 없으므로"

이 판결이 스스로 세운 법리로 증명함: registration_needed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 부동산을 매수하는 것처럼" -/
  f1 : w.subject = .property
  /-- [s9] 원문: "소외인에 대한 대여금 채권의 변제에 갈음하여" -/
  f2 : w.cause = .paymentInKind
  /-- [s9] 원문: "그에 관한 소유권이전등기를 경료하기 이전에" -/
  f3 : ¬ w.registeredOwn

theorem holding (w : World) (hf : Findings w) : ¬ Liable w := by
  simp [Liable, PropertyLiable, BuildingLiable, RedevelopmentLiable, ShareLiable, ShareEvent, CategoryLiable, TrustorLiable, Majority, Increased, SourceOk, IncorporationExcluded, CountedProperty, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .paymentInKind }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C98Du17067
