import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 1995-11-07 선고 95누92 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-11-07_95누92.md` (sha256 `17c6f5361a019b47…`).
문장 대장: `docs/nts48/ledger/95누92.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C95Nu92

namespace I3

/-!
## 쟁점 95누92-3 — hold-out(사후 검증)

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s21] 원문: "이 사건 가산세 부과에 잘못이 없다고 판단한 것은 정당하고"

**미증명** (rule_gap): 다툼: 양도소득과 종합소득을 구분하지 못한 것이 세법을 몰랐던 것에 불과한가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다. "세법을 제대로 알지 못한 것에 불과"는 성격 판단 자체가 결론이다.
-/

end I3

end VJK.NTS.Penalty.Cases.C95Nu92
