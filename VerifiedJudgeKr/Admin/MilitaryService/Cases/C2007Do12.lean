import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 2007-05-31 선고 2007도12 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_2007-05-31_2007도12.md` (sha256 `02342a08cb50a27e…`).
문장 대장: `docs/mil88/ledger/2007도12.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2007Do12

namespace I1

/-!
## 쟁점 2007도12-1 — 보정용

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s7] 원문: "‘정당한 사유’에 해당한다고 할 것이고"

**미증명** (rule_gap): 이 쟁점에서 다툰 것이 바로 정당한 사유의 유무다. 그에 대한 법원의 평가를 전제로 받으면 순환이므로 받지 않았다. 정신지체 진단, 부적응, 병무청장의 면제 판정이 인정되었으나 이 사실들에서 "책임으로 돌릴 수 없는 사유"를 끌어내는 규칙이 없다. 제88조의 신고한 질병 규칙은 복무이탈에 넓히지 않았다.
-/

end I1

end VJK.Admin.MilitaryService.Cases.C2007Do12
