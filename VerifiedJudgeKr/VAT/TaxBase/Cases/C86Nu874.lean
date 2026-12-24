import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1987-05-12 선고 86누874 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-05-12_86누874.md` (sha256 `f915504cbbd8d0fa…`).
문장 대장: `docs/vat29/ledger/86누874.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C86Nu874

namespace I1

/-!
## 쟁점 86누874-1 — hold-out(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함된다
[s14] 원문: "위 수금수수료도 원고의 부가가치세과세표준에 포함된다고 판단한 것은 정당하고"

**미증명** (rule_gap): "약정한 값을 냈다"(agreedPrice)로 적으면 다툼이 된 배제가 없다는 답이 항목 선택에 숨어, 다툼이 된 판단 없이 성립한다. 본사가 직접 걷어 가져간 수금수수료가 대리점의 대가인지를 가르는 규칙이 없다.
-/

end I1

end VJK.VAT.TaxBase.Cases.C86Nu874
