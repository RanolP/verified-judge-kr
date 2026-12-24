import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 1983-12-13 선고 80누496 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-12-13_80누496.md` (sha256 `bd440d912324461c…`).
문장 대장: `docs/pit20/ledger/80누496.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C80Nu496

namespace I2

/-!
## 쟁점 80누496-2 — hold-out(사후 검증)

법원의 결론: 과세(원천징수)의 소득 구분이 적법하다
[s14] 원문: "그 실질에 있어서는 상여금의 성질을 가진 급여"

**미증명** (rule_gap): 비상근임원의 매월 정액 수당·퇴직금이 상여 성질의 급여인지를 원자 사실에서 끌어내는 규칙이 없고, 1971~1972 사업연도에 적용되는 1975년 전 구 소득세법 제4조 근로소득 규칙도 두지 않았다. "상여금의 성질" 판단은 결론 그 자체다.
-/

end I2

end VJK.PIT.IncomeClass.Cases.C80Nu496
