import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2014-03-13 선고 2012두7370 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-03-13_2012두7370.md` (sha256 `ce313f5bb9138d5e…`).
문장 대장: `docs/pit20/ledger/2012두7370.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C2012Du7370

namespace I2

/-!
## 쟁점 2012두7370-2 — 보정용

법원의 결론: 과세(원천징수)의 소득 구분이 적법하다
[s18] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (rule_gap): 주택신축판매업자가 신축용으로 산 토지를 건축 중에 판 소득이 사업용 토지의 사업소득인지를 정하는 조문 규칙이 없다. 이 양도에 대한 수익 목적·계속성 판단도 따로 없다.
-/

end I2

end VJK.PIT.IncomeClass.Cases.C2012Du7370
