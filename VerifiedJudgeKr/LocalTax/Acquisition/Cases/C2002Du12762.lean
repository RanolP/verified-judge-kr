import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2003-08-22 선고 2002두12762 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-08-22_2002두12762.md` (sha256 `a934668b23d97aad…`).
문장 대장: `docs/acq7/ledger/2002두12762.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2002Du12762

namespace I1

/-!
## 쟁점 2002두12762-1 — 보정용

법원의 결론: 성립하지 않는다
[s11] 원문: "원심판결에는 지방세법상 취득세의 과세대상과 그 취득시기에 대한 법리를 오해한 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: redevelopment
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이 사건 아파트" -/
  f1 : w.subject = .redevelopment
  /-- [s7] 원문: "조합의 분양처분 고시는 아직 행하여지지 아니하였는데" -/
  f2 : ¬ w.allotmentNotified

theorem holding (w : World) (hf : Findings w) : ¬ Liable w := by
  simp [Liable, PropertyLiable, BuildingLiable, RedevelopmentLiable, ShareLiable, ShareEvent, CategoryLiable, TrustorLiable, Majority, Increased, SourceOk, IncorporationExcluded, CountedProperty, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .redevelopment }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2002Du12762
