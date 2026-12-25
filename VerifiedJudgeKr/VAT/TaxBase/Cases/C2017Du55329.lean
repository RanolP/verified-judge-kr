import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2018-01-25 선고 2017두55329 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-01-25_2017두55329.md` (sha256 `c507fa0b757c12af…`).
문장 대장: `docs/vat29/ledger/2017두55329.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2017Du55329

namespace I1

/-!
## 쟁점 2017두55329-1 — 검증용(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s22] 원문: "국고보조금에 해당한다고 봄이 타당하다"

**미증명** (other): 국가가 준 공익서비스 보상액이 재정 원조(국고보조금)인지, 이용자 몫의 요금을 국가가 대신 낸 대가인지가 다툼이다. 보조금 항목으로 적는 것 자체가 그 답이고, 규칙에 둘을 가를 원자 사실이 없다. 처분은 과세표준 산입이 아니라 공통매입세액 안분이다.
-/

end I1

end VJK.VAT.TaxBase.Cases.C2017Du55329
