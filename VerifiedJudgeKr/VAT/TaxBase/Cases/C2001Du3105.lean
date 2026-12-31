import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2003-01-10 선고 2001두3105 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-01-10_2001두3105.md` (sha256 `74a1e71f8a0e6ce8…`).
문장 대장: `docs/vat29/ledger/2001두3105.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2001Du3105

namespace I2

/-!
## 쟁점 2001두3105-2 — 보정용

법원의 결론: 그 금액은 과세표준에 포함된다
[s12] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (rule_gap): [규칙 추가 검토에서 내림] 이 사실 형태에 대한 일반 법리가 판결문에 따로 없고, 규칙 갈래를 만들면 이 판결의 결론을 그대로 옮긴 것이 된다. 공공요금 납부 대행의 예외(96누13, 2007두9778)가 닿지 않는다는 것에서 '대가관계에 있다'가 나오지는 않고, 두 판결 모두 공급자 자신이 낼 부담금을 말하지 않는다. 공급자에게 지운 부담금을 덧붙여 받은 것이 대가인지를 정한 조문 규칙도 없다.
-/

end I2

end VJK.VAT.TaxBase.Cases.C2001Du3105
