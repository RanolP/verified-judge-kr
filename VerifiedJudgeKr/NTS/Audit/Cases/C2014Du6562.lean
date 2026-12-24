import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2017-04-27 선고 2014두6562 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-04-27_2014두6562.md` (sha256 `1f45b9e1e6309afb…`).
문장 대장: `docs/nts81/ledger/2014두6562.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2014Du6562

namespace I1

/-!
## 쟁점 2014두6562-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s27] 원문: "제2차 세무조사가 위법한지 여부를 판단하였어야 했다"

**미증명** (court_undetermined): 법원은 하나의 원인(2005. 11. 8. 이사회결의)에 해당해 예외일 '여지가 있다'고만 하고(s25), 구체적 자료에 의해 조사를 개시했는지 심리하라며 파기환송했다(s27). 규칙의 concreteAtStart가 확정되지 않았다.
-/

end I1

end VJK.NTS81.Cases.C2014Du6562
