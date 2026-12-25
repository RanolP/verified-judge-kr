import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 1985-11-26 선고 83누230 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-11-26_83누230.md` (sha256 `98621d0f17338233…`).
문장 대장: `docs/pit20/ledger/83누230.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C83Nu230

namespace I2

/-!
## 쟁점 83누230-2 — hold-out(사후 검증)

법원의 결론: 과세(원천징수)의 소득 구분이 적법하다
[s14] 원문: "위 5,431,104원이 퇴직금 아닌 근로소득에 해당하므로"

**미증명** (rule_gap): 퇴직급여 지급규정을 초과해 지급한 금액이 "퇴직소득에 속하지 아니하는" 근로소득(구 법 제21조 제1항 제1호 (라)목)인지를 정하는 규칙(퇴직소득의 범위)이 없다. 대법원은 손금 처리 심리미진으로 파기했고 소득 구분은 짧게 전제했다.
-/

end I2

end VJK.PIT.IncomeClass.Cases.C83Nu230
