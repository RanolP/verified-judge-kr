import VerifiedJudgeKr.VAT.ZeroRate.Rules

/-!
# 대법원 2024-04-12 선고 2023두58701 (부가가치세부과처분취소[주한 미합중국 군대의 군인, 군무원에게 통신용역을 공급한 것이 구 부가가치세법 시행령 제33조 제2항 제1호에서 정한 부가가치세 영세율 적용대상에 해당하는지 여부가 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2024-04-12_2023두58701.md` (sha256 `4742bda2c3a647f8…`).
문장 대장: `docs/vat21/ledger/2023두58701.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.ZeroRate.Cases.C2023Du58701

namespace I1

/-!
## 쟁점 2023두58701-1 — 검증용(사후 검증)

법원의 결론: 영세율을 적용하지 않는다
[s17] 원문: "이 사건 통신용역의 공급에 영세율을 적용할 수 없다는 원심의 결론은 정당하다"

**미증명** (rule_gap): 다툼은 주한미군인 등이 비거주자인지(주한미군지위협정 적용 여부 포함)다. 주소·거소·직업에서 거주자를 가르는 요건이 규칙에 없고, "거주자에 해당"을 전제로 받으면 결론을 되풀이한다.
-/

end I1

end VJK.VAT.ZeroRate.Cases.C2023Du58701
