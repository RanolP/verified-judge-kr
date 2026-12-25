import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2016-06-23 선고 2014두298 (부가가치세부과처분취소·부가가치세부과처분취소·부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-06-23_2014두298_304_311.md` (sha256 `5536db2b5558ae8e…`).
문장 대장: `docs/vat29/ledger/2014두298.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2014Du298

namespace I1

/-!
## 쟁점 2014두298-1 — 검증용(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s24] 원문: "원심의 위와 같은 판단에 구 부가가치세법상 에누리액이나"

**미증명** (other): 할인쿠폰 금액만큼 덜 받은 서비스 이용료가 약정에 따른 직접 공제(에누리)인지, 원고가 구매회원 대신 판매회원에게 낸 판촉비 성격의 지급인지가 다툼이다. 금액의 사실상 형태를 "약정 차감"으로 정하는 것이 곧 결론이어서, 사전 합의를 평가한 원심 판단을 전제로 받지 않는다.
-/

end I1

end VJK.VAT.TaxBase.Cases.C2014Du298
