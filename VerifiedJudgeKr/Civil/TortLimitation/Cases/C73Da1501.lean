import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1974-01-15 선고 73다1501 (손해배상)

원문: precedent-kr `민사/대법원/대법원_1974-01-15_73다1501.md` (sha256 `310f94619b70202f…`).
문장 대장: `docs/tort766/ledger/73다1501.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C73Da1501

namespace I2

/-!
## 쟁점 73다1501-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s11] 원문: "원고의 이 사건 청구권이 이미 시효로 인하여 소멸하였다고 한 원심판단에 아무런 영향을 줄 수 없음이 명백하다"

**미증명** (no_facts): 소 제기일(권리행사일)을 말하는 구절이 없다. 안 날도 정해지지 않는다: s17은 원고가 1967. 9. 20.(늦어도 1968. 6. 12.)에 '손해가 생기게 되었다는 것'을 알았다고 할 뿐이고, s19는 원심이 '피고가 손해배상 채무자라는 것을 안 때'를 기준으로 기간을 셌다고 하면서 그 날짜를 적지 않았다. 그래서 '손해 및 가해자를 안 날'(knewOn)로 옮길 날짜가 없다.
-/

end I2

end VJK.Civil.TortLimitation.Cases.C73Da1501
