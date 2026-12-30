import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1993-03-26 선고 92다32876 (주주총회결의부존재확인등)

원문: precedent-kr `민사/대법원/대법원_1993-03-26_92다32876.md` (sha256 `ac4383a4e9675083…`).
문장 대장: `docs/shmeet376/ledger/92다32876.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C92Da32876

namespace I1

/-!
## 쟁점 92다32876-1 — hold-out(사후 검증)

법원의 결론: 결의를 다투는 소가 부적법하거나 기간이 지났다
[s9] 원문: "위 피고 회사에 대한 원고의 소는 더 나아가 살필 것도 없이 그 확인의 이익이 없어 부적법하다고 하였다"

**미증명** (rule_gap): 총회가 소집된 바 없고 의사록 등 결의의 외관도 없으면 부존재확인을 구할 이익이 없다는 법리가 규칙에 없다. NoInterest는 후임 임원이 선임된 경우만 다룬다.
-/

end I1

end VJK.Civil.ShareholderMeeting.Cases.C92Da32876
