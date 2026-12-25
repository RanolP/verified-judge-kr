import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 1999-03-09 선고 98두2379 (주민세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-03-09_98두2379.md` (sha256 `460c6598bdf45381…`).
문장 대장: `docs/nts48/ledger/98두2379.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C98Du2379

namespace I2

/-!
## 쟁점 98두2379-2 — hold-out(사후 검증)

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s14] 원문: "정당한 사유에 관한 법리오해의 잘못이 없다"

**미증명** (rule_gap): 다툼: 납부기간 기산일을 잘못 안 것이 정당한 사유인가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다. "잘못 알았다는 사정만으로는 … 볼 수는 없다"는 이 사건 결론이다.
-/

end I2

end VJK.NTS.Penalty.Cases.C98Du2379
