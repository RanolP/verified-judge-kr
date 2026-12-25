import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1988-09-13 선고 87누181 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-09-13_87누181.md` (sha256 `59deb0b3d7cd60e6…`).
문장 대장: `docs/vat29/ledger/87누181.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C87Nu181

namespace I1

/-!
## 쟁점 87누181-1 — hold-out(사후 검증)

법원의 결론: 그 산정 방법은 위법하다
[s12] 원문: "정상적인 거래에 의하여 형성되는 가격이라고 볼 수 없다고 판시한 것은 정당하고"

**미증명** (no_facts): 빠진 사실: 과세관청이 따른 국세청 예규 산식의 내용. 판결문에 산식이 적혀 있지 않아 buildingRentFormula인지 다른 방법인지 정할 수 없다.
-/

end I1

end VJK.VAT.TaxBase.Cases.C87Nu181
