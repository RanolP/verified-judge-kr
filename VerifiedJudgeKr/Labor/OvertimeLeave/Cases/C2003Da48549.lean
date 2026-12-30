import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2005-05-27 선고 2003다48549 (임금·부당이득금반환)

원문: precedent-kr `민사/대법원/대법원_2005-05-27_2003다48549.md` (sha256 `5cb39db70b174594…`).
문장 대장: `docs/overt56/ledger/2003다48549.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2003Da48549

namespace I1

/-!
## 쟁점 2003다48549-1 — 보정용

법원의 결론: 1년 근로에 따른 연차휴가권(또는 그 수당 청구권)이 생겼다
[s16] 원문: "그 기간에 대하여서만 연차휴가수당을 지급받을 수 있다는 피고의 주장을 배척한 것은 정당하고"

**미증명** (rule_gap): 다툰 점은 수당을 청구할 수 있는 휴가의 일수가 퇴직 전까지 실제 쓸 수 있었던 일수로 제한되는지다. LeavePay는 청구권이 있는지만 말하고 일수를 말하지 않는다. 원고의 출근율·퇴직일을 적은 구절도 없어 LeavePay 자체도 증명할 수 없다.
-/

end I1

end VJK.Labor.OvertimeLeave.Cases.C2003Da48549
