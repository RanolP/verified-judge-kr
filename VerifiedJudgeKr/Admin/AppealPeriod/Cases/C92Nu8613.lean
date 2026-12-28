import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1993-03-23 선고 92누8613 (도시계획처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1993-03-23_92누8613.md` (sha256 `8078ed199ac36d8d…`).
문장 대장: `docs/admappeal27/ledger/92누8613.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C92Nu8613

namespace I1

/-!
## 쟁점 92누8613-1 — 보정용

법원의 결론: 심판청구가 청구기간을 지나 부적법하다
[s9] 원문: "위 주장과 같은 사유만으로는 정당한 사유가 있는 경우에 해당한다고 볼 수 없다"

**미증명** (no_facts): 처분일과 심판청구일이 판결문에 없어 기간 경과를 날짜로 보일 수 없다. 개별 통지를 받지 못한 것이 정당한 사유가 아니라는 판단은 다툰 점의 결론이어서 받으면 순환이다.
-/

end I1

end VJK.Admin.AppealPeriod.Cases.C92Nu8613
