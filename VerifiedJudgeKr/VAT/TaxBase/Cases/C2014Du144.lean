import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2016-06-23 선고 2014두144 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-06-23_2014두144.md` (sha256 `19b25fb5d1975ac2…`).
문장 대장: `docs/vat29/ledger/2014두144.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2014Du144

namespace I1

/-!
## 쟁점 2014두144-1 — 검증용(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s16] 원문: "원심의 위와 같은 판단에 구 부가가치세법상 에누리액에 관한 법리를 오해"

**미증명** (other): 홈쇼핑업체가 할인쿠폰으로 깎아 팔고 그만큼 덜 받은 수수료가, 판매가격 인하(에누리)인지 업체가 구매자 대신 낸 판매대금인지가 다툼이다. 어느 사실상 형태(약정 차감 / 제3자 대납)인지 정하는 것이 곧 결론이어서 받지 않는다.
-/

end I1

end VJK.VAT.TaxBase.Cases.C2014Du144
