import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1992-11-10 선고 92누1629 (이주대책제외처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1992-11-10_92누1629.md` (sha256 `d5e9168b5ca6e1d7…`).
문장 대장: `docs/admappeal27/ledger/92누1629.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C92Nu1629

namespace I1

/-!
## 쟁점 92누1629-1 — 보정용

법원의 결론: 심판청구가 청구기간을 지나 부적법하다
[s15] 원문: "적법한 행정심판을 거치지 아니한 것이라 고본 원심의 판단은 정당한 것으로 수긍이 된다"

**미증명** (no_facts): 심판청구일, 처분일, 안 날이 판결문에 없다. 기간이 지났다는 원심 판단(s10)만 있다. 원고의 심판청구가 거부처분에 대한 의무이행심판이었다는 것도 법원이 사실로 인정한 구절이 없고 법리 문장(s14)과 상고이유의 인용에서 짐작될 뿐이다.
-/

end I1

end VJK.Admin.AppealPeriod.Cases.C92Nu1629
