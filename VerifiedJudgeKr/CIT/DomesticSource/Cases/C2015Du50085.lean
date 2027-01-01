import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2015-12-23 선고 2015두50085 (소득금액변동통지등취소)

원문: precedent-kr `세무/대법원/대법원_2015-12-23_2015두50085.md` (sha256 `710494877f49b906…`).
문장 대장: `docs/cit93/ledger/2015두50085.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2015Du50085

namespace I2

/-!
## 쟁점 2015두50085-2 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s18] 원문: "각 부과처분은 모두 위법하다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: capital_tx
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "특수관계에 있는 원고의 기존 주주들로부터 분여받은 이익이 있다고 하더라도 이는 구 법인세법상 외국법인의 국내원천소득에 해당하지 않는다고 보아, 이와 다른 전제에서 피고 역삼세무서장이 원고에게 한 2008년분 원천징수 기타소득세" -/
  f1 : w.asserted = .capitalIncrease
  /-- [s18] 원문: "주주 외의 제3자에게 신주를 직접 배정하는 방식" -/
  f2 : w.capitalTx = .thirdPartyLowPriceIssue
  /-- [s12] 원문: "원고의 2008. 11. 4.자 유상증자(이하 ‘이 사건 신주발행’이라 한다)" -/
  f3 : w.benefitDate = some 20081104

theorem holding (w : World) (hf : Findings w) : ¬ Taxable w := by
  refine not_taxable_of_source ?_
  simp [Source, hf.f1, CapitalIncreaseSource, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .capitalIncrease
    capitalTx := .thirdPartyLowPriceIssue
    benefitDate := some 20081104 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.DomesticSource.Cases.C2015Du50085
