import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2005-09-09 선고 2004두11299 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-09-09_2004두11299.md` (sha256 `f0780c68771acbe6…`).
문장 대장: `docs/vat29/ledger/2004두11299.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2004Du11299

namespace I2

/-!
## 쟁점 2004두11299-2 — 보정용

법원의 결론: 그 금액은 과세표준에 포함된다
[s16] 원문: "양도대금 전액을 과세표준으로 보아 산정한 이 사건 부과처분이 적법하다고 판단한 것은 정당"

**미증명** (rule_gap): "약정한 값을 냈다"(agreedPrice)로 적으면 다툼이 된 배제가 없다는 답이 항목 선택에 숨어, 다툼이 된 판단 없이 성립한다. 양도대금 속 입회보증금 상당액을 가르는 규칙이 없다.
-/

end I2

end VJK.VAT.TaxBase.Cases.C2004Du11299
