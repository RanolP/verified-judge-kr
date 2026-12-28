import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1980-06-30 선고 80마131 (압류결정취소신청각하결정에대한재항고)

원문: precedent-kr `민사/대법원/대법원_1980-06-30_80마131.md` (sha256 `e2d5f8229b19f191…`).
문장 대장: `docs/seiz246/ledger/80마131.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C80Ma131

namespace I1

/-!
## 쟁점 80마131-1 — 검증용(사후 검증)

법원의 결론: 송달로 집행이 끝나 더 불복할 수 없다
[s6] 원문: "그 강제집행절차가 종료되어 버린 다음에 발생한 사유를 들어 불복하는 취지임이 분명한 이건 주장은 그 이유없다 할 것이고"

**미증명** (no_facts): 구법 적용(OldProcedure)을 보일 신청일·발령일·송달일이 판결문에 없다(원결정 고지일과 선고일만 있고 선고일에서 미루어 넣을 수 없다). 또 명령이 "발령되고 송달되어"라고만 하고 이 사건에서 채무자와 제3채무자 모두에게 송달되었다고 적지 않았다.
-/

end I1

end VJK.Civil.Seizure.Cases.C80Ma131
