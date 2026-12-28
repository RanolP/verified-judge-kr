import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 2008-08-21 선고 2008두5414 (산업기능요원복무만료처분취소등)

원문: precedent-kr `일반행정/대법원/대법원_2008-08-21_2008두5414.md` (sha256 `f3279510fcfc73ef…`).
문장 대장: `docs/mil88/ledger/2008두5414.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2008Du5414

namespace I1

/-!
## 쟁점 2008두5414-1 — 보정용

법원의 결론: 처분의 사유나 면제 연령에 관한 행정청의 판단이 맞다
[s10] 원문: "원심의 판단은 위 규정의 취지와 기록에 비추어 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 출근만으로는 부족하고 실질적으로 일해야 종사한 것이라는 평가가 다툰 점 그 자체다. 이를 전제로 받으면 순환이고, 근무 실태에서 끌어내는 규칙은 없다.
-/

end I1

namespace I2

/-!
## 쟁점 2008두5414-2 — 보정용

법원의 결론: 처분의 사유나 면제 연령에 관한 행정청의 판단이 맞다
[s15] 원문: "복무만료처분 및 산업기능요원편입처분을 취소할 수 있다고 판단한 것은 정당하고"

**미증명** (rule_gap): 복무만료처분 뒤에도 36세 전까지 취소할 수 있다는 법리를 규칙에 두지 않았다. 전제인 해당 분야 미종사가 앞 쟁점에서 다툰 평가이고, 출생일과 처분일이 이 판결문에 없다.
-/

end I2

end VJK.Admin.MilitaryService.Cases.C2008Du5414
