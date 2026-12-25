import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2017-09-12 선고 2015두39026 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-09-12_2015두39026.md` (sha256 `e6e0ec4e7ab7c22b…`).
문장 대장: `docs/acq7/ledger/2015두39026.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2015Du39026

namespace I1

/-!
## 쟁점 2015두39026-1 — 검증용(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s12] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이 취득세 납세의무자 및 실질과세원칙에 관한 법리를 오해하는 등의 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 부동산을 원고의 명의로 매수하기로" -/
  f1 : w.subject = .property
  /-- [s11] 원문: "원고는 그 명의로 소외인과 위 부동산에 관한 매매계약을 체결하고" -/
  f2 : w.cause = .sale
  /-- [s11] 원문: "원고는 그 명의로 소외인과 위 부동산에 관한 매매계약을 체결하고" -/
  f3 : w.buyerParty
  /-- [s11] 원문: "매매대금을 전부 지급한" -/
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

end VJK.LocalTax.Acquisition.Cases.C2015Du39026
