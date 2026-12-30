import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 1968-09-17 선고 68다1142_68다1143 (점포명도등)

원문: precedent-kr `민사/대법원/대법원_1968-09-17_68다1142_68다1143.md` (sha256 `e3b10a4303b79248…`).
문장 대장: `docs/coown265/ledger/68다1142_68다1143.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C68Da1142_68Da1143

namespace I1

/-!
## 쟁점 68다1142_68다1143-1 — 보정용

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s9] 원문: "공유자 전부사이에 특약이 있으면 몰라도 그렇지 않고는 소론과 같이 공유자 지분과반수의 결정이 있다고 하여 배제될 수는 없을 것이라 할 것으로서"

**미증명** (rule_gap): 공유자 각자의 방해배제청구권은 전원의 특약이 없는 한 지분 과반수의 결정으로도 배제되지 않는다는 법리가 규칙에 없다. 규칙은 거꾸로 공유자 쪽 점유자를 위한 과반수 결정이 있으면 UnbackedExclusive를 부정한다. 판결문에 피고가 공유자인지 제3자인지, 점유 권원이 있는지도 적혀 있지 않아 DeliveryAt이나 Exclusion의 다른 갈래로도 끌어낼 수 없다.
-/

end I1

end VJK.Civil.CoOwnership.Cases.C68Da1142_68Da1143
