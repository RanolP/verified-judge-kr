import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2008-02-14 선고 2006두15929 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-02-14_2006두15929.md` (sha256 `c3f7db94fbb66c9f…`).
문장 대장: `docs/acq7/ledger/2006두15929.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2006Du15929

namespace I1

/-!
## 쟁점 2006두15929-1 — 보정용

법원의 결론: 성립하지 않는다
[s30] 원문: "원심판결에는 지방세법상 취득 및 취득세 과세대상에 대한 법리를 오해하여 판결에 영향을 미친 위법이 있고"

이 판결이 스스로 세운 법리로 증명함: union_trust
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "일반분양용 토지" -/
  f1 : w.subject = .property
  /-- [s7] 원문: "각자 소유한 토지지분을 원고 조합에게 신탁등기하였으며" -/
  f2 : w.cause = .statutoryTrust
  /-- [s7] 원문: "그 중 16세대는 일반분양을 하였고" -/
  f3 : ¬ w.memberShare
  /-- [s7] 원문: "2003. 7.경 각자 소유한 토지지분을 원고 조합에게 신탁등기하였으며" -/
  f4 : w.date < 20090101

theorem holding (w : World) (hf : Findings w) : ¬ Liable w := by
  simp [Liable, PropertyLiable, BuildingLiable, RedevelopmentLiable, ShareLiable, ShareEvent, CategoryLiable, TrustorLiable, Majority, Increased, SourceOk, IncorporationExcluded, CountedProperty, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, hf.f1, hf.f2, hf.f3, hf.f4, Nat.not_le.mpr hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .statutoryTrust }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2006Du15929
