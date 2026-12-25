import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 2004-09-03 선고 2003두8180 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-09-03_2003두8180.md` (sha256 `bb996ae41e5b30e2…`).
문장 대장: `docs/nts22/ledger/2003두8180.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C2003Du8180

namespace I1

/-!
## 쟁점 2003두8180-1 — 보정용

법원의 결론: 납세자의 주장을 배척한다
[s8] 원문: "원심의 사실인정과 판단은 위와 같은 법리에 따른 것으로 정당하고"

**미증명** (no_facts): 이 판결문은 일반 법리(s7)와 원심 수긍(s8)만 적고 사건의 사실을 적지 않았다. 빠진 사실: 원고가 양도소득세 과세표준과 세액을 신고한 사실, 납세고지의 세액이 신고 세액과 같고 경정이 없는 사실, 양도일(2000. 1. 1. 이후). 규칙에도 신고 후 고지를 징수처분으로 보는 규칙이 없다(ledger_gaps.txt).
-/

end I1

end VJK.NTS.Correction.Cases.C2003Du8180
