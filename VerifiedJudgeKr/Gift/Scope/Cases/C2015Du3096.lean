import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2017-09-26 선고 2015두3096 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-09-26_2015두3096.md` (sha256 `ac140c7c1d1d826e…`).
문장 대장: `docs/gift2/ledger/2015두3096.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2015Du3096

namespace I1

/-!
## 쟁점 2015두3096-1 — 검증용(사후 검증)

법원의 결론: 과세할 수 있다(처분을 받아들인다)
[s17] 원문: "증여세를 과세하더라도 구 상증세법 제2조 제2항이나 그 단서에 위반되지 않는다"

**미증명** (rule_gap): [규칙 공백] 의제배당이 계산상 없는 것이 "비과세"에 해당하는지가 다툼 그 자체다. "비과세에도 해당하지 않는다"를 전제로 받으면 곧 결론이고, 이를 사실로 풀 규칙 어휘(법정 비과세의 범위)가 없다.
-/

end I1

namespace I3

/-!
## 쟁점 2015두3096-3 — 검증용(사후 검증)

법원의 결론: 과세할 수 있다(처분을 받아들인다)
[s24] 원문: "적법한 상고이유로 볼 수 없다"

**미증명** (other): [절차] 증여 사실을 다툰 상고를 사실인정 탓이라 부적법하다고 한 절차 판단이다. 증여를 인정한 근거 사실이 이 판결문에는 없다.
-/

end I3

end VJK.Gift.ScopeLedger.Cases.C2015Du3096
