import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1996-02-09 선고 95누16844 (이주자택지공급대상제외처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1996-02-09_95누16844.md` (sha256 `25f43c5bcbb277de…`).
문장 대장: `docs/admappeal27/ledger/95누16844.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C95Nu16844

namespace I1

/-!
## 쟁점 95누16844-1 — 검증용(사후 검증)

법원의 결론: 심판청구가 청구기간을 지나 부적법하다
[s8] 원문: "그 기간을 경과하여 제기한 행정심판청구는 부적법한 것이라고 할 것인바 ( 대법원 1995. 4. 14. 선고 94누11934 판결 참조), 이와 같은 취지의 원심판단은 정당하고"

**미증명** (no_facts): 택지개발촉진법이 있은 날부터 3월로 정했으면 불고지여도 3월 안에 청구해야 한다는 법리는 규칙(actedMonths)에 있으나, 처분일과 청구일이 판결문에 없다.
-/

end I1

end VJK.Admin.AppealPeriod.Cases.C95Nu16844
