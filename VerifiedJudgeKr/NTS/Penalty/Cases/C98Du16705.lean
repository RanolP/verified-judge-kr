import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 1999-09-17 선고 98두16705 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-09-17_98두16705.md` (sha256 `6ef9d6c0f784ace2…`).
문장 대장: `docs/nts48/ledger/98두16705.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C98Du16705

namespace I2

/-!
## 쟁점 98두16705-2 — hold-out(사후 검증)

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s15] 원문: "부가가치세 신고·납부불성실가산세를 부과할 수 없는 정당한 사유가 있다고 볼 수 없다"

**미증명** (rule_gap): 다툼: 공제 요건에 해당한다고 잘못 해석한 것이 법령의 부지인가, 정당한 사유가 있는가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다. s15는 "알았다 하더라도"의 가정 위에서 법령의 부지 법리를 적용한다. 잘못 해석했다는 것이 부지라는 판단이 곧 결론이고, 견해 대립이 없었다는 문장은 없다.
-/

end I2

end VJK.NTS.Penalty.Cases.C98Du16705
