import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2008-09-25 선고 2008두11211 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-09-25_2008두11211.md` (sha256 `447a7b8eb99622be…`).
문장 대장: `docs/vat29/ledger/2008두11211.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2008Du11211

namespace I1

/-!
## 쟁점 2008두11211-1 — 보정용

법원의 결론: 그 금액은 과세표준에 포함된다
[s14] 원문: "상품권의 액면가액 또는 그 취득가액을 공제할 수는 없다고 봄이 타당하다"

**미증명** (rule_gap): "약정한 값을 냈다"(agreedPrice)로 적으면 다툼이 된 배제가 없다는 답이 항목 선택에 숨어, 다툼이 된 판단 없이 성립한다. 경품 상품권 값 같은 비용을 공제할지(법 제13조 제3항, 비용 공제 없음)를 담은 갈래가 없다.
-/

end I1

end VJK.VAT.TaxBase.Cases.C2008Du11211
