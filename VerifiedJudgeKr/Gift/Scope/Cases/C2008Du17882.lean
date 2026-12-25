import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2011-04-28 선고 2008두17882 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-04-28_2008두17882.md` (sha256 `0bf1cf8ea6ad35bb…`).
문장 대장: `docs/gift2/ledger/2008두17882.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2008Du17882

namespace I1

/-!
## 쟁점 2008두17882-1 — 보정용

법원의 결론: 과세할 수 있다(처분을 받아들인다)
[s12] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (rule_gap): [규칙 공백] 다른 대주주의 우선매수청구권 포기로 원고가 혼자 행사한 것이 "무상이전"인지가 다툼 그 자체다. 근거 사실(시가보다 훨씬 낮은 가격 매수, 다른 대주주의 포기)은 있으나 이를 무상이전으로 만드는 일반 규칙·법리가 없어 그 판단을 전제로 받으면 곧 결론이 된다.
-/

end I1

end VJK.Gift.ScopeLedger.Cases.C2008Du17882
