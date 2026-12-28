import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2012-06-14 선고 2010다105310 (공유물분할)

원문: precedent-kr `민사/대법원/대법원_2012-06-14_2010다105310.md` (sha256 `1b725b592e2c1dc6…`).
문장 대장: `docs/coown265/ledger/2010다105310.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2010Da105310

namespace I1

/-!
## 쟁점 2010다105310-1 — hold-out(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s12] 원문: "이 사건 소는 모든 공동소송인에 대한 관계에서 부적법하고 그 흠결을 보정할 수 없어 각하될 수밖에 없으므로"

**미증명** (vocab_gap): 소외 1이 소 제기 전인 2001. 12. 11. 사망했다는 사실을 담을 필드가 없다. 법원은 공동소송인 한 사람에게 소송요건의 흠이 있으면 소 전체가 부적법하다는 법리(s10, s11)로 각하했고, 공유자가 당사자에서 빠졌다고 말하지 않았다. 사망한 사람을 피고로 적었다는 사실을 w.allParties = some false로 옮기면 구절보다 더 말하게 된다.
-/

end I1

end VJK.Civil.CoOwnership.Cases.C2010Da105310
