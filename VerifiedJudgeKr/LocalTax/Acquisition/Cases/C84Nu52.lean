import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1984-11-27 선고 84누52 (지방세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-11-27_84누52.md` (sha256 `dc3cb9b3f4f9c83c…`).
문장 대장: `docs/acq7/ledger/84누52.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C84Nu52

namespace I1

/-!
## 쟁점 84누52-1 — hold-out(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s13] 원문: "원고가 명의신탁에 의하여 이 사건 부동산을 취득한 이상"

이 판결이 스스로 세운 법리로 증명함: exempt_limited, form
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 부동산을 편의상 원고명의로" -/
  f1 : w.subject = .property
  /-- [s8] 원문: "이 사건 부동산은 원고에게 명의신탁하여 매수 취득하였는데" -/
  f2 : w.cause = .nomineeReceipt
  /-- [s8] 원문: "같은 해 9.1 원고 명의를 거쳐" -/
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

end VJK.LocalTax.Acquisition.Cases.C84Nu52
