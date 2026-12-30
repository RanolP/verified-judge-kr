import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2000-09-22 선고 99다7367 (수당)

원문: precedent-kr `민사/대법원/대법원_2000-09-22_99다7367.md` (sha256 `5e08a743694707ba…`).
문장 대장: `docs/overt56/ledger/99다7367.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C99Da7367

namespace I1

/-!
## 쟁점 99다7367-1 — 보정용

법원의 결론: 야간근로 가산임금을 지급해야 한다
[s9] 원문: "원고들에게는 초과근무수당을 지급함이 마땅하고"

**미증명** (rule_gap): 다툼은 숙직업무가 그 내용과 질에서 통상의 근로로 평가되어 가산임금 대상인 근로인지다. 규칙은 숙직·당직 근로를 통상의 근로와 가르는 법리를 담지 않는다. atNight는 "근로"임을 전제하므로 18:00~09:00 숙직(s9)을 atNight = some true로 옮기면 다툰 평가를 건너뛰어 증명하게 된다. 그래서 옮기지 않았다.
-/

end I1

namespace I2

/-!
## 쟁점 99다7367-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s21] 원문: "원고들의 주중 휴무가 휴일대체의 적법한 요건을 갖추어 이루어진 휴무인지를 심리하여"

**미증명** (court_undetermined): 적법한 휴일대체인지 심리하라고 파기환송했을 뿐 결론을 내지 않았다. 인정된 사실은 매주 정기적으로 특정 요일에 휴무했다는 것뿐이고, 대체 근거 규정과 고지는 피고의 주장으로만 나온다(s20).
-/

end I2

end VJK.Labor.OvertimeLeave.Cases.C99Da7367
