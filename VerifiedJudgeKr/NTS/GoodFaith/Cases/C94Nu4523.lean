import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1994-10-28 선고 94누4523 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-10-28_94누4523.md` (sha256 `d902ae74b80db519…`).
문장 대장: `docs/nts15/ledger/94누4523.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C94Nu4523

namespace I1

/-!
## 쟁점 94누4523-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s12] 원문: "신의성실의 원칙을 위배한 것이라고 할 수 없고"

**미증명** (no_facts): 양도소득세 결정은 "가사 원고 주장과 같이"(s12)라는 가정이고 피고가 사업성을 몰랐다는 인정 구절이 없다. 또 이 판결이 unaware_assessment 규칙의 출처다.
-/

end I1

end VJK.NTS.GoodFaith.Cases.C94Nu4523
