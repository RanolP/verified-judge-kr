import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1966-09-27 선고 65도324 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1966-09-27_65도324.md` (sha256 `a977aed56bbfd7fc…`).
문장 대장: `docs/badcheck2/ledger/65도324.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C65Do324

namespace I1

/-!
## 쟁점 65도324-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s5] 원문: "위 범죄는 1963.12.14. 공포시행된 일반사면령에 의하여 사면되었다할 것임에도 불구하고"

**미증명** (rule_gap): 죄가 발행한 때 성립한다는 법리는 규칙에 있으나 다른 죄의 확정판결과 비교하는 데만 쓰인다. 일반사면의 기준일과 비교하는 규칙과 결론이 없다.
-/

end I1

end VJK.Crim.BadCheck.Cases.C65Do324
