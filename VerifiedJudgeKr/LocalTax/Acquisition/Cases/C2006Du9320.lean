import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2008-02-14 선고 2006두9320 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-02-14_2006두9320.md` (sha256 `1bd21b84d9b2170f…`).
문장 대장: `docs/acq7/ledger/2006두9320.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2006Du9320

namespace I1

/-!
## 쟁점 2006두9320-1 — 보정용

법원의 결론: 성립하지 않는다
[s13] 원문: "결국 위 신고납부에 의해 의제되는 그 부분에 대한 과세처분은 위법한 것이라 할 것이다"

이 판결이 스스로 세운 법리로 증명함: union_trust
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "일반분양용 토지의 취득을 과세대상으로" -/
  f1 : w.subject = .property
  /-- [s13] 원문: "그들 소유의 토지를 신탁을 원인으로 하여" -/
  f2 : w.cause = .statutoryTrust
  /-- [s13] 원문: "조합원 아닌 자에게 처분되는 일반분양용 토지" -/
  f3 : ¬ w.memberShare
  /-- [s13] 원문: "2000. 8. 7. 피고로부터 사업계획승인을 받은 다음 같은 해 9.경" -/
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

end VJK.LocalTax.Acquisition.Cases.C2006Du9320
