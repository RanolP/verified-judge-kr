import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 2004-02-26 선고 2002두10643 (가산세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-02-26_2002두10643.md` (sha256 `9adc1224f549a970…`).
문장 대장: `docs/nts48/ledger/2002두10643.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C2002Du10643

namespace I2

/-!
## 쟁점 2002두10643-2 — 보정용

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s11] 원문: "법령의 부지 또는 착오 등에 불과하여 원고의 의무해태를 탓할 수 없는 정당한 사유가 있는 경우에 해당하지 않는다고 판단한 것"

**미증명** (rule_gap): 다툼: 간접외국납부세액을 과세표준에 넣지 않은 것이 법령의 부지·착오에 불과한가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다.
-/

end I2

end VJK.NTS.Penalty.Cases.C2002Du10643
