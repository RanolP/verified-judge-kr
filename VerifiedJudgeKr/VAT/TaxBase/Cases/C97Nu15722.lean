import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1997-12-09 선고 97누15722 (부가가치세환급거절처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-12-09_97누15722.md` (sha256 `dcd5a9688b8754e0…`).
문장 대장: `docs/vat29/ledger/97누15722.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C97Nu15722

namespace I1

/-!
## 쟁점 97누15722-1 — hold-out(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s8] 원문: "과세표준에 포함되지 않는다고 판단하였는바, 원심의 위 판단은 당원의 판례"

**미증명** (no_facts): 빠진 사실: 연체료를 받은 공급의 날짜. 연체료 규칙은 1999-01-01 신설 조항 때문에 날짜에 따라 달라지는데 판결문에 날짜가 없다.
-/

end I1

end VJK.VAT.TaxBase.Cases.C97Nu15722
