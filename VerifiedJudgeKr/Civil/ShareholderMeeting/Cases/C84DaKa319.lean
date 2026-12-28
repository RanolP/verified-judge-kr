import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1985-12-10 선고 84다카319 (주주총회결의등부존재확인)

원문: precedent-kr `민사/대법원/대법원_1985-12-10_84다카319.md` (sha256 `033395b6db233bcc…`).
문장 대장: `docs/shmeet376/ledger/84다카319.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C84DaKa319

namespace I1

/-!
## 쟁점 84다카319-1 — hold-out(사후 검증)

법원의 결론: 결의를 다투는 소가 부적법하거나 기간이 지났다
[s15] 원문: "명의대여자에 불과한 위 두사람은 피고회사의 주주가 될 수 없다고 한 원심의 판단은 정당하고"

**미증명** (rule_gap): 순환: 두 사람이 주주인지가 다툼이어서 plaintiff를 제3자로 옮기면 법원의 결론을 받는 것이다. 주식대금을 낸 명의차용인이 주주라는 법리(주주권의 귀속)는 규칙이 다루지 않고, 규칙의 원고적격은 결의취소의 소에 관한 것이어서 부존재확인의 소의 이익도 담지 않는다.
-/

end I1

namespace I2

/-!
## 쟁점 84다카319-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s18] 원문: "이사나 감사직을 사임했다는 이유만으로 공동소송참가인 적격을 부인한 원심판결은 주주총회결의 및 이사회 결의 부존재확인의 소에 있어서의 원고 적격에 관한 법리를 오해하여 판결에 영향을 미쳤다"

**미증명** (court_undetermined): 참가인들이 제386조 제1항으로 이사·감사의 권리의무를 보유하는지 정하지 않고 파기환송했다.
-/

end I2

end VJK.Civil.ShareholderMeeting.Cases.C84DaKa319
