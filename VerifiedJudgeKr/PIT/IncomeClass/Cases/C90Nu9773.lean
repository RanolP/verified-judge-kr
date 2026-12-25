import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 1991-06-14 선고 90누9773 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-06-14_90누9773.md` (sha256 `0c6b7626a3031cc8…`).
문장 대장: `docs/pit20/ledger/90누9773.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C90Nu9773

namespace I1

/-!
## 쟁점 90누9773-1 — hold-out(사후 검증)

법원의 결론: 과세(원천징수)의 소득 구분이 위법하다
[s22] 원문: "원고의 사업소득으로 보아 지급조서 미제출가산세의 부과를 부적법하다고 본 원심은 정당하고"

**미증명** (no_facts): 양도성예금증서 이자를 받은 자가 금융업을 영위하는 법인이라는 사실 문장이 없다(당사자 표시 s1의 상호만 있다).
-/

end I1

end VJK.PIT.IncomeClass.Cases.C90Nu9773
