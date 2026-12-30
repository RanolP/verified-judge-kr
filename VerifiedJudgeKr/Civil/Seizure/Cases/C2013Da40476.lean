import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2015-06-11 선고 2013다40476 (추심금)

원문: precedent-kr `민사/대법원/대법원_2015-06-11_2013다40476.md` (sha256 `717878e714ac1904…`).
문장 대장: `docs/seiz246/ledger/2013다40476.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2013Da40476

namespace I1

/-!
## 쟁점 2013다40476-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 이 영역의 결론이 아니다
[s12] 원문: "추심 대상 채권이 압류금지채권에 해당하지 않는다는 점을 증명하지 못하였다는 이유를 들어 원고의 청구를 기각한 원심판단은 옳고"

**미증명** (rule_gap): 중심 쟁점은 예금이 압류금지채권이 아니라는 점(잔액이 150만 원을 넘는다는 점)을 누가 증명하는지다. 규칙은 증명책임을 담지 않는다. 법원은 이 사건 예금이 압류금지채권인지 자체는 확정하지 않았고, 예금 잔액도 판결문에 없다.
-/

end I1

end VJK.Civil.Seizure.Cases.C2013Da40476
