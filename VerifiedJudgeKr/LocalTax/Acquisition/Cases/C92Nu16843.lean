import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1993-09-28 선고 92누16843 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-09-28_92누16843.md` (sha256 `80fe6a0cae83cce7…`).
문장 대장: `docs/acq7/ledger/92누16843.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C92Nu16843

namespace I1

/-!
## 쟁점 92누16843-1 — hold-out(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s35] 원문: "이와 같이 소유권 취득의 실질적 요건을 갖춘 원고가"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "대여시설 이용자가 선정한 중기를 제조자로부터 구입하여" -/
  f1 : w.subject = .property
  /-- [s14] 원문: "원고 명의로 제조자와 중기매매계약을 체결하고" -/
  f2 : w.cause = .sale
  /-- [s14] 원문: "원고 명의로 제조자와 중기매매계약을 체결하고" -/
  f3 : w.buyerParty
  /-- [s14] 원문: "그에게 매매대금을 지급하였음" -/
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

end VJK.LocalTax.Acquisition.Cases.C92Nu16843
