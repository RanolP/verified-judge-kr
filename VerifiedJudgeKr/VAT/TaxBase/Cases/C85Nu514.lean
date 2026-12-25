import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1985-12-10 선고 85누514 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-12-10_85누514.md` (sha256 `a86b26d5eb700f4d…`).
문장 대장: `docs/vat29/ledger/85누514.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C85Nu514

namespace I1

/-!
## 쟁점 85누514-1 — hold-out(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s9] 원문: "부가가치세부과처분은 위법이라고 판시한 원심조치는 정당하고"

**미증명** (no_facts): 빠진 사실: 6,440,000원이 시가보다 현저하게 낮지 않다는 적극적 인정. 판결은 "낮은 대가라고 인정할만한 자료를 가려낼 수 없다"고만 했고, 증명 부족을 반대 사실로 바꾸지 않는다.
-/

end I1

end VJK.VAT.TaxBase.Cases.C85Nu514
