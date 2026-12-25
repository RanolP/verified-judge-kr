import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2002-04-26 선고 2000두8875 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-04-26_2000두8875.md` (sha256 `db65565cc34fcd75…`).
문장 대장: `docs/vat29/ledger/2000두8875.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2000Du8875

namespace I1

/-!
## 쟁점 2000두8875-1 — 보정용

법원의 결론: 그 금액은 과세표준에 포함된다
[s8] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (rule_gap): 매출액의 25%를 영업주임에게 준 돈이 봉사료인지 종업원의 성과급인지가 다툼이다. 규칙의 봉사료 제외(TipExcluded)는 구분 기재·수입 미계상만 보고, 실질이 급여인지를 가르는 요건이 없다. 판결은 구분 기재가 있었다고 하면서도 종업원 지위라는 종합 평가로 봉사료가 아니라고 했다.
-/

end I1

end VJK.VAT.TaxBase.Cases.C2000Du8875
