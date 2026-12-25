import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2001-06-12 선고 2000두499 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-06-12_2000두499.md` (sha256 `b4b20b3e0eff30d2…`).
문장 대장: `docs/acq7/ledger/2000두499.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2000Du499

namespace I1

/-!
## 쟁점 2000두499-1 — 보정용

법원의 결론: 성립하지 않는다
[s10] 원문: "원고가 이 사건 부동산을 사실상 취득하였다고 볼 수 없다고 한 원심의 결론은 정당하고"

이 판결이 스스로 세운 법리로 증명함: registration_needed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1997. 1. 16. 위 나머지 대여금채권을 담보하기 위하여" -/
  f1 : w.subject = .property
  /-- [s8] 원문: "나머지 대여금채권을 담보하기 위하여" -/
  f2 : w.cause = .security
  /-- [s8] 원문: "원고의 지시에 의하여 본등기의 신청을 보류하였고" -/
  f3 : ¬ w.registeredOwn

theorem holding (w : World) (hf : Findings w) : ¬ Liable w := by
  simp [Liable, PropertyLiable, BuildingLiable, RedevelopmentLiable, ShareLiable, ShareEvent, CategoryLiable, TrustorLiable, Majority, Increased, SourceOk, IncorporationExcluded, CountedProperty, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .security }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2000Du499
