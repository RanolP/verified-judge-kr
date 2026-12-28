import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1982-12-14 선고 82다카957 (주주총회결의부존재확인)

원문: precedent-kr `민사/대법원/대법원_1982-12-14_82다카957.md` (sha256 `203ea6f58fcf8111…`).
문장 대장: `docs/shmeet376/ledger/82다카957.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C82DaKa957

namespace I1

/-!
## 쟁점 82다카957-1 — hold-out(사후 검증)

법원의 결론: 결의를 다투는 소가 적법하다(기간·적격·이익)
[s11] 원문: "주주가 아니고 이사임기가 만료되었다는 이유만으로 원고 적격을 부인한 원심판결은 주주총회결의 부존재 또는 무효확인의 소에 있어서의 원고적격에 관한 법리를 오해한 위법이 있고"

**미증명** (rule_gap): 부존재·무효확인의 소에서 해임당한 이사나 상법 제386조로 권리의무를 보유하는 퇴임이사에게 확인의 이익이 있다는 법리가 규칙에 없다. StandingOk는 취소의 소의 적격이고, 퇴임이사는 Party에도 없다.
-/

end I1

end VJK.Civil.ShareholderMeeting.Cases.C82DaKa957
