import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1992-11-24 선고 92도1914 (부정수표단속법위반·변조유가증권행사)

원문: precedent-kr `형사/대법원/대법원_1992-11-24_92도1914.md` (sha256 `568b5234c89dab69…`).
문장 대장: `docs/badcheck2/ledger/92도1914.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C92Do1914

namespace I1

/-!
## 쟁점 92도1914-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "원심판결에는 심리미진의 위법이 있다고 할 것이고"

**미증명** (court_undetermined): 금액란의 변경을 발행인이 승낙했는지를 더 심리하라고 파기환송했다(s11-s13). 승낙이 없었다는 하급심의 인정은 파기된 부분이라 전제로 쓰지 않았다.
-/

end I1

end VJK.Crim.BadCheck.Cases.C92Do1914
