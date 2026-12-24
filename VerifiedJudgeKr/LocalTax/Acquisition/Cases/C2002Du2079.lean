import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2002-05-28 선고 2002두2079 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-05-28_2002두2079.md` (sha256 `abed5a64a85c16b5…`).
문장 대장: `docs/acq7/ledger/2002두2079.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2002Du2079

namespace I1

/-!
## 쟁점 2002두2079-1 — 보정용

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s8] 원문: "이 사건 처분이 적법하다고 판단한 것은 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 토지로부터 분할된 토지 중 일부에 대한 다른 상속인들의 지분" -/
  f1 : w.subject = .property
  /-- [s8] 원문: "명의신탁해지를 원인으로 하여 원고 명의로" -/
  f2 : w.cause = .nomineeRecovery
  /-- [s8] 원문: "원고 명의로 소유권이전등기를 마친 이상" -/
  f3 : w.registeredOwn

theorem holding (w : World) (hf : Findings w) : Acquired w ∧ ¬ NonTaxed w := by
  simp [Liable, PropertyLiable, BuildingLiable, RedevelopmentLiable, ShareLiable, ShareEvent, CategoryLiable, TrustorLiable, Majority, Increased, SourceOk, IncorporationExcluded, CountedProperty, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .nomineeRecovery
    registeredOwn := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2002Du2079
