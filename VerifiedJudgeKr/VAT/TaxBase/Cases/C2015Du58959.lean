import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2016-08-26 선고 2015두58959 (부가가치세경정거부처분취소[포인트와 증정 상품권으로 처리된 대금 부분이 에누리액인지 여부에 관한 사건])

원문: precedent-kr `세무/대법원/대법원_2016-08-26_2015두58959.md` (sha256 `f4abe6e6a062dd7b…`).
문장 대장: `docs/vat29/ledger/2015두58959.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2015Du58959

namespace I1

/-!
## 쟁점 2015두58959-1 — 검증용(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s38] 원문: "에누리액에 해당하며, 이를 2차 거래의 공급가액에 포함할 수 없다"

**미증명** (other): 고객이 쓴 포인트가 "금전 외의 대가"인지 미리 정한 결제 조건에 따른 직접 공제(에누리)인지가 다툼이고, 이 전원합의체 판결이 그 법리를 처음 선언했다(반대의견 5인). 이 판결의 결론을 법리 꼴로 바꿔 증명에 쓰면 순환이어서 증명하지 않는다. 뒤 판결은 이 법리를 선례로 쓴다.
-/

end I1

end VJK.VAT.TaxBase.Cases.C2015Du58959
