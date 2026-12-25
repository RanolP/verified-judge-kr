import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1983-12-13 선고 82누451 (부가가치세과세처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-12-13_82누451.md` (sha256 `7de695fa0a246fba…`).
문장 대장: `docs/vat29/ledger/82누451.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C82Nu451

namespace I1

/-!
## 쟁점 82누451-1 — hold-out(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s11] 원문: "과세표준인 공급가액은 원고들이 수령한 1상자당 판매가격 2,260원을 기초로 산출함이 마땅하며"

**미증명** (rule_gap): 이 사실 형태에 대한 일반 법리가 판결문에 따로 없고, 규칙 갈래를 만들면 이 판결의 결론을 그대로 옮긴 것이 되어(한 판결에 맞춘 규칙) 순환이다. 사용인이 공급자 모르게 더 받아 쓴 돈이 공급자의 대가인지를 정한 조문 규칙이 없다.
-/

end I1

end VJK.VAT.TaxBase.Cases.C82Nu451
