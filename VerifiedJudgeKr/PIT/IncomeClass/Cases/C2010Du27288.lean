import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2013-09-13 선고 2010두27288 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-09-13_2010두27288.md` (sha256 `cc678da1dcc4b384…`).
문장 대장: `docs/pit20/ledger/2010두27288.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C2010Du27288

namespace I1

/-!
## 쟁점 2010두27288-1 — 보정용

법원의 결론: 과세(원천징수)의 소득 구분이 적법하다
[s11] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (rule_gap): 사례금을 정한 조문(제21조①17)에는 요건이 없고 "사례의 뜻으로 지급" 여부는 범주 정의 그 자체라 전제로 받지 않았다. 조문에서 옮길 규칙이 없다.
-/

end I1

namespace I4

/-!
## 쟁점 2010두27288-4 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s27] 원문: "‘사례금’에 해당하는 금액을 산정하였어야 함에도"

**미증명** (court_undetermined): 미승인 부채 상당액이 사례금에 해당하는지는 약정 취지와 상환 여부를 더 심리하라며 파기환송했다.
-/

end I4

end VJK.PIT.IncomeClass.Cases.C2010Du27288
