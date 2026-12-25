import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2014-09-04 선고 2014두36266 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-09-04_2014두36266.md` (sha256 `a46c228f2aa5850a…`).
문장 대장: `docs/acq7/ledger/2014두36266.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2014Du36266

namespace I1

/-!
## 쟁점 2014두36266-1 — 보정용

법원의 결론: 성립하지 않는다
[s10] 원문: "간주취득세 납세의무 성립 여부에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: trust_property
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고의 보유주식 비율이 10% 증가하였음" -/
  f1 : w.subject = .shares
  /-- [s10] 원문: "이미 신탁법에 의한 신탁등기가 이루어진" -/
  f2 : w.corpPropertyInTrust
  /-- [m1] 원문: "2010. 3. 31. 법률 제10221호로 전부 개정되기 전의 것" -/
  f3 : w.date < 20160101

theorem holding (w : World) (hf : Findings w) : ¬ Liable w := by
  simp [Liable, PropertyLiable, BuildingLiable, RedevelopmentLiable, ShareLiable, ShareEvent, CategoryLiable, TrustorLiable, Majority, Increased, SourceOk, IncorporationExcluded, CountedProperty, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .shares
    corpPropertyInTrust := True
    date := 19900101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2014Du36266
