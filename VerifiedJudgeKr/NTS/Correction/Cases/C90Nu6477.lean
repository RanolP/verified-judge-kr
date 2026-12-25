import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 1991-01-25 선고 90누6477 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-01-25_90누6477.md` (sha256 `ffddc16da5183949…`).
문장 대장: `docs/nts22/ledger/90누6477.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C90Nu6477

namespace I1

/-!
## 쟁점 90누6477-1 — hold-out(사후 검증)

법원의 결론: 납세자의 주장을 배척한다
[s8] 원문: "원심의 이와 같은 인정과 판단은 정당하고"

**미증명** (other): 증여 대상이 토지인지 매수대금(현금)인지가 다툼이다. 대법원이 s8에서 수긍한 원심 평가(s7 "매수대금을 증여하였다고 볼 수 없고")가 있으나, 그 평가를 받으면 등기일 성립은 곧바로 나와 평가 하나가 사실상 결론이다. 전제로 받지 않는다. 원자 사실(원고 명의 낙찰·매수, 당시 나이)만으로 현금증여가 아님을 끌어낼 규칙은 없다.
-/

end I1

end VJK.NTS.Correction.Cases.C90Nu6477
