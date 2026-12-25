import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2016-03-24 선고 2013두19875 (부가가치세부과처분취소(과세사업과 비과세사업의 겸영 사건))

원문: precedent-kr `세무/대법원/대법원_2016-03-24_2013두19875.md` (sha256 `ff68ec75a1bc5c25…`).
문장 대장: `docs/vat17/ledger/2013두19875.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2013Du19875

namespace I1

/-!
## 쟁점 2013두19875-1 — 검증용(사후 검증)

법원의 결론: 매입세액을 공제하지 않는다
[s16] 원문: "위탁처리와 관련된 매입세액은 과세사업인 폐비닐이나 가공품의 판매와 관련된 것이 아니므로 이를 매출세액에서 공제할 수 없을 것이나"

**미증명** (rule_gap): 다툼은 외부 위탁처리 용역이 별개의 비과세사업인지다. 겸영·비과세사업을 가르는 요건과 공통매입세액 안분 산식이 규칙에 없고, "비과세사업"을 전제로 받으면 순환이다. 처분 전체는 안분 계산을 위해 파기환송됐다.
-/

end I1

end VJK.VAT.InputTax.Cases.C2013Du19875
