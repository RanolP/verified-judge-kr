import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1991-11-22 선고 91다22131 (임시주주총회결의무효확인)

원문: precedent-kr `민사/대법원/대법원_1991-11-22_91다22131.md` (sha256 `9279d91a46305a34…`).
문장 대장: `docs/shmeet376/ledger/91다22131.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C91Da22131

namespace I1

/-!
## 쟁점 91다22131-1 — hold-out(사후 검증)

법원의 결론: 결의를 다투는 소가 부적법하거나 기간이 지났다
[s11] 원문: "결국 원고로서는 이 사건 각 결의의 무효확인을 구할 법률상 이익이 없다고 하지 않을 수 없다."

**미증명** (rule_gap): 법원의 해산판결로 해산되고 법원이 청산인을 선임하면 해산 전 임원 해임·선임 결의의 무효확인을 구할 이익이 없다는 법리가 규칙에 없다. NoInterest는 새 결의로 후임이 선임된 경우만 다룬다.
-/

end I1

end VJK.Civil.ShareholderMeeting.Cases.C91Da22131
