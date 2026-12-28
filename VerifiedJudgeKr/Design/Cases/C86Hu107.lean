import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 1987-07-07 선고 86후107 (권리범위확정)

원문: precedent-kr `특허/대법원/대법원_1987-07-07_86후107.md` (sha256 `64562e90fa68bde5…`).
문장 대장: `docs/design33/ledger/86후107.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C86Hu107

namespace I1

/-!
## 쟁점 86후107-1 — hold-out(사후 검증)

법원의 결론: 일사부재리에 걸린다
[s14] 원문: "동일사실 및 동일증거에 의한 심판청구로서 일사부재리의 원칙에 저촉된다고 하지 않을 수 없으므로"

**미증명** (vocab_gap): 순환: 앞선 확정 심결과 같은 사실·같은 증거에 의한 청구라는 평가(sameFactsEvidence)를 받아야만 선다. 그것이 다툰 쟁점이다. 앞선 심결이 권리범위확인의 확정 심결이라는 말은 있으나 본안 심결인지 각하 심결인지는 판결문이 밝히지 않아 priorFinal도 적지 않았다.
-/

end I1

end VJK.Design.Cases.C86Hu107
