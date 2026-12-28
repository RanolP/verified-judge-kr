import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 1989-09-12 선고 88다카10517 (공유물분할)

원문: precedent-kr `민사/대법원/대법원_1989-09-12_88다카10517.md` (sha256 `70691c434a11454b…`).
문장 대장: `docs/coown265/ledger/88다카10517.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C88DaKa10517

namespace I1

/-!
## 쟁점 88다카10517-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s12] 원문: "공유물분할청구를 할 수 없는 것이라는 원심의 판단은 정당하다"

**미증명** (rule_gap): 법원은 원고가 공유지분권자의 지위에서 청구한 것이 아니라 특정 부분을 매수해 소유한다고 스스로 주장한다는 이유로 분할청구를 물리쳤다. 원고의 특정 부분 소유는 원고 주장(s10)으로만 나오고 법원이 인정한 사실이 아니어서 w.specificOwned = some true로 옮길 수 없다. 규칙에는 공유지분권을 주장하지 않는 청구라서 안 된다는 사유가 없다(PartitionBarred는 구분소유가 인정된 경우만 담는다).
-/

end I1

end VJK.Civil.CoOwnership.Cases.C88DaKa10517
