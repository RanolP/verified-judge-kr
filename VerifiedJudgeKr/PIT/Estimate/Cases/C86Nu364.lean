import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 1986-07-22 선고 86누364 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-07-22_86누364.md` (sha256 `8b14bc349d42009f…`).
문장 대장: `docs/pit80/ledger/86누364.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C86Nu364

namespace I1

/-!
## 쟁점 86누364-1 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s9] 원문: "따라서 이를 근거로 원고의 양도소득이 100만원외에 더 있다고 인정하여 이 사건 과세처분을 한 것은 위법하다고 판단하였는 바"

**미증명** (rule_gap): 작성 주체를 알 수 없고 기준 시점이 다른 전산정보로 가액을 추계한 것이 합리적이지 않다는 일반 법리 문장이 없다. "합리성이 없다"를 전제로 받으면 결론을 되풀이한다.
-/

end I1

end VJK.PIT.Estimate.Cases.C86Nu364
