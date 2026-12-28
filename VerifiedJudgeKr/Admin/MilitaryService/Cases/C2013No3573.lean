import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 인천지방법원 2014-04-18 선고 2013노3573 (병역법위반)

원문: precedent-kr `형사/하급심/인천지방법원_2014-04-18_2013노3573.md` (sha256 `f3a67a15015d2b32…`).
문장 대장: `docs/mil88/ledger/2013노3573.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2013No3573

namespace I1

/-!
## 쟁점 2013노3573-1 — 검증용(사후 검증)

법원의 결론: 죄가 성립한다고 보았거나 내세운 사정을 정당한 사유로 받아들이지 않았다
[s22] 원문: "피고인이 정당한 사유 없이 13일간 공익근무요원의 복무에서 이탈한 사실이 인정된다"

**미증명** (rule_gap): 이 쟁점에서 다툰 것이 바로 정당한 사유의 유무다. 그에 대한 법원의 평가를 전제로 받으면 순환이므로 받지 않았다. 이 판결은 대법원 2014도5132에서 파기되었다.
-/

end I1

end VJK.Admin.MilitaryService.Cases.C2013No3573
