import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2004-06-18 선고 2004마336 (가압류를본압류로이전하는채권압류및추심명령)

원문: precedent-kr `민사/대법원/대법원_2004-06-18_2004마336.md` (sha256 `b0f636af15fe0dac…`).
문장 대장: `docs/seiz246/ledger/2004마336.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2004Ma336

namespace I1

/-!
## 쟁점 2004마336-1 — 보정용

법원의 결론: 압류금지채권이 아니다
[s7] 원문: "민사집행법 제246조 소정의 채권에 해당하지 않는다고 판단한 원심의 조치는 옳고"

**미증명** (rule_gap): 순환: 지방의회의원의 의정활동비·여비·회기수당이 급여채권 등 압류금지채권인지가 다툼이다. NotExempt를 세우려면 kind = ordinary(어디에도 들지 않는 채권)가 필요한데, 이것은 "제246조 소정의 채권에 해당하지 않는다"는 결론 자체에서만 나온다. 비용의 성격과 겸직 허용 여부에서 급여채권이 아니라는 판단을 끌어내는 규칙과 어휘가 없다.
-/

end I1

end VJK.Civil.Seizure.Cases.C2004Ma336
