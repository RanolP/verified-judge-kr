import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2015-01-15 선고 2011두28714 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-01-15_2011두28714.md` (sha256 `369c6aa2c05dc24d…`).
문장 대장: `docs/acq7/ledger/2011두28714.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2011Du28714

namespace I1

/-!
## 쟁점 2011두28714-1 — 검증용(사후 검증)

법원의 결론: 성립하지 않는다
[s11] 원문: "간주취득세 납세의무 성립 여부에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다"

이 판결이 스스로 세운 법리로 증명함: trust_property
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고가 푸룸시티 주식회사(이하 ‘푸룸시티’라고 한다)의 과점주주가 될 당시" -/
  f1 : w.subject = .shares
  /-- [s11] 원문: "과점주주가 될 당시 푸룸시티가 케이비부동산신탁 주식회사(이하 ‘KB신탁’이라고 한다)에 신탁하여 KB신탁 앞으로 소유권이전등기가 경료되어 있던" -/
  f2 : w.corpPropertyInTrust
  /-- [s19] 원문: "2007. 6. 26." -/
  f3 : w.date = 20070626

theorem holding (w : World) (hf : Findings w) : ¬ Liable w := by
  simp [Liable, PropertyLiable, BuildingLiable, RedevelopmentLiable, ShareLiable, ShareEvent, CategoryLiable, TrustorLiable, Majority, Increased, SourceOk, IncorporationExcluded, CountedProperty, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .shares
    corpPropertyInTrust := True
    date := 20070626 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011두28714-2 — 검증용(사후 검증)

법원의 결론: 성립하지 않는다
[s19] 원문: "간주취득세의 과세요건을 충족하지 못하였다고 보아야 한다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고가 푸룸시티 주식회사(이하 ‘푸룸시티’라고 한다)의 과점주주가 될 당시" -/
  f1 : w.subject = .shares

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "매매계약이 처음부터 없었던 것과 동일한 법률효과의 발생을 목적으로 한 취지" -/
  a1 : w.corpPropertyRescinded

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Liable w := by
  simp [Liable, PropertyLiable, BuildingLiable, RedevelopmentLiable, ShareLiable, ShareEvent, CategoryLiable, TrustorLiable, Majority, Increased, SourceOk, IncorporationExcluded, CountedProperty, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, hf.f1, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .shares
    corpPropertyRescinded := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Acquisition.Cases.C2011Du28714
