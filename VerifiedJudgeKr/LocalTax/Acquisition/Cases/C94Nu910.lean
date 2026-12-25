import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1995-02-03 선고 94누910 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-02-03_94누910.md` (sha256 `3f07220697c7261d…`).
문장 대장: `docs/acq7/ledger/94누910.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C94Nu910

namespace I2

/-!
## 쟁점 94누910-2 — hold-out(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s16] 원문: "같은 취지의 원심판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 부동산을 이혼 위자료조로 취득한 것" -/
  f1 : w.subject = .property
  /-- [s14] 원문: "이 사건 부동산을 이혼 위자료조로 취득한 것" -/
  f2 : w.cause = .paymentInKind
  /-- [s14] 원문: "원고 명의의 소유권이전등기를 말소" -/
  f3 : w.registeredOwn

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "그 뒤 원고가 소외 2에게 이 사건 부동산을 반환하기로 약정하고 원인무효를 원인으로 한 소유권이전등기말소청구소송의 형식을 취하여" -/
  a1 : ¬ w.contractVoid

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Acquired w ∧ ¬ Undone w ∧ ¬ w.contractVoid := by
  refine ⟨?_, ?_, ha.a1⟩ <;>
    simp [Liable, PropertyLiable, BuildingLiable, RedevelopmentLiable, ShareLiable, ShareEvent, CategoryLiable, TrustorLiable, Majority, Increased, SourceOk, IncorporationExcluded, CountedProperty, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .paymentInKind
    registeredOwn := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Acquisition.Cases.C94Nu910
