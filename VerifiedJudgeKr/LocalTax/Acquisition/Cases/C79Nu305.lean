import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1980-01-29 선고 79누305 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1980-01-29_79누305.md` (sha256 `6913af5bf12e69be…`).
문장 대장: `docs/acq7/ledger/79누305.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C79Nu305

namespace I1

/-!
## 쟁점 79누305-1 — hold-out(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s15] 원문: "소론 법리오해의 위법있다 함을 받아들일 수 없어"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이건 부동산을" -/
  f1 : w.subject = .property
  /-- [s10] 원문: "양도담보조로" -/
  f2 : w.cause = .security
  /-- [s10] 원문: "원고 앞으로 소유권이전등기를 경료받은" -/
  f3 : w.registeredOwn

theorem holding (w : World) (hf : Findings w) : Acquired w := by
  simp [Liable, PropertyLiable, BuildingLiable, RedevelopmentLiable, ShareLiable, ShareEvent, CategoryLiable, TrustorLiable, Majority, Increased, SourceOk, IncorporationExcluded, CountedProperty, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .security
    registeredOwn := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C79Nu305
