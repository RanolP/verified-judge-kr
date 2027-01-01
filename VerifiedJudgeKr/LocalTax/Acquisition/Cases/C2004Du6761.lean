import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2006-06-30 선고 2004두6761 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-06-30_2004두6761.md` (sha256 `26d4442cc5878c8c…`).
문장 대장: `docs/acq7/ledger/2004두6761.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2004Du6761

namespace I1

/-!
## 쟁점 2004두6761-1 — 보정용

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s11] 원문: "같은 취지의 원심 판단은 정당한 것으로 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 토지대금을 지급한 후" -/
  f1 : w.subject = .property
  /-- [s10] 원문: "이 사건 토지대금을 지급한" -/
  f2 : w.cause = .sale
  /-- [s10] 원문: "1주택조합원들의 소외 ◇◇◇ 주식회사(이하 ‘소외 회사’라 한다)에 대한 대여금 채무를 승계하는 방법으로 이 사건 토지대금을 지급한" -/
  f3 : w.buyerParty
  /-- [s10] 원문: "이 사건 토지대금을 지급한 후" -/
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

end VJK.LocalTax.Acquisition.Cases.C2004Du6761
