import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2007-06-28 선고 2006다62362 (주주총회결의취소)

원문: precedent-kr `민사/대법원/대법원_2007-06-28_2006다62362.md` (sha256 `6246028be3e2f82a…`).
문장 대장: `docs/shmeet376/ledger/2006다62362.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2006Da62362

namespace I1

/-!
## 쟁점 2006다62362-1 — 보정용

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s11] 원문: "제2호 내지 제6호 의안에 관한 결의는 소집절차상 하자가 있는 주주총회에서 이루어진 결의로서 취소사유가 있다고 판단하고"

**미증명** (other): 순환: 직무대행자의 소집이 회사의 상무에 속하는지가 다툰 점인데, convenor = noAuthority로 적으면 상무가 아니라는 법원의 결론을 전제로 받게 된다. 상무에 속하지 않는 안건으로 법원의 허가 없이 총회를 소집하면 취소사유라는 제408조 제1항의 법리가 규칙에 없다.
-/

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2006Da62362
