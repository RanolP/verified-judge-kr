import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1990-11-27 선고 90도2205 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1990-11-27_90도2205.md` (sha256 `2b8f5432de210ff6…`).
문장 대장: `docs/badcheck2/ledger/90도2205.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C90Do2205

namespace I1

/-!
## 쟁점 90도2205-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s17] 원문: "원심판결에는 심리를 미진한 위법이 있다고 아니할 수 없고"

**미증명** (court_undetermined): 피고인이 수표를 스스로 발행했는지를 더 심리하라고 파기환송했다(s14-s18). 발행했다는 원심의 인정(s7)은 심리미진으로 지적된 부분이라 전제로 쓰지 않았다.
-/

end I1

end VJK.Crim.BadCheck.Cases.C90Do2205
