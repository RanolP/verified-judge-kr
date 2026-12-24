import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 2013-04-26 선고 2012두27954 (소득금액변동통지처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-04-26_2012두27954.md` (sha256 `36bd2b9c30dff385…`).
문장 대장: `docs/nts22/ledger/2012두27954.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C2012Du27954

namespace I2

/-!
## 쟁점 2012두27954-2 — 보정용

법원의 결론: 납세자의 주장을 배척한다
[s14] 원문: "같은 취지의 원심판단은 정당하고"

**미증명** (no_facts): 일반 법리(s13: 귀속자는 법인에 대한 소득금액변동통지의 취소를 구할 법률상 이익이 없다)와 수긍(s14)만 있다. 빠진 사실: 원고가 그 통지에 적힌 소득의 귀속자라는 사실. 판결문은 통지를 받은 것이 소외 회사라는 것(s10)만 적었다. 법률상 이익을 판단하는 규칙도 없다(ledger_gaps.txt).
-/

end I2

end VJK.NTS.Correction.Cases.C2012Du27954
