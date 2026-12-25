import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1995-01-24 선고 94누10627 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-01-24_94누10627.md` (sha256 `9294743b30913e4e…`).
문장 대장: `docs/acq7/ledger/94누10627.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C94Nu10627

namespace I1

/-!
## 쟁점 94누10627-1 — hold-out(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s10] 원문: "이미 이 사건 토지에 대하여 취득세부과대상이 되는 “취득”을 한 것으로 보는데는 아무런 지장이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 토지에 대한 매매가계약을 체결하고" -/
  f1 : w.subject = .property
  /-- [s8] 원문: "원고 명의로 매매본계약을 체결하고" -/
  f2 : w.cause = .sale
  /-- [s8] 원문: "원고 명의로 매매본계약을 체결하고" -/
  f3 : w.buyerParty
  /-- [s8] 원문: "1989. 2. 25.에 잔금을 각 원고 명의로 지급하였고" -/
  f4 : w.paidInFull

theorem holding (w : World) (hf : Findings w) : Acquired w := by
  simp [Liable, PropertyLiable, BuildingLiable, RedevelopmentLiable, ShareLiable, ShareEvent, CategoryLiable, TrustorLiable, Majority, Increased, SourceOk, IncorporationExcluded, CountedProperty, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, hf.f1, hf.f2, hf.f3, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .sale
    buyerParty := True
    paidInFull := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C94Nu10627
