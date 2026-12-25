import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2016-02-18 선고 2014두35706 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-02-18_2014두35706.md` (sha256 `9501109fcd651e06…`).
문장 대장: `docs/vat17/ledger/2014두35706.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2014Du35706

namespace I1

/-!
## 쟁점 2014두35706-1 — 검증용(사후 검증)

법원의 결론: 매입세액을 공제한다
[s12] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 다툼은 공급시기 전에 발급받았으나 같은 과세기간에 공급시기가 온 세금계산서가 공제되는지다. 법원의 법리(s10, 착오를 요구하지 않는다)는 규칙의 SamePeriodConfirmed 가 담는다. 공급·발급이 모두 2011년 제2기라는 사실은 있으나, 거래사실이 확인된다는 판단 구절이 없어 `confirmed` 를 받을 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고는 동일한 과세기간인 2011년 2기에 이 사건 세금계산서의 대금을 지급하고 그에 대한 용역을 제공받은" -/
  f1 : w.supplyPeriod = some 20112
  /-- [s11] 원문: "2011. 10. 18. 위 회사로부터 공사대금 중 30억 원에 대한 이 사건 세금계산서를 발급받은" -/
  f2 : w.issuedPeriod = some 20112

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplyPeriod := some 20112
    issuedPeriod := some 20112 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2014Du35706
