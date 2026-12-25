import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1991-04-23 선고 90누9339 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-04-23_90누9339.md` (sha256 `0ff78f0c26ef8345…`).
문장 대장: `docs/vat29/ledger/90누9339.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C90Nu9339

namespace I1

/-!
## 쟁점 90누9339-1 — hold-out(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함된다
[s9] 원문: "월세 상당액은 부가가치세의 과세대상이 된다 할 것이고"

**미증명** (rule_gap): 임대분양금에서 매월 공제하는 금액이 임대보증금(영 제47조의2)인지 월세인지가 다툼인데, 임대보증금 규칙이 없다. "약정한 값"으로 적으면 다툼이 된 배제를 항목 선택에 숨겨 공허해진다.
-/

end I1

end VJK.VAT.TaxBase.Cases.C90Nu9339
