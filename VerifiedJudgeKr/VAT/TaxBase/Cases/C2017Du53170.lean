import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2022-08-31 선고 2017두53170 (부가가치세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-08-31_2017두53170.md` (sha256 `bc668ce7a47d4510…`).
문장 대장: `docs/vat29/ledger/2017두53170.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2017Du53170

namespace I1

/-!
## 쟁점 2017두53170-1 — 검증용(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함된다
[s28] 원문: "에누리액의 요건과 판단 기준 등에 관한 법리를 오해한 잘못이 없다"

**미증명** (other): 보조금이 통신요금에서 직접 깎은 에누리인지, 단말기 대금을 대신 낸 것인지가 다툼이다. 할부 청구에서 뺐다는 사실은 있으나, 통신용역 공급가액에서 "직접 공제하지 않았다"는 값을 넣는 것은 그 다툼의 답을 전제로 받는 것이다.
-/

end I1

end VJK.VAT.TaxBase.Cases.C2017Du53170
