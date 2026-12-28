import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1991-01-31 선고 90마892 (채권압류및전부명령)

원문: precedent-kr `민사/대법원/대법원_1991-01-31_90마892.md` (sha256 `fee375dda3a90259…`).
문장 대장: `docs/seiz246/ledger/90마892.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C90Ma892

namespace I1

/-!
## 쟁점 90마892-1 — 검증용(사후 검증)

법원의 결론: 송달로 집행이 끝나 더 불복할 수 없다
[s6] 원문: "원심이 이와 같은 견해에 터잡아 이 사건 전부명령의 취소를 구하는 재항고인의 항고를 배척한 것은 정당하고"

**미증명** (no_facts): 구법 적용(OldProcedure)을 보일 신청일·발령일·송달일이 판결문에 없다(원심결정일 1990.9.27.은 시행일 1990.9.1. 뒤여서 명령일을 말해 주지 않는다). 이 사건 명령이 채무자와 제3채무자에게 송달되었다는 사실도 일반 법리로만 말하고 따로 인정하지 않았다.
-/

end I1

end VJK.Civil.Seizure.Cases.C90Ma892
