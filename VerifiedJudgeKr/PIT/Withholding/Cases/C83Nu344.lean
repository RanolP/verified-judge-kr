import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 1983-09-27 선고 83누344 (이자소득세등부과처분)

원문: precedent-kr `세무/대법원/대법원_1983-09-27_83누344.md` (sha256 `af5b7e58579bd69f…`).
문장 대장: `docs/pit127/ledger/83누344.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C83Nu344

namespace I1

/-!
## 쟁점 83누344-1 — hold-out(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 위법하다
[s9] 원문: "원심의 위 인정판단은 정당하고"

**미증명** (rule_gap): 법원은 원고가 이자를 지급했다고 인정할 증거가 없다는 이유(지급 사실의 증명 부족)로 처분을 위법하다고 보았다(s9). 증거 없음을 "지급하지 않았다"로 바꿀 수 없고, 지급 사실의 증명책임을 적은 일반 법리가 판결에 없어 규칙을 두지 않았다.
-/

end I1

end VJK.PIT.Withholding.Cases.C83Nu344
