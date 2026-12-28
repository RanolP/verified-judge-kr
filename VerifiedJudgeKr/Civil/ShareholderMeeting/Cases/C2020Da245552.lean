import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2024-09-13 선고 2020다245552 (손해배상(기)[대표이사 해임을 이유로 손해배상을 구하는 사건])

원문: precedent-kr `민사/대법원/대법원_2024-09-13_2020다245552.md` (sha256 `ed192d2621523a40…`).
문장 대장: `docs/shmeet376/ledger/2020다245552.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2020Da245552

namespace I1

/-!
## 쟁점 2020다245552-1 — 검증용(사후 검증)

법원의 결론: 제385조 제1항 단서의 손해배상 책임이 없다
[s9] 원문: "정관으로 주주총회에서 대표이사를 선정할 것을 정하여 주주총회가 대표이사를 해임하는 경우에도 마찬가지다"

**미증명** (no_facts): 대표이사 해임에 제385조 제1항 단서가 유추적용되지 않는다는 결론은 removedFrom = .repOnly이면 ¬ RemovedInTerm w로 나온다. 그러나 그 값은 "이사 지위는 남았다"까지 뜻하는데, 판결문에는 원고가 대표이사에서만 해임되고 이사로 남았다는 인정사실이 없다("대표이사 해임을 이유로"는 청구의 내용이다).
-/

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2020Da245552
