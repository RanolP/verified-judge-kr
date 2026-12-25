import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2020-06-25 선고 2017두72935 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2020-06-25_2017두72935.md` (sha256 `b1f70f95c318593e…`).
문장 대장: `docs/vat29/ledger/2017두72935.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2017Du72935

namespace I2

/-!
## 쟁점 2017두72935-2 — 검증용(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s31] 원문: "원심의 판단은 정당하다"

**미증명** (rule_gap): 받은 모집수수료 중 하위 고객(정켓)에게 반드시 지급해야 하는 롤링커미션 몫을 과세표준에서 빼는 규칙이 없다. 영세율·에누리 어느 근거인지 판결문이 밝히지 않는다.
-/

end I2

end VJK.VAT.TaxBase.Cases.C2017Du72935
