import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 1993-02-09 선고 92다37482 (공유물분할)

원문: precedent-kr `민사/대법원/대법원_1993-02-09_92다37482.md` (sha256 `72f7378f8f449a82…`).
문장 대장: `docs/coown265/ledger/92다37482.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C92Da37482

namespace I1

/-!
## 쟁점 92다37482-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "원고들과 위 종중간에도 명의신탁관계가 존재하는 것인지 여부를 살펴서 원고의 공유물분할청구권 유무를 판단하여야 할 것이다"

**미증명** (court_undetermined): 공동 명의수탁자끼리의 공유물분할은 허용되지 않는다는 법리를 밝히고, 원고들이 종중의 명의수탁자인지, 지분을 취득한 원인이 무엇인지 더 심리하라며 파기환송했다. 이 법리(공동 명의수탁자 사이의 분할 금지)는 규칙의 PartitionBarred에도 없다.
-/

end I1

end VJK.Civil.CoOwnership.Cases.C92Da37482
