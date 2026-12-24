import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 1997-08-22 선고 96누15404 (가산세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-08-22_96누15404.md` (sha256 `f72c224e52bf5a8a…`).
문장 대장: `docs/nts48/ledger/96누15404.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C96Nu15404

namespace I2

/-!
## 쟁점 96누15404-2 — hold-out(사후 검증)

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s13] 원문: "증여세 신고불성실가산세 및 납부불성실가산세를 과할 수 없는 정당한 사유가 있다고 볼 수 없다"

**미증명** (no_facts): 다툼: 담당 공무원이 작성한 상속세 신고납부서를 믿고 증여세를 신고하지 않은 것이 정당한 사유인가. 빠진 것: 법리는 이 판결 s13에 있으나, 공무원의 설명이 관계 법령에 어긋남이 명백하다는 적용 문장이 없고, 안내를 받았다는 사실도 "하였다 하더라도"의 가정으로만 적혀 있다.
-/

end I2

end VJK.NTS.Penalty.Cases.C96Nu15404
