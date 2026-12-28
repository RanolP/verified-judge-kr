import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2003-06-13 선고 2003두1097 (부당노동행위구제재심판정취소)

원문: precedent-kr `일반행정/대법원/대법원_2003-06-13_2003두1097.md` (sha256 `0115c626ff74e763…`).
문장 대장: `docs/cba32/ledger/2003두1097.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2003Du1097

namespace I1

/-!
## 쟁점 2003두1097-1 — 검증용(사후 검증)

법원의 결론: 직장폐쇄가 정당하지 않다
[s9] 원문: "선제적, 공격적 직장폐쇄에 해당하므로 그 정당성이 인정될 수 없다 할 것이다"

**미증명** (other): 순환: 법원은 직장폐쇄가 쟁의행위 개시 전에 이미 행해졌다는 점과 공격적 직장폐쇄라는 점 두 가지로 정당성을 부정했는데, 쟁의행위의 개시시기와 직장폐쇄의 정당성이 모두 상고이유로 다툰 점이다(s10). 그래서 lockoutAfterStrike = some false를 전제로 받지 않았다. 날짜로 끌어내려 해도 쟁의행위를 개시한 날을 말하는 구절이 없고, 2000. 8. 15.의 정문 폐쇄와 8. 16.의 부분직장폐쇄신고 가운데 어느 날을 직장폐쇄일로 보았는지도 적혀 있지 않다.
-/

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2003Du1097
