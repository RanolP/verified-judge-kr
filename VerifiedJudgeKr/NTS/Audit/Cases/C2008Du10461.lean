import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2010-12-23 선고 2008두10461 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-12-23_2008두10461.md` (sha256 `2fb5c716e2b55bc2…`).
문장 대장: `docs/nts81/ledger/2008두10461.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2008Du10461

namespace I1

/-!
## 쟁점 2008두10461-1 — 보정용

법원의 결론: 주장된 사유로는 위법하지 않다
[s14] 원문: "원심의 이와 같은 사실인정과 판단은 정당하고"

**미증명** (rule_gap): 다툼은 탈세제보가 '명백한 자료'(객관성과 합리성이 뒷받침되는 자료에 의한 탈루의 상당한 개연성)인지다. 법원의 판단 문장(s14)은 제보의 구체성·첨부서류·사후 확인을 종합해 그 결론 자체를 말한다. 규칙은 '명백한 자료'를 평가적 원시 술어로만 두므로 그 문장을 전제로 받으면 순환이다.
-/

end I1

end VJK.NTS81.Cases.C2008Du10461
