import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2014-07-24 선고 2013다8984 (손해배상등)

원문: precedent-kr `민사/대법원/대법원_2014-07-24_2013다8984.md` (sha256 `83b56c95b3dd9710…`).
문장 대장: `docs/copyright/ledger/2013다8984.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2013Da8984

namespace I1

/-!
## 쟁점 2013다8984-1 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s62] 원문: "두 저작물 사이에 의거관계가 있다고 할 수 없다"

**미증명** (rule_gap): 의거관계 부정의 근거는 접근가능성이 "인정되지 아니"하고(증명 부족) 현저한 유사성도 "인정되지 않는다"는 것이다. [s9]의 두 추정 경로가 모두 서지 않으면 침해가 부정된다는 증명책임 규칙이 필요한데, 증명 부족을 반대 사실로 바꾸지 않는 기준 때문에 `NotInfringes`(적극적 근거)로 옮기지 않았다. 사람이 정할 것.
-/

end I1

end VJK.Copyright.Ledger.Cases.C2013Da8984
