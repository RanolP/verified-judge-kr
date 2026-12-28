import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 1965-10-21 선고 65도564 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_1965-10-21_65도564.md` (sha256 `eb429b79b7a1a9c9…`).
문장 대장: `docs/mil88/ledger/65도564.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C65Do564

namespace I1

/-!
## 쟁점 65도564-1 — 보정용

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s16] 원문: "원심이 본건 공소사실에 관하여 피고인이 무죄라고 판단하였음은 정당하다"

**미증명** (rule_gap): 명령수령인에게 전달되었더라도 본인이 입영명령을 몰랐다면 고의가 없다는 가정적 판단이다. 몰랐다는 사실은 "모르고 있었다면"이라는 가정으로만 적혔고, 규칙에는 고의 요건을 따로 두지 않았다.
-/

end I1

end VJK.Admin.MilitaryService.Cases.C65Do564
