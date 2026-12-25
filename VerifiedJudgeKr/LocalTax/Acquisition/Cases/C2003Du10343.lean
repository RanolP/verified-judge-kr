import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2005-01-13 선고 2003두10343 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-01-13_2003두10343.md` (sha256 `309e951b40c3be15…`).
문장 대장: `docs/acq7/ledger/2003두10343.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2003Du10343

namespace I2

/-!
## 쟁점 2003두10343-2 — 보정용

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s20] 원문: "정당한 것으로 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "이 사건 쟁점부동산에 대한 취득세 납세의무자" -/
  f1 : w.subject = .property
  /-- [s20] 원문: "이 사건 건물을 매수할 당시" -/
  f2 : w.cause = .sale
  /-- [s20] 원문: "원고 등 공동매수인들" -/
  f3 : w.buyerParty
  /-- [s20] 원문: "원고가 그 구분소유 부분에 해당하는 매매대금을 모두 지급하고" -/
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

end I2

end VJK.LocalTax.Acquisition.Cases.C2003Du10343
