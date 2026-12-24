import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1964-11-24 선고 64누84 (세금부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1964-11-24_64누84.md` (sha256 `d48752d0902f923f…`).
문장 대장: `docs/acq7/ledger/64누84.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C64Nu84

namespace I1

/-!
## 쟁점 64누84-1 — hold-out(사후 검증)

법원의 결론: 성립하지 않는다
[s10] 원문: "원고는 지방세법 제105조 제1항에 의한 취득세의 납세의무자가 될 수 없다"

이 판결이 스스로 세운 법리로 증명함: void_title
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "본건 부동산을 사서" -/
  f1 : w.subject = .property
  /-- [s9] 원문: "원고는 1963.8.10 본건 부동산을 사서" -/
  f2 : w.cause = .sale
  /-- [s9] 원문: "소유자 아닌 소외 2라는 자이었고" -/
  f3 : w.sellerNoTitle

theorem holding (w : World) (hf : Findings w) : ¬ Liable w := by
  simp [Liable, PropertyLiable, BuildingLiable, RedevelopmentLiable, ShareLiable, ShareEvent, CategoryLiable, TrustorLiable, Majority, Increased, SourceOk, IncorporationExcluded, CountedProperty, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .sale
    sellerNoTitle := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C64Nu84
