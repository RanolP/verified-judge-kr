import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 부산지방법원 2001-04-12 선고 2001노16 (병역법위반)

원문: precedent-kr `형사/하급심/부산지방법원_2001-04-12_2001노16.md` (sha256 `3372916ba6c4d47d…`).
문장 대장: `docs/mil88/ledger/2001노16.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2001No16

namespace I1

/-!
## 쟁점 2001노16-1 — 검증용(사후 검증)

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s32] 원문: "피고인이 2000. 7. 3. 정당한 사유 없이 출근하지 아니함으로써 복무를 이탈하였다고 보기는 어렵다"

**미증명** (rule_gap): 이 쟁점에서 다툰 것이 바로 정당한 사유의 유무다. 그에 대한 법원의 평가를 전제로 받으면 순환이므로 받지 않았다. 앞의 7일은 인정되고 여덟째 날의 식중독 결근이 이탈인지가 쟁점이다. 병가를 받을 수 있었던 사정에서 평가를 끌어내는 규칙이 없다.
-/

end I1

end VJK.Admin.MilitaryService.Cases.C2001No16
