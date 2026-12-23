import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2011-01-13 선고 2010다67500 (구상금)

원문: precedent-kr `민사/대법원/대법원_2011-01-13_2010다67500.md` (sha256 `5198ea294878c549…`).
문장 대장: `docs/tort766/ledger/2010다67500.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2010Da67500

namespace I1

/-!
## 쟁점 2010다67500-1 — 보정용

법원의 결론: 결론을 내지 않았다(기산점·중단 등 심리 미진으로 파기환송)
[s42] 원문: "소외 1이 손해 및 가해자를 안 때가 언제인지를 심리하여 그 소멸시효가 완성되었는지 여부를 판단하였어야 한다"

**미증명** (court_undetermined): 대법원은 보험자대위로 취득한 채권이 피보험자의 손해배상채권 자체여서 피보험자가 손해 및 가해자를 안 때부터 3년 시효가 진행한다고만 하고, 안 때가 언제인지 심리하라며 파기환송했다. 시효 완성 여부의 결론을 내지 않았다. 안 날(knewOn)과 소 제기일(claimDate)을 말하는 구절도 없다. 보험자대위로 취득한 채권의 시효는 규칙이 다루지 않는다(rules_notes.md).
-/

end I1

end VJK.Civil.TortLimitation.Cases.C2010Da67500
