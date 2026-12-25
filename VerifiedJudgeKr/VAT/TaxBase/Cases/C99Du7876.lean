import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2001-01-30 선고 99두7876 (부가가치세부과처분취소등)

원문: precedent-kr `세무/대법원/대법원_2001-01-30_99두7876.md` (sha256 `0817622d8f5e3fe5…`).
문장 대장: `docs/vat29/ledger/99두7876.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C99Du7876

namespace I1

/-!
## 쟁점 99두7876-1 — 보정용

법원의 결론: 그 산정 방법은 적법하다
[s9] 원문: "원심의 사실인정과 판단은 정당하고"

**미증명** (rule_gap): 감정평가액을 건물의 실지거래가액으로 볼 수 있는지(당시 영 제48조의2 제4항 제3호)의 문제인데, 감정가 우선 규칙이 없다. 구분 기재 여부도 판결문에 없다.
-/

end I1

end VJK.VAT.TaxBase.Cases.C99Du7876
