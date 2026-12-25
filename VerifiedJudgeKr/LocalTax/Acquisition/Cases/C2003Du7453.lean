import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2004-12-24 선고 2003두7453 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-12-24_2003두7453.md` (sha256 `53be099f2e76420c…`).
문장 대장: `docs/acq7/ledger/2003두7453.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2003Du7453

namespace I1

/-!
## 쟁점 2003두7453-1 — 보정용

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s15] 원문: "이 사건 토지를 각 취득하였다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: replot
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 토지를 각 인도받아" -/
  f1 : w.subject = .property
  /-- [s15] 원문: "그 공사대금으로 이 사건 토지를 각 인도받아" -/
  f2 : w.cause = .sale
  /-- [s15] 원문: "이 사건 토지를 각 인도받아 체비지대장에 등재된 때" -/
  f3 : w.replotLandDelivered

theorem holding (w : World) (hf : Findings w) : Acquired w := by
  simp [Liable, PropertyLiable, BuildingLiable, RedevelopmentLiable, ShareLiable, ShareEvent, CategoryLiable, TrustorLiable, Majority, Increased, SourceOk, IncorporationExcluded, CountedProperty, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .sale
    replotLandDelivered := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2003Du7453
