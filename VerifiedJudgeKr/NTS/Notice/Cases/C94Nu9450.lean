import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 1994-10-14 선고 94누9450 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-10-14_94누9450.md` (sha256 `066371c7321d6f64…`).
문장 대장: `docs/ntc9/ledger/94누9450.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C94Nu9450

namespace I1

/-!
## 쟁점 94누9450-1 — hold-out(사후 검증)

법원의 결론: 고지의 하자 때문에 처분이 위법하다
[s9] 원문: "납세의무가 없는 원고 개인에 대하여 부과, 고지된 것으로서 위법하다고 판단한 것은 옳고"

**미증명** (rule_gap): 고지서의 성명란과 사업장 주소가 어긋날 때 누구에 대한 처분인지와 원고 개인의 납세의무 유무가 쟁점이다. 고지 기재사항 규칙 밖이고, "납세의무 없는 원고"는 결론을 정하는 판단이다.
-/

end I1

end VJK.NTS.Notice.Cases.C94Nu9450
