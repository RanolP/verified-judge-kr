import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1987-10-13 선고 87누581 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-10-13_87누581.md` (sha256 `b5e6337c2b4deea0…`).
문장 대장: `docs/acq7/ledger/87누581.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C87Nu581

namespace I1

/-!
## 쟁점 87누581-1 — hold-out(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s13] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍되고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 부동산을 소외 박 영식에 대한" -/
  f1 : w.subject = .property
  /-- [s9] 원문: "양도담보계약을 해제하고" -/
  f2 : w.cause = .securityReturn
  /-- [s9] 원문: "다시 원고명의로 이에 대한 소유권이전등기를 넘겨 받은" -/
  f3 : w.registeredOwn

theorem holding (w : World) (hf : Findings w) : Acquired w ∧ ¬ NonTaxed w := by
  simp [Liable, PropertyLiable, BuildingLiable, RedevelopmentLiable, ShareLiable, ShareEvent, CategoryLiable, TrustorLiable, Majority, Increased, SourceOk, IncorporationExcluded, CountedProperty, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .securityReturn
    registeredOwn := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C87Nu581
