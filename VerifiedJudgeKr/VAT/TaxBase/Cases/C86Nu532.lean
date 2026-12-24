import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1987-03-10 선고 86누532 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-03-10_86누532.md` (sha256 `fedfa06dcb82888d…`).
문장 대장: `docs/vat29/ledger/86누532.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C86Nu532

namespace I1

/-!
## 쟁점 86누532-1 — hold-out(사후 검증)

법원의 결론: 그 산정 방법은 위법하다
[s8] 원문: "과세처분을 위법이라고 판시한 원심의 조치는 정당하고"

**미증명** (no_facts): 빠진 사실: 국세청예규(1984.12.20, 부가 1265-15018) 산식의 내용. 판결문에 산식이 적혀 있지 않아 buildingRentFormula인지 다른 방법인지 정할 수 없다.
-/

end I1

end VJK.VAT.TaxBase.Cases.C86Nu532
