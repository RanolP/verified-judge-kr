import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1990-03-09 선고 89누3267 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-03-09_89누3267.md` (sha256 `f4e06a7fec34c4ea…`).
문장 대장: `docs/vat29/ledger/89누3267.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C89Nu3267

namespace I1

/-!
## 쟁점 89누3267-1 — hold-out(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s10] 원문: "위 매매대금과는 별도로"

**미증명** (rule_gap): 매수인이 인수한 채무가 매매대금의 일부인지, 제3자(병원설립위원회)에게 준 별도의 대가인지가 다툼이다. 남에게 지급한 대가를 공급자의 과세표준에서 가르는 규칙이 없고, "별도 지급"이라는 판단이 곧 결론이다.
-/

end I1

end VJK.VAT.TaxBase.Cases.C89Nu3267
