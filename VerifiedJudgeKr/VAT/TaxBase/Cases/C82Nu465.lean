import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1984-05-29 선고 82누465 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-05-29_82누465.md` (sha256 `95b197464fc5477c…`).
문장 대장: `docs/vat29/ledger/82누465.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C82Nu465

namespace I1

/-!
## 쟁점 82누465-1 — hold-out(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s11] 원문: "자동차부속품의 공급가액에 포함된 것이 아니라"

**미증명** (rule_gap): 이 사실 형태에 대한 일반 법리가 판결문에 따로 없고, 규칙 갈래를 만들면 이 판결의 결론을 그대로 옮긴 것이 되어(한 판결에 맞춘 규칙) 순환이다. 가격 확정 전에 양보해 뺀 금액을 정한 조문 규칙이 없다.
-/

end I1

end VJK.VAT.TaxBase.Cases.C82Nu465
