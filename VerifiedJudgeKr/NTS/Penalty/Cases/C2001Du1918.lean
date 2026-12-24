import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 2002-11-13 선고 2001두1918 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-11-13_2001두1918.md` (sha256 `1ff212ff528b18f0…`).
문장 대장: `docs/nts48/ledger/2001두1918.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C2001Du1918

namespace I3

/-!
## 쟁점 2001두1918-3 — 보정용

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s17] 원문: "정당한 사유가 있는 경우에 해당한다고 할 수 없다고 판단한 것은 앞서 본 법리에 따른 것으로 정당"

**미증명** (rule_gap): 다툼: 국세청 예규가 적용된다고 오해해 기부금으로 처리한 것이 단순한 부지·오인인가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다.
-/

end I3

end VJK.NTS.Penalty.Cases.C2001Du1918
