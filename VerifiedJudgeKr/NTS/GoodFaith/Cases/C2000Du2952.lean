import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2001-06-15 선고 2000두2952 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-06-15_2000두2952.md` (sha256 `589de61f8cfb7f86…`).
문장 대장: `docs/nts15/ledger/2000두2952.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2000Du2952

namespace I1

/-!
## 쟁점 2000두2952-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s21] 원문: "피고의 신의칙 위반에 관한 주장을 받아들이지 아니한 원심은 정당하여"

**미증명** (rule_gap): 납세자의 모순 행태로 다툰 것이 재심의 소 제기와 소송상 주장 변경이다. 주장 변경만으로는 안 된다는 부분은 later_contest로 다루지만, "재심의 소 제기는 그 자체만으로는 신의칙 위반이 아니다"(s9)라는 법리는 규칙에 없다. 한 판결에만 쓰일 행위 종류는 만들지 않았다.
-/

end I1

end VJK.NTS.GoodFaith.Cases.C2000Du2952
