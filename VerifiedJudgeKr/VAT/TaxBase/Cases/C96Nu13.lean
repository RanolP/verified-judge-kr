import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1996-12-06 선고 96누13 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-12-06_96누13.md` (sha256 `e343983b98b30654…`).
문장 대장: `docs/vat29/ledger/96누13.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C96Nu13

namespace I1

/-!
## 쟁점 96누13-1 — hold-out(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s10] 원문: "위 관리비가 그 시가에 포함되지 아니한다고 한 판단은 정당하고"

**미증명** (no_facts): 빠진 사실: 관리비를 임료와 구분해 받았는지, 걷은 금액이 실제 요금(사용량·안분)인지. 판결은 "편의상 함께 수령하는 관리비는 포함되지 않는다"는 일반론만 말한다.
-/

end I1

namespace I2

/-!
## 쟁점 96누13-2 — hold-out(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함된다
[s15] 원문: "위와 같은 원심의 판단은 앞서 본 대법원의 판례와 그 취지를 같이 하는 것으로서 정당하고"

**미증명** (other): 받은 임대료가 시가의 20~30%인 것이 부당하게 낮은 대가인지가 다툼이다. "현저하게 낮다"는 평가 전제 하나가 곧 결론이어서 받지 않는다.
-/

end I2

end VJK.VAT.TaxBase.Cases.C96Nu13
