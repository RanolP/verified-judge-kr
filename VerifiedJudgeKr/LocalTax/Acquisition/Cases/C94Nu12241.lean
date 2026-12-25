import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1995-02-28 선고 94누12241 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-02-28_94누12241.md` (sha256 `50d2a8bbde716236…`).
문장 대장: `docs/acq7/ledger/94누12241.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C94Nu12241

namespace I1

/-!
## 쟁점 94누12241-1 — hold-out(사후 검증)

법원의 결론: 성립하지 않는다
[s11] 원문: "부동산의 취득에 해당하지 아니한다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: lease_name
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 선박들은 모두 20톤 이상의 쾌속여객선" -/
  f1 : w.subject = .property
  /-- [s10] 원문: "원고 회사의 사업편의를 위하여 원고 회사명의로 경료되었음" -/
  f2 : w.leaseConvenienceName

theorem holding (w : World) (hf : Findings w) : ¬ Liable w := by
  simp [Liable, PropertyLiable, BuildingLiable, RedevelopmentLiable, ShareLiable, ShareEvent, CategoryLiable, TrustorLiable, Majority, Increased, SourceOk, IncorporationExcluded, CountedProperty, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    leaseConvenienceName := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C94Nu12241
