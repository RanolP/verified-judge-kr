import VerifiedJudgeKr.VAT.ZeroRate.Rules

/-!
# 대법원 2009-11-26 선고 2007두18093 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-11-26_2007두18093.md` (sha256 `74ee173b1ae3dc0d…`).
문장 대장: `docs/vat21/ledger/2007두18093.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.ZeroRate.Cases.C2007Du18093

namespace I1

/-!
## 쟁점 2007두18093-1 — 보정용

법원의 결론: 영세율을 적용한다(과세관행으로 보호하는 경우 포함)
[s16] 원문: "원심의 위와 같은 인정과 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: harm_burden, order_harm
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "그 구매승인서에 의하여 이루어진 재화의 공급" -/
  f1 : w.localCredit = some .byDocument
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.otherHarm = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "원고가 구매자와 공모하여 이른바 순환거래를 하였다거나 이 사건 구매승인서 발급의 하자와 공급한 지금(地金)이 수출에 제공되지 않을 것이라는 사정을 알았거나 알 수 있었다고 인정할 증거가 부족하다" -/
  a1 : w.harmProven = some false

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ZeroRated w := by
  have h : LocalCreditSupply w := ⟨Or.inl hf.f1, by simp [OrderHarm, hf.f2, ha.a1]⟩
  simp [ZeroRated, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    localCredit := some .byDocument
    harmProven := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.ZeroRate.Cases.C2007Du18093
