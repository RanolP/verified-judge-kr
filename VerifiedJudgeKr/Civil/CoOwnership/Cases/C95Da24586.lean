import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 1995-09-05 선고 95다24586 (건물철거등)

원문: precedent-kr `민사/대법원/대법원_1995-09-05_95다24586.md` (sha256 `73bd1d56d8c34095…`).
문장 대장: `docs/coown265/ledger/95다24586.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C95Da24586

namespace I1

/-!
## 쟁점 95다24586-1 — 보정용

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s22] 원문: "피고에 대하여 이 사건 대지의 인도나 그 지상건물의 철거를 구할 수는 없다고 할 것이므로"

**미증명** (rule_gap): 순환: 시효완성 점유자가 시효완성 뒤에 지분을 취득한 사람에게 대항할 수 있는지가 바로 다툰 점이어서 w.partyTitle을 판단으로 받으면 결론을 받는 것이 된다. 규칙에는 시효완성 당시 공유자들의 지분이 과반수로 남아 있으면 새로 지분을 취득한 사람이 점유배제를 구할 수 없다는 법리(s21)가 없고, 점유자는 공유자도 허락받은 사람도 아니어서 과반수 지분의 뒷받침을 받는 갈래로도 옮길 수 없다.
-/

end I1

end VJK.Civil.CoOwnership.Cases.C95Da24586
