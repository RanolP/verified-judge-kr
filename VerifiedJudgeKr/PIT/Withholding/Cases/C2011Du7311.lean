import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2013-07-11 선고 2011두7311 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-07-11_2011두7311.md` (sha256 `8e6dd447d22a34a5…`).
문장 대장: `docs/pit127/ledger/2011두7311.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C2011Du7311

namespace I2

/-!
## 쟁점 2011두7311-2 — 보정용

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s31] 원문: "원심의 위와 같은 판단은 앞서 본 법리에 기초한 것으로서"

**미증명** (rule_gap): 쟁점은 명목회사(도관)를 부인하고 실질귀속자를 누구로 볼지다. 지배·관리 능력과 조세회피 목적의 종합 판단이 곧 다툼이어서, 그 판단을 전제로 받으면 결론을 받는 것이 된다. 규칙을 만들지 않았다.
-/

end I2

namespace I3

/-!
## 쟁점 2011두7311-3 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s43] 원문: "필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 처분사유 추가(수령자 변경)는 허용된다고 했으나, 소외 11 회사가 외국법인에 해당하는지를 가리라며 파기환송해 처분의 당부를 정하지 않았다.
-/

end I3

end VJK.PIT.Withholding.Cases.C2011Du7311
