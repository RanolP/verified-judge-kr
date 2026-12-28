import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 인천지방법원 2020-05-29 선고 2019노3428 (병역법위반)

원문: precedent-kr `형사/하급심/인천지방법원_2020-05-29_2019노3428.md` (sha256 `43f27f214f548e04…`).
문장 대장: `docs/mil88/ledger/2019노3428.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2019No3428

namespace I1

/-!
## 쟁점 2019노3428-1 — 검증용(사후 검증)

법원의 결론: 죄가 성립한다고 보았거나 내세운 사정을 정당한 사유로 받아들이지 않았다
[s21] 원문: "원심의 판단은 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 이 쟁점에서 다툰 것이 바로 정당한 사유의 유무다. 그에 대한 법원의 평가를 전제로 받으면 순환이므로 받지 않았다. 진정한 양심이 아니라는 평가만 있고 근거 사실은 "그 판시와 같은 사정"으로만 적혀 있다.
-/

end I1

end VJK.Admin.MilitaryService.Cases.C2019No3428
