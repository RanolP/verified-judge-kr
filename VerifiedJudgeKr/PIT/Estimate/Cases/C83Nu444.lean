import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 1983-11-22 선고 83누444 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-11-22_83누444.md` (sha256 `ddfe99060ac82ece…`).
문장 대장: `docs/pit80/ledger/83누444.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C83Nu444

namespace I1

/-!
## 쟁점 83누444-1 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s16] 원문: "원심판결은 추계과세의 필요성과 그 입증책임에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있고"

**미증명** (other): 다툼은 서류 사이 불일치로 실액조사가 불가능한지이고, 법원의 답은 "신뢰할 수 없다고 단정할 증거가 없다"(실액조사 불가의 부정)다. 그 말을 전제로 받으면 결론을 되풀이한다.
-/

end I1

end VJK.PIT.Estimate.Cases.C83Nu444
