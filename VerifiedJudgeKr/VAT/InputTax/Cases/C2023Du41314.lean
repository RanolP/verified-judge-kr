import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2025-05-29 선고 2023두41314 (부가가치세부과처분등취소청구[실제 거래의 주체가 아닌 제3자 명의로 세금계산서를 발급·수취한 경우 사실과 다른 세금계산서에 해당하는지 여부가 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2025-05-29_2023두41314.md` (sha256 `0dc7cd23552055af…`).
문장 대장: `docs/vat17/ledger/2023두41314.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2023Du41314

namespace I1

/-!
## 쟁점 2023두41314-1 — 검증용(사후 검증)

법원의 결론: 매입세액을 공제하지 않는다
[s55] 원문: "그 매입세액은 원고 모회사들의 매출세액에서 공제될 수 없다"

**미증명** (rule_gap): 다툼은 자회사 명의로 받은 세금계산서의 "공급받는 자의 등록번호"가 사실과 다른지다. 명의만 빌린 경우와 별개 명의를 이용한 경우를 가르는 요건(제3자 명의의 등록번호를 실제 사업자의 것으로 볼지)이 규칙에 없고, "실제 사업자와 명의자가 달라 사실과 다르다"를 전제로 받으면 결론을 되풀이한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "2011년부터 2017년까지" -/
  f1 : w.supplyYear = some 2011

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplyYear := some 2011 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2023Du41314
