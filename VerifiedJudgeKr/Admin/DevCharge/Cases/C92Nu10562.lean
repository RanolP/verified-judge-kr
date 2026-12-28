import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1994-04-12 선고 92누10562 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1994-04-12_92누10562.md` (sha256 `387c0e3bd554098e…`).
문장 대장: `docs/devcharge5/ledger/92누10562.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C92Nu10562

namespace I1

/-!
## 쟁점 92누10562-1 — 보정용

법원의 결론: 부과기간·예정통지 규정을 어겼다는 것만으로 위법하지 않다
[s9] 원문: "법 제14조 소정의 기간이 경과한 후에 개발부담금을 부과하더라도 이를 이유로 그 처분의 취소를 구할 수는 없으므로"

**미증명** (no_facts): 이 사건 처분이 제14조의 기간을 넘겨 부과됐다고 인정한 구절이 없다. s9는 기간이 경과한 후에 부과하더라도라는 가정으로만 말하고, 부과 종료 시점과 부과일도 적지 않았다. 그래서 lateUnder14의 출처가 없다.
-/

end I1

end VJK.Admin.DevCharge.Cases.C92Nu10562
