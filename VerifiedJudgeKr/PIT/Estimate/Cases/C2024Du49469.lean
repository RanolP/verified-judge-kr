import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 2024-12-12 선고 2024두49469 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2024-12-12_2024두49469.md` (sha256 `f4c3979217ee4cdd…`).
문장 대장: `docs/pit80/ledger/2024두49469.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C2024Du49469

namespace I1

/-!
## 쟁점 2024두49469-1 — 검증용(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s10] 원문: "추계조사방법의 합리성에 대한 증명책임에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 없다"

**미증명** (rule_gap): 원심의 이유는 중복 산정과 임의 단가 적용 때문에 추계가 합리적이지 않다는 것인데, 이를 옮길 일반 규칙을 판결에서 얻을 수 없다. 혼합 산정은 법원이 독립한 위법 사유로 삼지 않아 Mixed로 증명하지 않았다.
-/

end I1

end VJK.PIT.Estimate.Cases.C2024Du49469
