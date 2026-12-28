import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1982-04-27 선고 81다358 (주주총회결의무효확인)

원문: precedent-kr `민사/대법원/대법원_1982-04-27_81다358.md` (sha256 `3daad92721d9223c…`).
문장 대장: `docs/shmeet376/ledger/81다358.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C81Da358

namespace I1

/-!
## 쟁점 81다358-1 — hold-out(사후 검증)

법원의 결론: 결의를 다투는 소가 적법하다(기간·적격·이익)
[s14] 원문: "원고들이 피고 회사의 실질적 주주가 아니라는 이유만으로 이 사건 소를 제기할 이익이 없다고 한 원심조치는"

**미증명** (rule_gap): 무효이거나 존재하지 않는 결의로 이사직을 해임당한 자는 주주인지와 관계없이 무효·부존재확인을 구할 수 있다는 법리가 규칙에 없다. StandingOk는 취소의 소의 원고적격이고, NoInterest는 후임 임원 선임의 경우만 다룬다.
-/

end I1

namespace I2

/-!
## 쟁점 81다358-2 — hold-out(사후 검증)

법원의 결론: 결의를 다투는 소가 적법하다(기간·적격·이익)
[s15] 원문: "과거의 사실확인을 구하는 것으로서 소의 이익이 없다고 한 원심판시는"

**미증명** (rule_gap): 해산 전에 임기가 끝난 임원의 선임결의라도 그 이사가 청산인이 될 지위에 관련되면 확인의 이익이 있다는 법리(청산법인, 제386조)가 규칙에 없다. 새 결의로 후임이 선임되었는지 등 NoInterest의 사실도 적혀 있지 않다.
-/

end I2

end VJK.Civil.ShareholderMeeting.Cases.C81Da358
