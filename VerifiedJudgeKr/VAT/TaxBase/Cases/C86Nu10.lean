import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1986-07-08 선고 86누10 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-07-08_86누10.md` (sha256 `d1518b5ddbfddc09…`).
문장 대장: `docs/vat29/ledger/86누10.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C86Nu10

namespace I1

/-!
## 쟁점 86누10-1 — hold-out(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함된다
[s12] 원문: "이미 성립된 위의 조세채권에 어떤 영향을 미칠 수 없다"

**미증명** (rule_gap): 공급시기에 조세채무가 성립한 뒤 소송상 화해로 대금이 감액되어도 과세표준을 줄이지 않는다는 규칙이 없다. 에누리 갈래(reducedByLaterEvent)는 화해 시점의 과세기간이 필요한데 판결문은 "그 후"라고만 한다.
-/

end I1

end VJK.VAT.TaxBase.Cases.C86Nu10
