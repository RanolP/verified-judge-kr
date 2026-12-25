import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1991-12-24 선고 91누9787 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-12-24_91누9787.md` (sha256 `bad8cd49c57ecb99…`).
문장 대장: `docs/pit88/ledger/91누9787.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C91Nu9787

namespace I1

/-!
## 쟁점 91누9787-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s9] 원문: "그 판단도 위와 같은 취지에서 한 것으로 정당"

**미증명** (rule_gap): 다툼은 제3자 앞으로 매매를 원인으로 넘어간 원고 명의 지분이 원고의 양도인지, 공유물분할과 다른 공유자의 양도가 합쳐진 외관인지였다(s9, 실질과세). form = coOwnedPartition을 받으면 그 판단을 전제로 정하게 된다. 외관상 양도의 실질 귀속을 나타낼 규칙이 없다.
-/

end I1

end VJK.PIT.Transfer.Cases.C91Nu9787
