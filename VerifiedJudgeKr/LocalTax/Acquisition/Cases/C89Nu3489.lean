import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1990-03-09 선고 89누3489 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-03-09_89누3489.md` (sha256 `20eaa528585b5e0d…`).
문장 대장: `docs/acq7/ledger/89누3489.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C89Nu3489

namespace I1

/-!
## 쟁점 89누3489-1 — hold-out(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s9] 원문: "원심의 위와 같은 판단은"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 토지에 대한 지분" -/
  f1 : w.subject = .property
  /-- [s8] 원문: "명의신탁에 의한 부동산의 취득도 이에 해당한다고 전제하고, 원고가 소외 1 명의의 이 사건 토지에 대한 지분과 소외 2 명의의 이 사건 건물에 관하여 신탁해지를 원인으로" -/
  f2 : w.cause = .nomineeRecovery
  /-- [s8] 원문: "원고 앞으로 소유권이전등기를 마쳤다면" -/
  f3 : w.registeredOwn

theorem holding (w : World) (hf : Findings w) : Acquired w ∧ ¬ NonTaxed w := by
  simp [Liable, PropertyLiable, BuildingLiable, RedevelopmentLiable, ShareLiable, ShareEvent, CategoryLiable, TrustorLiable, Majority, Increased, SourceOk, IncorporationExcluded, CountedProperty, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .nomineeRecovery
    registeredOwn := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C89Nu3489
