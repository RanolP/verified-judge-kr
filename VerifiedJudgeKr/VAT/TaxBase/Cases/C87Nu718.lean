import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1987-11-10 선고 87누718 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-11-10_87누718.md` (sha256 `c926062cf3a4556a…`).
문장 대장: `docs/vat29/ledger/87누718.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C87Nu718

namespace I1

/-!
## 쟁점 87누718-1 — hold-out(사후 검증)

법원의 결론: 그 산정 방법은 위법하다
[s13] 원문: "위법이라고 판시한 원심의 조치는 정당하고"

**미증명** (no_facts): 빠진 사실: 과세관청이 따른 국세청 예규 산식의 내용. 판결문에 산식이 적혀 있지 않아 buildingRentFormula인지 다른 방법인지 정할 수 없다.
-/

end I1

end VJK.VAT.TaxBase.Cases.C87Nu718
