import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2003-09-23 선고 2002두1922 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-09-23_2002두1922.md` (sha256 `5ab5c28cfc896fc3…`).
문장 대장: `docs/vat29/ledger/2002두1922.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2002Du1922

namespace I2

/-!
## 쟁점 2002두1922-2 — 보정용

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s16] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (other): 다툼이 '부당하게 낮은 대가'인지 하나다. 그 평가(unfairlyLow)를 전제로 받으면 곧 결론이어서 받지 않는다. 할인율 10%, 급유량 50% 초과, 적정 이윤을 종합한 평가다.
-/

end I2

end VJK.VAT.TaxBase.Cases.C2002Du1922
