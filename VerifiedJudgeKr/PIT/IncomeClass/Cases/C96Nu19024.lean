import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 1997-12-26 선고 96누19024 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-12-26_96누19024.md` (sha256 `5165818b9e8deb48…`).
문장 대장: `docs/pit20/ledger/96누19024.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C96Nu19024

namespace I1

/-!
## 쟁점 96누19024-1 — hold-out(사후 검증)

법원의 결론: 과세(원천징수)의 소득 구분이 위법하다
[s10] 원문: "원심의 위와 같은 인정·판단은 정당하고"

**미증명** (rule_gap): 외판원의 소득이 용역 대가(자유직업)인지 독립 소매업의 판매이윤인지 가르는 조문 규칙이 없다. 판단 기준(가격 결정·계산과 책임)을 옮긴 규칙을 두지 않았다.
-/

end I1

end VJK.PIT.IncomeClass.Cases.C96Nu19024
