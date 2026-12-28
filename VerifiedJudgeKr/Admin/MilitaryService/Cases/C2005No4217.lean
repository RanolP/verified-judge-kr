import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대구지방법원 2006-04-04 선고 2005노4217 (병역법위반)

원문: precedent-kr `형사/하급심/대구지방법원_2006-04-04_2005노4217.md` (sha256 `5edafe2c748e3b66…`).
문장 대장: `docs/mil88/ledger/2005노4217.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2005No4217

namespace I1

/-!
## 쟁점 2005노4217-1 — 검증용(사후 검증)

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s46] 원문: "그렇게 오인한 것에 정당한 이유가 있다고 보아야 할 것이므로"

**미증명** (rule_gap): 복무기관의 공식 지시를 믿은 법률의 착오(형법 제16조)로 무죄라고 했다. 규칙의 착오 항목은 입영 연기에 관한 77도1680만 담고 있고, 오인에 정당한 이유가 있는지는 다툰 평가다.
-/

end I1

end VJK.Admin.MilitaryService.Cases.C2005No4217
