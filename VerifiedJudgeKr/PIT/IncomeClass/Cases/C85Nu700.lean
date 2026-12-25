import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 1986-02-11 선고 85누700 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-02-11_85누700.md` (sha256 `f44fd3a4dfb982bd…`).
문장 대장: `docs/pit20/ledger/85누700.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C85Nu700

namespace I1

/-!
## 쟁점 85누700-1 — hold-out(사후 검증)

법원의 결론: 과세(원천징수)의 소득 구분이 위법하다
[s8] 원문: "위와 같은 원심판단은 정당하고"

**미증명** (rule_gap): 두 차례 협의수용만으로는 부동산매매업이 아니라는 판단이 곧 결론이다. 거래 횟수 등에서 계속성 부존재를 내는 조문 규칙이 없다.
-/

end I1

end VJK.PIT.IncomeClass.Cases.C85Nu700
