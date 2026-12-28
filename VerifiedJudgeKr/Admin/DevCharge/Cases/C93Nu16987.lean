import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1993-10-12 선고 93누16987 (개발부담금 부과처분무효확인)

원문: precedent-kr `일반행정/대법원/대법원_1993-10-12_93누16987.md` (sha256 `fedbcd9a50983eb3…`).
문장 대장: `docs/devcharge5/ledger/93누16987.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C93Nu16987

namespace I1

/-!
## 쟁점 93누16987-1 — 검증용(사후 검증)

법원의 결론: 그 쟁점의 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s8] 원문: "원고의 주장 자체가 이 사건 개발부담금 부과처분의 취소사유는 될 수 있을지언정 당연무효사유에는 해당하지 않는다"

**미증명** (court_undetermined): 법원은 원고가 납부 의무자인지를 정하지 않았다. 원고 주장대로 실질적 시행자를 오인했더라도 하자가 명백하지 않아 당연무효가 아니라고만 했다. 처분의 당연무효는 규칙이 다루지 않는다. 토지 소유자인 소외인 등이 원고 이름으로 허가를 받아 시행했다는 것은 원고의 주장이라 옮기지 않았다.
-/

end I1

end VJK.Admin.DevCharge.Cases.C93Nu16987
