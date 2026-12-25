import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2017-04-26 선고 2017두30214 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-04-26_2017두30214.md` (sha256 `ae39b7e080a06ca4…`).
문장 대장: `docs/pit20/ledger/2017두30214.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C2017Du30214

namespace I1

/-!
## 쟁점 2017두30214-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수)의 소득 구분이 적법하다
[s16] 원문: "원심의 위와 같은 판단은 정당하다"

**미증명** (rule_gap): 사례금을 정한 조문(제21조①17)에는 요건이 없고 "사례의 뜻으로 지급" 여부는 범주 정의 그 자체라 전제로 받지 않았다. 조문에서 옮길 규칙이 없다. 인적용역 대가의 범주를 벗어났는지도 같은 판단이다.
-/

end I1

end VJK.PIT.IncomeClass.Cases.C2017Du30214
