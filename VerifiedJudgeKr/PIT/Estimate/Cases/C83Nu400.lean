import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 1985-11-26 선고 83누400 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-11-26_83누400.md` (sha256 `ff44e557ceed2a86…`).
문장 대장: `docs/pit80/ledger/83누400.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C83Nu400

namespace I1

/-!
## 쟁점 83누400-1 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s8] 원문: "원심의 위와 같은 판시와 그 판시 사실의 인정은 정당하고"

**미증명** (other): 다툼은 금전출납부 등이 있어도 추계사유인지인데, 법원의 답은 "필요한 장부와 증빙서류가 없거나 중요한 부분이 미비 또는 허위"라는 조문 요건 그 자체다. 일부 기장 누락만으로 그 요건을 채우는 일반 규칙은 둘 수 없다(87누537).
-/

end I1

end VJK.PIT.Estimate.Cases.C83Nu400
