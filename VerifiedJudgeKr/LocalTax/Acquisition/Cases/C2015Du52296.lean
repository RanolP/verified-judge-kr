import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2017-12-13 선고 2015두52296 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-12-13_2015두52296.md` (sha256 `962380f1989be427…`).
문장 대장: `docs/acq7/ledger/2015두52296.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2015Du52296

namespace I1

/-!
## 쟁점 2015두52296-1 — 검증용(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s11] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이 실질과세원칙에 관한 법리를 오해한 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 토지" -/
  f1 : w.subject = .property
  /-- [s10] 원문: "원고를 비롯한 상속인들이 이 사건 토지의 소유권을 상속하였다" -/
  f2 : w.cause = .inheritance

theorem holding (w : World) (hf : Findings w) : Acquired w := by
  simp [Liable, PropertyLiable, BuildingLiable, RedevelopmentLiable, ShareLiable, ShareEvent, CategoryLiable, TrustorLiable, Majority, Increased, SourceOk, IncorporationExcluded, CountedProperty, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .inheritance }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I3

/-!
## 쟁점 2015두52296-3 — 검증용(사후 검증)

법원의 결론: 성립하지 않는다
[s20] 원문: "명의수탁자의 취득세 납세의무에 관한 법리를 오해한 잘못이 없다"

**미증명** (rule_gap): 다툼은 부동산실명법상 무효인 명의수탁 보존등기를 가진 피상속인의 상속인이 건물을 취득하는지이다. 명의신탁 등기의 무효와 상속의 관계를 정한 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "위 유치원 건물" -/
  f1 : w.subject = .property

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.LocalTax.Acquisition.Cases.C2015Du52296
