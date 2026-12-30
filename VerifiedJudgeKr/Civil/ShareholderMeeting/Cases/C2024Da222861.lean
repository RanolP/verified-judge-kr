import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2024-07-11 선고 2024다222861 (회사에관한소송[주주가 회사를 상대로 이사 보수결의의 취소를 구하는 사건])

원문: precedent-kr `민사/대법원/대법원_2024-07-11_2024다222861.md` (sha256 `bdd23b21f76ceb9c…`).
문장 대장: `docs/shmeet376/ledger/2024다222861.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2024Da222861

namespace I1

/-!
## 쟁점 2024다222861-1 — 검증용(사후 검증)

법원의 결론: 결의를 다투는 소가 부적법하거나 기간이 지났다
[s10] 원문: "원고가 이 사건 각 보수 지급 결의의 취소를 구할 소의 이익이 없게 되었다"

**미증명** (rule_gap): NoInterest는 임원 선임 결의(임원이 모두 물러나고 후임이 선임됨)만 다룬다. 하자 있는 종전 결의를 새 총회가 추인·재결의하면 종전 결의를 다툴 소의 이익이 없다는 법리(2017다260902)가 규칙에 없다.
-/

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2024Da222861
