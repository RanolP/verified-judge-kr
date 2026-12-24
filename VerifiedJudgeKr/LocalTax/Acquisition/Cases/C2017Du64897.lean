import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2018-02-28 선고 2017두64897 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-02-28_2017두64897.md` (sha256 `426356ce0599adcd…`).
문장 대장: `docs/acq7/ledger/2017두64897.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2017Du64897

namespace I1

/-!
## 쟁점 2017두64897-1 — 검증용(사후 검증)

법원의 결론: 성립하지 않는다
[s22] 원문: "원심의 위와 같은 판단은 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 토지" -/
  f1 : w.subject = .property
  /-- [s10] 원문: "공동주택용지 매매계약" -/
  f2 : w.cause = .sale
  /-- [s14] 원문: "코람코자산신탁이 이 사건 매매계약상 매수인의 지위를 그대로 승계하는 내용의 권리의무승계계약" -/
  f3 : ¬ w.buyerParty

theorem holding (w : World) (hf : Findings w) : ¬ ByPayment w := by
  simp [Liable, PropertyLiable, BuildingLiable, RedevelopmentLiable, ShareLiable, ShareEvent, CategoryLiable, TrustorLiable, Majority, Increased, SourceOk, IncorporationExcluded, CountedProperty, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .sale }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2017Du64897
