import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2006-01-26 선고 2005두14608 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-01-26_2005두14608.md` (sha256 `0b9a33edd3892542…`).
문장 대장: `docs/vat17/ledger/2005두14608.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2005Du14608

namespace I1

/-!
## 쟁점 2005두14608-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s9] 원문: "매입세액 공제를 받을 수 없다고 판단한 것은 정당하고"

**미증명** (rule_gap): 다툼은 신규사업장에서 공급받은 재화에 기존사업장 등록번호를 적은 것이 사실과 다른 기재인지(예규 적용 여부 포함)다. 등록번호는 사업장마다 따로라는 요건과 예외(예규는 사업자가 같을 때)가 규칙에 없어, "사실과 다르다"를 전제로 받으면 결론을 되풀이한다.
-/

end I1

end VJK.VAT.InputTax.Cases.C2005Du14608
