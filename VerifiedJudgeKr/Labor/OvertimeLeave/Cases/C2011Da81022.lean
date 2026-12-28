import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2013-01-24 선고 2011다81022 (야간근무수당등 임금)

원문: precedent-kr `민사/대법원/대법원_2013-01-24_2011다81022.md` (sha256 `7fbfe6cf6c6344d7…`).
문장 대장: `docs/overt56/ledger/2011다81022.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2011Da81022

namespace I1

/-!
## 쟁점 2011다81022-1 — 보정용

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s10] 원문: "모두 정기적·일률적으로 지급되는 고정적인 임금에 속하는 것이 아니어서 통상임금에 포함되지 않는다고 판단한 것은 수긍할 수 있고"

**미증명** (no_facts): 대법원은 "원심이 그 판시와 같은 이유로"라고만 하고 각 수당의 지급 대상·주기·조건을 적지 않았다(s10). 결론 구절을 정기성·일률성·고정성의 부정으로 받으면 순환이다. s12의 "2004. 12.부터 2007. 10.까지"는 원고 1, 원고 3에게 제수당을 지급해 온 기간이고 근로 제공 기간이라고 하지 않으며, 원고 2의 기간은 없어 workFirst·workLast로 옮기지 않았다.
-/

end I1

end VJK.Labor.OvertimeLeave.Cases.C2011Da81022
