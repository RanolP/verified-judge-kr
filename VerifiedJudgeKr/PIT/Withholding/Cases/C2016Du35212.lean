import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2019-12-24 선고 2016두35212 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-12-24_2016두35212.md` (sha256 `3ca2c466fdac0aa1…`).
문장 대장: `docs/pit127/ledger/2016두35212.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C2016Du35212

namespace I1

/-!
## 쟁점 2016두35212-1 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 위법하다
[s29] 원문: "이 사건 부과처분이 위법하다는 이유로 이를 취소한 원심의 결론은 정당하다"

**미증명** (rule_gap): 쟁점은 배당·이자를 받은 자가 조약상 수익적 소유자인지다. 법원 스스로 "제반 사정을 종합하여" 판단하는 것이 곧 다툼이어서, 그 판단을 전제로 받으면 결론을 받는 것이 된다. 규칙을 만들지 않았다.
-/

end I1

end VJK.PIT.Withholding.Cases.C2016Du35212
