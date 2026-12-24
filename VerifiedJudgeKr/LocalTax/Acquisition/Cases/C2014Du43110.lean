import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2018-03-22 선고 2014두43110 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-03-22_2014두43110.md` (sha256 `e5beceed92d4a606…`).
문장 대장: `docs/acq7/ledger/2014두43110.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2014Du43110

namespace I1

/-!
## 쟁점 2014두43110-1 — 검증용(사후 검증)

법원의 결론: 성립하지 않는다
[s34] 원문: "원심의 이러한 판단은 정당하다"

이 판결이 스스로 세운 법리로 증명함: later_registration
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "이 사건 각 토지를 매수하고" -/
  f1 : w.subject = .property
  /-- [s27] 원문: "이 사건 각 토지를 매수하고" -/
  f2 : w.cause = .sale
  /-- [s27] 원문: "매매대금을 모두 지급한 후" -/
  f3 : w.paidEarlier

theorem holding (w : World) (hf : Findings w) : ¬ Liable w := by
  simp [Liable, PropertyLiable, BuildingLiable, RedevelopmentLiable, ShareLiable, ShareEvent, CategoryLiable, TrustorLiable, Majority, Increased, SourceOk, IncorporationExcluded, CountedProperty, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .sale
    paidEarlier := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2014Du43110
