import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1987-07-07 선고 87누22 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-07-07_87누22.md` (sha256 `6eaddfc5b7f95842…`).
문장 대장: `docs/acq7/ledger/87누22.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C87Nu22

namespace I1

/-!
## 쟁점 87누22-1 — hold-out(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s13] 원문: "법리를 오해한 위법이 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이 사건 토지 7필지" -/
  f1 : w.subject = .property
  /-- [s7] 원문: "원고가 단독명의로 위 교육위원회와 매매계약을 체결한" -/
  f2 : w.cause = .sale
  /-- [s7] 원문: "원고가 단독명의로 위 교육위원회와 매매계약을 체결한" -/
  f3 : w.buyerParty
  /-- [s7] 원문: "원고명의로 매매대금을 지급한 후" -/
  f4 : w.paidInFull

theorem holding (w : World) (hf : Findings w) : Acquired w ∧ ¬ NonTaxed w := by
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

end VJK.LocalTax.Acquisition.Cases.C87Nu22
