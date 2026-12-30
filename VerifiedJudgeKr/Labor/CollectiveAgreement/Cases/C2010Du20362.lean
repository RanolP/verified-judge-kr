import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2013-02-15 선고 2010두20362 (부당해고및부당정직구제재심판정취소)

원문: precedent-kr `일반행정/대법원/대법원_2013-02-15_2010두20362.md` (sha256 `6228f2e3d7db4ec1…`).
문장 대장: `docs/cba32/ledger/2010두20362.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2010Du20362

namespace I1

/-!
## 쟁점 2010두20362-1 — 검증용(사후 검증)

법원의 결론: 쟁의행위가 찬반투표·조정 절차에서 정당성을 잃지 않는다
[s17] 원문: "이 사건 쟁의행위에 절차적 위법은 없으며"

**미증명** (rule_gap): 다툰 점은 정당한 쟁의절차가 진행되던 중 부가된 특별단체교섭안건에 관하여 별도의 찬반투표 등 절차가 필요한지이다. 규칙은 쟁의사항의 부가를 다루지 않는다. 처음 절차에 관해서는 "적법한 절차에 따라 개시되었고"라는 평가만 있고 투표 결과, 조정, 쟁의행위 시작일의 사실이 없다. "찬반투표가 없었다고 하더라도"는 부가된 안건에 관한 가정적 표현이라 voteHeld로 옮기지 않았다.
-/

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2010Du20362
