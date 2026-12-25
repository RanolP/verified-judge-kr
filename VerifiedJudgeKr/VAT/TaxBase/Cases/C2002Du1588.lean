import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2004-09-23 선고 2002두1588 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-09-23_2002두1588.md` (sha256 `030d18f671c50d86…`).
문장 대장: `docs/vat29/ledger/2002두1588.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2002Du1588

namespace I3

/-!
## 쟁점 2002두1588-3 — 보정용

법원의 결론: 그 금액은 과세표준에 포함된다
[s29] 원문: "위 매출차액에 대하여 영세율과세표준신고불성실가산세를 부과한 것이 적법하다고 판단한 것은 정당"

**미증명** (other): 다툼이 '부당하게 낮은 대가'인지 하나다. 그 평가(unfairlyLow)를 전제로 받으면 곧 결론이어서 받지 않는다. 세금계산서 관련 가산세 부분(파기)은 과세표준 쟁점이 아니다.
-/

end I3

namespace I6

/-!
## 쟁점 2002두1588-6 — 보정용

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s34] 원문: "원심의 위와 같은 인정과 판단은 수긍할 수 있고"

**미증명** (other): 다툼이 '부당하게 낮은 대가'인지 하나다. 그 평가(unfairlyLow)를 전제로 받으면 곧 결론이어서 받지 않는다. 원심은 같은 기간 다른 회사의 더 낮은 가격 사례 등으로 "현저하게 낮다고 보기에 부족"하다고 했다.
-/

end I6

end VJK.VAT.TaxBase.Cases.C2002Du1588
