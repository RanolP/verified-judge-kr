import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2020-01-16 선고 2014다41520 (임금)

원문: precedent-kr `민사/대법원/대법원_2020-01-16_2014다41520.md` (sha256 `f73846a14020892d…`).
문장 대장: `docs/overt56/ledger/2014다41520.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2014Da41520

namespace I1

/-!
## 쟁점 2014다41520-1 — 검증용(사후 검증)

법원의 결론: 휴일근로 가산임금을 지급할 의무가 없다
[s19] 원문: "만근 초과 근로일 전부에 대한 휴일근로수당의 지급을 구하는 위 원고들의 청구를 배척한 원심의 결론은 정당하다"

**미증명** (other): 순환: 다툼은 만근(22일, 2월 20일)을 넘는 날 가운데 26일(2월 24일)까지의 날이 휴일로 정한 날인지다. 휴일이 아니라는 값은 "26일을 초과한 날에 대해서만 휴일로 정하고 있다고 봄이 타당"(s19)이라는 결론에서만 나온다. 법원은 임금협정의 문언, 수당의 명목·금액 등을 종합해 판단했고 규칙에는 그 사실들에서 휴일 여부를 끌어내는 법리가 없다. 휴일로도 소정근로일로도 정하지 않은 날이라는 값(dayKind = off)은 이 다툼의 결론 자체라 전제로 받지 않았다.
-/

end I1

end VJK.Labor.OvertimeLeave.Cases.C2014Da41520
