import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2005-10-13 선고 2004두6136 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-10-13_2004두6136.md` (sha256 `527600d1a887aaab…`).
문장 대장: `docs/acq7/ledger/2004두6136.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2004Du6136

namespace I1

/-!
## 쟁점 2004두6136-1 — 보정용

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s10] 원문: "정당한 것으로 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 토지를 매입한" -/
  f1 : w.subject = .property
  /-- [s9] 원문: "이 사건 매매계약의" -/
  f2 : w.cause = .sale
  /-- [s9] 원문: "원고와 소외 회사 모두 이 사건 토지의 공동매수인으로 되어 있고" -/
  f3 : w.buyerParty
  /-- [s9] 원문: "토지 매매잔금이 모두 지급된" -/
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

end VJK.LocalTax.Acquisition.Cases.C2004Du6136
