import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2013-11-14 선고 2013두11796 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-11-14_2013두11796.md` (sha256 `e631de418d231c41…`).
문장 대장: `docs/vat17/ledger/2013두11796.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2013Du11796

namespace I1

/-!
## 쟁점 2013두11796-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s14] 원문: "위와 같은 원심의 판단은 앞에서 본 규정과 법리에 기초한 것으로 보이고"

**미증명** (rule_gap): 다툼은 수입재화를 공급받은 사업장이 본점인지(지점 등록번호 기재가 사실과 다른지)다. 규칙에는 실질 수입자를 정하는 요건이 없고, "본점이 공급받는 자"라는 판단을 전제로 받으면 순환이다.
-/

end I1

end VJK.VAT.InputTax.Cases.C2013Du11796
