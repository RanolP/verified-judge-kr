import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1988-04-25 선고 88누919 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-04-25_88누919.md` (sha256 `e9049c273430ada6…`).
문장 대장: `docs/acq7/ledger/88누919.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C88Nu919

namespace I1

/-!
## 쟁점 88누919-1 — hold-out(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s17] 원문: "법리를 오해한 위법이 없으므로"

이 판결이 스스로 세운 법리로 증명함: exempt_limited, form
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "그 판시 부동산에 관하여" -/
  f1 : w.subject = .property
  /-- [s13] 원문: "원고가 명의신탁에 의하여" -/
  f2 : w.cause = .nomineeReceipt
  /-- [s13] 원문: "소유권이전등기를 경료하였다" -/
  f3 : w.registeredOwn

theorem holding (w : World) (hf : Findings w) : Acquired w ∧ ¬ NonTaxed w := by
  simp [Liable, PropertyLiable, BuildingLiable, RedevelopmentLiable, ShareLiable, ShareEvent, CategoryLiable, TrustorLiable, Majority, Increased, SourceOk, IncorporationExcluded, CountedProperty, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .nomineeReceipt
    registeredOwn := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C88Nu919
