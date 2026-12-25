import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1985-07-23 선고 84누264 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-07-23_84누264.md` (sha256 `e03ebe28b97c102c…`).
문장 대장: `docs/vat29/ledger/84누264.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C84Nu264

namespace I1

/-!
## 쟁점 84누264-1 — hold-out(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함된다
[s17] 원문: "과세표준에 포함된다 할 것이고"

**미증명** (other): 수출업자가 넘겨준 관세환급금이 수출품 공급의 대가인지가 다툼이다. "약정한 값"으로 적으면 그 답을 항목 선택에 숨기게 되고, 환급금을 원자재원가(대가)의 일부로 보는 일반 규칙은 이 판결이 선언한 것이다.
-/

end I1

end VJK.VAT.TaxBase.Cases.C84Nu264
