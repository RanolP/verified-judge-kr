import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 1983-02-08 선고 81누244 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-02-08_81누244.md` (sha256 `5d51387c83d18ac9…`).
문장 대장: `docs/pit80/ledger/81누244.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C81Nu244

namespace I1

/-!
## 쟁점 81누244-1 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s17] 원문: "합리성과 타당성을 결여한 추계과세처분으로서 위법하다 할 것이다"

**미증명** (rule_gap): 높은 율을 장부 미비(계속 추계)만을 이유로 적용한 것이 합리적이지 않다는 일반 법리 문장이 없다. "합리적이라고 단정하기 어렵다"를 전제로 받으면 결론을 되풀이한다.
-/

end I1

end VJK.PIT.Estimate.Cases.C81Nu244
