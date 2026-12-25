import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2017-03-09 선고 2016두55605 (법인세부과처분등취소청구)

원문: precedent-kr `세무/대법원/대법원_2017-03-09_2016두55605.md` (sha256 `24787cf7368f93e0…`).
문장 대장: `docs/vat17/ledger/2016두55605.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2016Du55605

namespace I1

/-!
## 쟁점 2016두55605-1 — 검증용(사후 검증)

법원의 결론: 매입세액을 공제하지 않는다
[s24] 원문: "초과지출액의 매입세액이 불공제되더라도 이는 위 법령에 따라 사업관련성이 부인된 결과일 뿐"

**미증명** (rule_gap): 공동경비 분담기준 초과분(구 시행령 제60조 제3항, 구 법인세법 시행령 제48조) 사유가 규칙에 없다. 다툼이 분담기준을 어느 매출액으로 정하는지여서 "초과 지출"을 전제로 받으면 순환이다.
-/

end I1

end VJK.VAT.InputTax.Cases.C2016Du55605
