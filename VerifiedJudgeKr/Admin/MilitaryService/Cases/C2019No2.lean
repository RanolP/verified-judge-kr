import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 창원지방법원 2019-11-07 선고 2019노2 (병역법위반)

원문: precedent-kr `형사/하급심/창원지방법원_2019-11-07_2019노2.md` (sha256 `dcd8e7c09eba3207…`).
문장 대장: `docs/mil88/ledger/2019노2.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2019No2

namespace I1

/-!
## 쟁점 2019노2-1 — 검증용(사후 검증)

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s28] 원문: "병역법 제88조 제1항이 정한 정당한 사유에 해당하는 것으로 보이고"

**미증명** (rule_gap): 이 쟁점에서 다툰 것이 바로 정당한 사유의 유무다. 그에 대한 법원의 평가를 전제로 받으면 순환이므로 받지 않았다. 진정한 양심인지는 규칙이 정하지 않는다. 이 판결은 대법원 2019도17322에서 파기되었다.
-/

end I1

end VJK.Admin.MilitaryService.Cases.C2019No2
