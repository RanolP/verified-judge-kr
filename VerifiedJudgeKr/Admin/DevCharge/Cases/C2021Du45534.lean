import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2021-12-30 선고 2021두45534 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2021-12-30_2021두45534.md` (sha256 `55c2981d0b982cd3…`).
문장 대장: `docs/devcharge5/ledger/2021두45534.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2021Du45534

namespace I1

/-!
## 쟁점 2021두45534-1 — 보정용

법원의 결론: 처분의 상대방이 납부 의무자다
[s14] 원문: "그 승계 시까지 발생한 개발이익을 포함하여 산정한 개발부담금을 납부할 의무가 있다"

**미증명** (rule_gap): 순환: 일부 토지만 넘겨받고 용도를 바꾼 원고가 사업시행자의 지위를 승계했는지가 다툰 점이다. successor라는 지위를 받으면 그 결론을 전제로 받는 것이 된다. 허가 명의 이전과 건축 완료 사실에서 승계를 끌어내는 규칙이 없다.
-/

end I1

end VJK.Admin.DevCharge.Cases.C2021Du45534
