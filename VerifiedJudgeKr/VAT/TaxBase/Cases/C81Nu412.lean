import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1984-03-13 선고 81누412 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-03-13_81누412.md` (sha256 `f5b33854b1b1e3b0…`).
문장 대장: `docs/vat29/ledger/81누412.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C81Nu412

namespace I1

/-!
## 쟁점 81누412-1 — hold-out(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s18] 원문: "대금의 일부라 할 수 없을 것인데"

**미증명** (other): 몰취한 계약보증금이 위약금인지 물품대금의 일부(가장된 대금)인지가 다툼이다. "가장된 대금이 아니다"라는 평가 전제 하나가 곧 결론이고, 법원도 "그렇게 판단하기 어렵다"고 했을 뿐이어서 받지 않는다.
-/

end I1

end VJK.VAT.TaxBase.Cases.C81Nu412
