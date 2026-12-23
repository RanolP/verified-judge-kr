import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1984-04-24 선고 82누311 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-04-24_82누311.md` (sha256 `0786fdef8375db63…`).
문장 대장: `docs/nts39/ledger/82누311.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C82Nu311

namespace I1

/-!
## 쟁점 82누311-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s14] 원문: "원심판시의 사실만으로써는 원고를 소외 회사의 전기공사업을 포괄적으로 양수한 사업양수인이라고 보기 어렵다"

**미증명** (court_undetermined): 대법원은 "원심판시의 사실만으로써는" 포괄적으로 양수한 사업양수인이라고 보기 어렵다고 하고, 법리오해와 심리미진을 이유로 파기하여 "다시 심리판단케 하기 위하여" 환송했다(s20, s21). 원고가 사업양수인이 아니라고 확정한 것이 아니어서 제2차 납세의무의 유무에 관한 결론이 없다.
-/

end I1

end VJK.NTS.SecondaryLiability.Cases.C82Nu311
