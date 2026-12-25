import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 1971-06-22 선고 71누13 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1971-06-22_71누13.md` (sha256 `fa72d04ace17083f…`).
문장 대장: `docs/cit19/ledger/71누13.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C71Nu13

namespace I1

/-!
## 쟁점 71누13-1 — hold-out(사후 검증)

법원의 결론: 손금에 산입하지 않는다
[s9] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (rule_gap): 다툼은 장래 매립비 추산액이 손금인가이다. 원심의 '미확정금액'이라는 판단만 받으면 결론의 이유를 되풀이하고, 앞으로 매립한다는 전제로 산출했다는 사정을 손금 불산입으로 잇는 당시 조문 규칙을 두지 않았다.
-/

end I1

end VJK.CIT.Deduction.Cases.C71Nu13
