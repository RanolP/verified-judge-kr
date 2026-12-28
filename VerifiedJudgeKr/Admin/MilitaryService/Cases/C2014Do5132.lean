import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 2014-06-26 선고 2014도5132 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_2014-06-26_2014도5132.md` (sha256 `364f522f15393a8d…`).
문장 대장: `docs/mil88/ledger/2014도5132.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2014Do5132

namespace I1

/-!
## 쟁점 2014도5132-1 — 보정용

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s22] 원문: "피고인의 책임으로 돌릴 수 없는 사유로서 병역법 제89조의2 제1호에 정한 ‘정당한 사유’에 해당한다고 할 것이다"

**미증명** (rule_gap): 이 쟁점에서 다툰 것이 바로 정당한 사유의 유무다. 그에 대한 법원의 평가를 전제로 받으면 순환이므로 받지 않았다. 우울장애의 경과·가족력·감정 결과가 자세히 인정되었으나 이 사실들에서 평가를 끌어내는 규칙이 없다.
-/

end I1

end VJK.Admin.MilitaryService.Cases.C2014Do5132
