import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1987-05-12 선고 86누863 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-05-12_86누863.md` (sha256 `e58103349d095640…`).
문장 대장: `docs/vat29/ledger/86누863.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C86Nu863

namespace I1

/-!
## 쟁점 86누863-1 — hold-out(사후 검증)

법원의 결론: 그 산정 방법은 위법하다
[s17] 원문: "이 사건 부과처분이 위법하다고 판단한 조치는 정당하고"

**미증명** (other): 건물 총임대료에 시가표준액 비율을 곱하는 산식이 토지 임대료를 구하는 합리적 방법인지가 다툼이고, 규칙의 buildingRentFormula 갈래(법리 rentFormula)는 이 판결이 선언한 것이다. 같은 판결 증명에 쓰면 순환이다. 뒤 판결(86누510, 86누801, 87누628)에는 선례로 쓴다.
-/

end I1

end VJK.VAT.TaxBase.Cases.C86Nu863
