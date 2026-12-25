import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2015-03-26 선고 2013두7711 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-03-26_2013두7711.md` (sha256 `fd2114c8312c6739…`).
문장 대장: `docs/pit127/ledger/2013두7711.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C2013Du7711

namespace I1

/-!
## 쟁점 2013두7711-1 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s22] 원문: "실질과세의 원칙이 적용되는 범위 등에 관한 법리를 오해하여 판단을 그르친 것이다"

**미증명** (rule_gap): 쟁점은 TMW Hansol과 TMW 가운데 누가 배당의 실질귀속자인지다. 지배·관리 능력과 조세회피 목적의 종합 판단이 곧 다툼이어서 규칙을 만들지 않았다. TMW가 법인세 납세의무를 지지 않아 5% 세율을 받지 못한다는 부분도 조약 '법인' 규칙이 없어 증명하지 않았다.
-/

end I1

end VJK.PIT.Withholding.Cases.C2013Du7711
