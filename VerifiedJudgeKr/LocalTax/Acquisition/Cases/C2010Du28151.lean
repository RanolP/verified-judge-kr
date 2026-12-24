import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2013-03-14 선고 2010두28151 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-03-14_2010두28151.md` (sha256 `84c045a612bd28e8…`).
문장 대장: `docs/acq7/ledger/2010두28151.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2010Du28151

namespace I1

/-!
## 쟁점 2010두28151-1 — 보정용

법원의 결론: 성립하지 않는다
[s12] 원문: "취득세 납세의무가 새롭게 성립하였다고 볼 수 없다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: later_registration
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 각 부동산을 매수한 후" -/
  f1 : w.subject = .property
  /-- [s12] 원문: "3자간 등기명의신탁 약정에 따라" -/
  f2 : w.cause = .sale
  /-- [s12] 원문: "그 매매대금을 모두 지급하여" -/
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

end VJK.LocalTax.Acquisition.Cases.C2010Du28151
