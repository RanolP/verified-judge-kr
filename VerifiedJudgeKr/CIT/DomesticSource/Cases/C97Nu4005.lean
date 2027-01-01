import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 1997-12-12 선고 97누4005 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-12-12_97누4005.md` (sha256 `b5b94f90fc0ae1f7…`).
문장 대장: `docs/cit93/ledger/97누4005.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C97Nu4005

namespace I1

/-!
## 쟁점 97누4005-1 — hold-out(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s13] 원문: "원심의 위와 같은 인정·판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: software_merchandise
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "사용료 소득에 해당한다고 하여" -/
  f1 : w.asserted = .royalty
  /-- [s10] 원문: "소프트웨어를 수입·판매하면서" -/
  f2 : w.object = .software
  /-- [s12] 원문: "외국의 소프트웨어 공급업자가 스스로 소프트웨어를 복제하여 판매한" -/
  f3 : w.swOwnCopiesAsIs = true
  /-- [s11] 원문: "원시코드를 제공받은 적도 없는" -/
  f4 : w.swSourceCode = some false
  /-- [s11] 원문: "개별적인 주문에 의하여 제작되거나 개작된 소프트웨어를 제공받은 적이 없는" -/
  f5 : w.swCustomMade = some false
  /-- [s11] 원문: "일정액으로 확정" -/
  f6 : w.swUsageBasedFee = some false
  /-- [s11] 원문: "이미 많은 경쟁제품들이 있고 가격이 정형화되어 있어서 구입회사들은 소개책자 등을 통하여 제품들을 비교 선택한 후" -/
  f7 : w.swOffTheShelf = true
  /-- [s11] 원문: "간단한 설명을 들었을 뿐 별도의 기술지원이나 기술전수는 없었으며" -/
  f8 : w.swTraining = some false

theorem holding (w : World) (hf : Findings w) : ¬ Taxable w := by
  apply not_taxable_of_source
  simp [Source, hf.f1, RoyaltySource, RoyaltyObject, hf.f2, MerchandiseSoftware, hf.f3, hf.f4, hf.f5, hf.f6, hf.f7, hf.f8]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .royalty
    object := .software
    swOwnCopiesAsIs := true
    swSourceCode := some false
    swCustomMade := some false
    swUsageBasedFee := some false
    swOffTheShelf := true
    swTraining := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C97Nu4005
