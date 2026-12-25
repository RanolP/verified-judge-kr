import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 1985-10-08 선고 84누686 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-10-08_84누686.md` (sha256 `ecd47ef3c70b3773…`).
문장 대장: `docs/pit80/ledger/84누686.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C84Nu686

namespace I1

/-!
## 쟁점 84누686-1 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s9] 원문: "원심이 위와 같은 조치를 취함에 있어 거친 증거의 취사과정을 기록에 비추어 살펴볼 때 이는 정당하다고 수긍이 되고"

**미증명** (other): 다툼은 설계비대장·금전출납부로 총수입금액을 계산할 수 있는지인데, 법원의 답 "쉽사리 계산할 수 있어 추계할 사유가 없다"를 전제로 받으면 결론을 되풀이한다. 증빙이 빠짐없다거나 조사하지 않았다는 사실 문장은 없다.
-/

end I1

end VJK.PIT.Estimate.Cases.C84Nu686
