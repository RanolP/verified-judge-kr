import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 수원지방법원 2005-08-31 선고 2005노2503 (병역법위반)

원문: precedent-kr `형사/하급심/수원지방법원_2005-08-31_2005노2503.md` (sha256 `61bb229ea40e1e47…`).
문장 대장: `docs/mil88/ledger/2005노2503.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2005No2503

namespace I1

/-!
## 쟁점 2005노2503-1 — 검증용(사후 검증)

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s31] 원문: "무죄를 선고하여야 할 것인바, 위와 같은 취지에서 한 원심의 판단은 정당하고"

**미증명** (rule_conflict): 이 판결은 복무이탈죄를 즉시범으로 보아 공소시효가 완성되었다고 했다. 규칙은 이를 파기한 대법원 2005도7032의 법리(전체가 하나의 죄, 마지막 이탈부터 시효 진행)를 따르므로 반대 결론이 된다.
-/

end I1

end VJK.Admin.MilitaryService.Cases.C2005No2503
