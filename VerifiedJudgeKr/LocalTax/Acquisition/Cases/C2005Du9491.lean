import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2007-04-12 선고 2005두9491 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-04-12_2005두9491.md` (sha256 `849c75981cd1e469…`).
문장 대장: `docs/acq7/ledger/2005두9491.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2005Du9491

namespace I1

/-!
## 쟁점 2005두9491-1 — 보정용

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s9] 원문: "원고에게 위 부동산에 관한 취득세 납부의무가 있다고 본 원심의 판단은 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "제1심 판시 과세대상 부동산" -/
  f1 : w.subject = .property
  /-- [s9] 원문: "차순위상속인 지위에 있는 원고의 법정대리인 자격으로 한정승인을 하였다" -/
  f2 : w.cause = .inheritance

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "과세대상 부동산의 소유자인 피상속인" -/
  a1 : w.decedentOwned

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Acquired w := by
  simp [Liable, PropertyLiable, BuildingLiable, RedevelopmentLiable, ShareLiable, ShareEvent, CategoryLiable, TrustorLiable, Majority, Increased, SourceOk, IncorporationExcluded, CountedProperty, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, hf.f1, hf.f2, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .inheritance
    decedentOwned := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2005Du9491
