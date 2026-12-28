import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 1990-10-23 선고 89후2151 (의장등록무효)

원문: precedent-kr `특허/대법원/대법원_1990-10-23_89후2151.md` (sha256 `27c7190b5aa27127…`).
문장 대장: `docs/design33/ledger/89후2151.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C89Hu2151

namespace I1

/-!
## 쟁점 89후2151-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "심리를 다하지 아니하여 심결에 영향을 미쳤다 할 것이므로"

**미증명** (court_undetermined): 다투지 않기로 한다는 합의서가 제출된 사실만 확인했다. 합의서의 진정성립을 심리하지 않았다는 이유로 파기환송하여 합의가 있었는지와 이해관계가 있는지는 정하지 않았다. 그래서 합의가 있었다(w.noContestPact = some true)고 옮기지 않았다.
-/

end I1

end VJK.Design.Cases.C89Hu2151
