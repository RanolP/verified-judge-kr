import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2015-12-23 선고 2013두19615 (부가가치세경정거부처분취소[이동통신 단말기 보조금 에누리액 사건])

원문: precedent-kr `세무/대법원/대법원_2015-12-23_2013두19615.md` (sha256 `3b0d07ae9d8bba88…`).
문장 대장: `docs/vat29/ledger/2013두19615.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2013Du19615

namespace I1

/-!
## 쟁점 2013두19615-1 — 검증용(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s25] 원문: "에누리액의 요건과 판단기준 및 의사표시의 해석에 관한 법리 등을 오해"

**미증명** (other): 원고와 대리점 사이에 보조금만큼 깎아 팔고 공급가액에서 빼기로 한 약정이 있었는지(원심은 상계 정산으로 보았다)가 다툼이다. 대법원은 의사표시 해석으로 "약정이 있었다고 볼 수 있다"고 했고, 그 판단을 전제로 받으면 곧 에누리라는 결론이어서 받지 않는다.
-/

end I1

end VJK.VAT.TaxBase.Cases.C2013Du19615
