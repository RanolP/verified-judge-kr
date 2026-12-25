import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1993-06-08 선고 92누12483 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-06-08_92누12483.md` (sha256 `799a552421c7dcce…`).
문장 대장: `docs/nts15/ledger/92누12483.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C92Nu12483

namespace I1

/-!
## 쟁점 92누12483-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s15] 원문: "이를 가지고 신의성실의 원칙에 위배된 것이라고 볼 수 없다"

**미증명** (other): [순환] 이 판결의 s15 판단이 later_contest 규칙의 출처다. 자기 사건의 결론을 법리 모양으로 옮겨 증명하지 않는다.
-/

end I1

end VJK.NTS.GoodFaith.Cases.C92Nu12483
