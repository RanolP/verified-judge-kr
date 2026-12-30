import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대법원 2015-07-23 선고 2014다228099 (기타(금전))

원문: precedent-kr `민사/대법원/대법원_2015-07-23_2014다228099.md` (sha256 `00a5299679ee4cbb…`).
문장 대장: `docs/guar428/ledger/2014다228099.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2014Da228099

namespace I1

/-!
## 쟁점 2014다228099-1 — 검증용(사후 검증)

법원의 결론: 주채무의 감소가 보증채무에 미치지 않는다
[s11] 원문: "원심이 중재판정과 달리 피고의 보증채무를 감축하지 아니하고"

**미증명** (rule_gap): 법원은 채권자와 주채무자 사이의 판결·중재판정의 기판력이 보증인에게 미치지 않는다는 법리로 결론을 냈다. 규칙에는 기판력의 법리가 없고, 재판으로 감축된 경우를 담는 감면 원인(Cut)도 없다. 중재판정으로 감축되었다는 것도 이 판결에는 주장으로만 나온다.
-/

end I1

end VJK.Civil.Guarantee.Cases.C2014Da228099
