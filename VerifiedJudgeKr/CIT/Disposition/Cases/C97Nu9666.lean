import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1999-09-17 선고 97누9666 (법인세부과처분취소등)

원문: precedent-kr `세무/대법원/대법원_1999-09-17_97누9666.md` (sha256 `52cbaab6b20817ec…`).
문장 대장: `docs/cit67/ledger/97누9666.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C97Nu9666

namespace I1

/-!
## 쟁점 97누9666-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s17] 원문: "변경된 처분사유에 관하여 심리하여 이 사건 처분이 그대로 유지될 수 있는지의 여부를 판단하였어야 할 것이다"

**미증명** (court_undetermined): 대표이사 소외 1의 이자 상당 이익이 근로소득으로 현실귀속되었는지 심리하라고 파기환송했다.
-/

end I1

namespace I2

/-!
## 쟁점 97누9666-2 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 위법하다고 보았다
[s13] 원문: "기타소득에 해당한다고 볼 수 없다"

**미증명** (no_facts): 빠진 사실: 소외 2·3과 친족 등이 가진 원고 주식의 지분 합계(시행령 제111조의 50% 이상 출자 여부). 판결은 '볼 아무런 자료가 없다'고만 한다. '특수관계가 아니다'를 그대로 전제로 받으면 조문에서 나올 것을 전제로 받게 된다.
-/

end I2

end VJK.CIT.Disposition.Cases.C97Nu9666
