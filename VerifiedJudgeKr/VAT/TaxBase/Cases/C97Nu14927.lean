import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1999-07-09 선고 97누14927 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-07-09_97누14927.md` (sha256 `5c64345c10342294…`).
문장 대장: `docs/vat29/ledger/97누14927.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C97Nu14927

namespace I2

/-!
## 쟁점 97누14927-2 — hold-out(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함된다
[s12] 원문: "이 사건 과세처분이 적법하다고 본 원심의 결론은 정당하고"

**미증명** (rule_gap): 회비·가입비·기여금이 시설 이용 용역의 대가인지가 다툼이다. "약정한 값"으로 적으면 대가관계라는 답을 항목 선택에 숨기게 되고, 회비의 대가성을 가르는 규칙이 없다.
-/

end I2

end VJK.VAT.TaxBase.Cases.C97Nu14927
