import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1986-06-24 선고 86누111 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-06-24_86누111.md` (sha256 `bc4cc94eecef307a…`).
문장 대장: `docs/pit88/ledger/86누111.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C86Nu111

namespace I1

/-!
## 쟁점 86누111-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s10] 원문: "원심의 위 조치는 정당"

**미증명** (rule_gap): 합자회사에 현물출자(법인 현물출자는 조문상 양도)한 뒤 퇴사하며 같은 토지를 돌려받은 "원상회복"을 나타낼 규칙이 없다. 원상회복이라는 말은 곧 결론이라 전제로 받지 않았다.
-/

end I1

end VJK.PIT.Transfer.Cases.C86Nu111
